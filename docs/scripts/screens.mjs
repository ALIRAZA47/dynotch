#!/usr/bin/env node
// Renders the screenshots these docs use from the app itself, so they can't drift from it.
//
//   npm run screens                   the app in ../.build/debug/Dynotch
//   npm run screens -- /path/Dynotch  any other debug binary
//
// `Dynotch --snapshot` draws each scene with sample data, so nothing of your own shows up. It's only
// in debug builds: run `swift build` first. A bare binary has no bundle, so the About page says 1.0.
// Run it before about 21:40. The sample events sit 12 and 140 minutes after the time you run it,
// and later than that they roll over to tomorrow, which changes the calendar scenes.

import { execFileSync } from 'node:child_process';
import { existsSync, mkdtempSync, mkdirSync, readdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';
import sharp from 'sharp';

const here = dirname(fileURLToPath(import.meta.url));
const repo = resolve(here, '../..');
const output = resolve(here, '../public/screens');
const manifest = resolve(here, '../src/data/screens.json');
const docs = resolve(here, '../src/content/docs');

// The widest a stored image gets. Renders are at 2x, so this is 800 points.
const maxWidth = 1600;

// Scenes are 2040 × 1220 at 2x, with the camera at x = 1020. The closed notch and the glance sit at
// the top: these keep that part, centered on the camera, so they read at the width of a page.
const closed = { left: 570, top: 0, width: 900, height: 190 };
const glance = { left: 520, top: 0, width: 1000, height: 300 };
// The open notch is 1440 wide at the default size; it keeps 80 either side and goes down as far
// as the panel and its section buttons do (see `openCrop`).
const openLeft = 220;
const openWidth = 1600;

// The home page's own pictures. Everything else comes from the pages.
const fixed = {
  // The three cards on the home page, cropped alike so the notch sits the same way in each.
  'card-closed': { from: '03-closed-music', crop: { left: 570, top: 0, width: 900, height: 335 } },
  'card-glance': { from: 'o-glance-music', crop: { left: 470, top: 0, width: 1100, height: 409 } },
  'card-open': { from: 'o-live', crop: { left: 300, top: 0, width: 1440, height: 536 } },
  // The stage on the home page: each state over the same box, so one grows out of the other.
  'stage-closed': { from: '03-closed-music', crop: { left: 220, top: 0, width: 1600, height: 900 } },
  'stage-glance': { from: 'o-glance-music', crop: { left: 220, top: 0, width: 1600, height: 900 } },
  'stage-live': { from: 'o-live', crop: { left: 220, top: 0, width: 1600, height: 900 } },
  'stage-music': { from: 'o-music', crop: { left: 220, top: 0, width: 1600, height: 900 } },
  'stage-tray': { from: 'o-tray-dark', crop: { left: 220, top: 0, width: 1600, height: 900 } },
  'stage-control': { from: 'o-control', crop: { left: 220, top: 0, width: 1600, height: 900 } },
  // The command field and a script's notice, further down the home page.
  'o-command-tea-dark': null,
  '65-closed-script-notice': closed,
};

// The pages name the pictures they show: every <Shot name="…"> in src/content/docs. A name ending
// in -figure is that scene with Settings › Appearance › Closed notch shows set to Icon and figure,
// as the closed notch was before 2.0. A themed shot uses both of its -dark and -light renders.
// Closed-notch and glance scenes are cropped to the notch.
const used = new Set();
for (const file of readdirSync(docs).filter((name) => name.endsWith('.mdx'))) {
  const text = readFileSync(join(docs, file), 'utf8');
  for (const [, tag] of text.matchAll(/<Shot\b([^>]*?)\/?>/g)) {
    const name = tag.match(/\bname="([^"]+)"/)?.[1];
    if (!name) continue;
    if (/\bthemed\b/.test(tag)) {
      used.add(`${name}-dark`);
      used.add(`${name}-light`);
    } else {
      used.add(name);
    }
  }
}

const cropFor = (scene) =>
  /(^|-)closed-|^\d+-virtual-notch|^\d+-line-/.test(scene) ? closed : /glance/.test(scene) ? 'glance' : null;

const scenes = {};
for (const [name, entry] of Object.entries(fixed)) {
  scenes[name] = entry && 'from' in entry ? entry : { from: name, crop: entry };
}
for (const name of used) {
  if (name in scenes) continue;
  const scene = name.replace(/-figure$/, '');
  scenes[name] = { from: scene, crop: cropFor(scene), figure: name.endsWith('-figure') };
}

// Glances come in many widths, so each is measured: the black panel hanging from the camera, from
// its widest row to the last row that's mostly black, with 60 either side and 40 under it. Never
// narrower than the old fixed box, so small glances still read at the same scale.
async function glanceCrop(source) {
  const { data, info } = await sharp(source).removeAlpha().raw().toBuffer({ resolveWithObject: true });
  const { width, height, channels } = info;
  const dark = (x, y) => {
    const i = (y * width + x) * channels;
    return data[i] < 30 && data[i + 1] < 30 && data[i + 2] < 30;
  };
  let left = width, right = 0, bottom = 0;
  for (let y = 4; y < Math.min(height, 900); y++) {
    let count = 0, first = -1, last = -1;
    for (let x = 0; x < width; x++) {
      if (dark(x, y)) { count++; if (first < 0) first = x; last = x; }
    }
    if (count > 300) { left = Math.min(left, first); right = Math.max(right, last); bottom = y; }
  }
  if (!bottom) return glance;
  const center = 1020;
  const half = Math.max(glance.width / 2, center - left + 60, right - center + 60);
  const x = Math.max(0, Math.round(center - half));
  return { left: x, top: 0, width: Math.min(width - x, Math.round(half * 2)), height: Math.min(height, bottom + 41) };
}

// How far down an open scene's panel and section buttons reach: the last row with a run of the
// panel's flat, grey pixels across the middle. The desktop below is a colored gradient.
async function openCrop(source) {
  const { data, info } = await sharp(source).removeAlpha().raw().toBuffer({ resolveWithObject: true });
  const { width, height, channels } = info;
  for (let y = height - 1; y > 0; y--) {
    let flat = 0;
    for (let x = 300; x < width - 300; x += 2) {
      const i = (y * width + x) * channels;
      const r = data[i], g = data[i + 1], b = data[i + 2];
      if (Math.max(r, g, b) - Math.min(r, g, b) < 10) flat++;
    }
    if (flat > 150) return { left: openLeft, top: 0, width: openWidth, height: Math.min(height, y + 1 + 40) };
  }
  return null;
}

const binary = process.argv[2] ?? join(repo, '.build/debug/Dynotch');
if (!existsSync(binary)) {
  console.error('No Dynotch to render with. Run `swift build` first, or pass a debug binary.');
  process.exit(1);
}

const rendered = mkdtempSync(join(tmpdir(), 'dynotch-screens-'));
const renderedFigure = join(rendered, 'figure');
try {
  const entries = Object.values(scenes);
  // A page's scrolled renders, like settings-4-nook-dark-4, come from asking for the page itself.
  const asked = (entry) => entry.from.replace(/-(\d|end)$/, '');
  const plain = [...new Set(entries.filter((entry) => !entry.figure).map(asked))];
  const figure = [...new Set(entries.filter((entry) => entry.figure).map(asked))];
  console.log(`Rendering ${plain.length + figure.length} scenes with ${binary}`);
  execFileSync(binary, ['--snapshot', rendered, '--only', plain.join(',')], { stdio: ['ignore', 'ignore', 'inherit'] });
  if (figure.length) {
    execFileSync(binary, ['--snapshot', renderedFigure, '--only', figure.join(','), '--closed-shows', 'activities'],
                 { stdio: ['ignore', 'ignore', 'inherit'] });
  }

  rmSync(output, { recursive: true, force: true });
  mkdirSync(output, { recursive: true });

  const sizes = {};
  for (const [name, entry] of Object.entries(scenes).sort(([a], [b]) => a.localeCompare(b))) {
    const source = join(entry.figure ? renderedFigure : rendered, `${entry.from}.png`);
    if (!existsSync(source)) throw new Error(`The app drew no scene called ${entry.from}, which ${name} needs.`);
    const meta = await sharp(source).metadata();
    // An open scene at the usual size, with no crop of its own: just the panel and its buttons.
    // Scenes that move the buttons out to the sides keep their whole width.
    const isOpenScene = !entry.crop && meta.width === 2040 && meta.height === 1220 && !/^o-place-/.test(entry.from);
    const crop =
      entry.crop === 'glance' ? await glanceCrop(source) : entry.crop ?? (isOpenScene ? await openCrop(source) : null);
    let image = sharp(source);
    if (crop) image = image.extract(crop);
    const { width } = crop ?? meta;
    if (width > maxWidth) image = image.resize({ width: maxWidth });
    const file = join(output, `${name}.webp`);
    const info = await image.webp({ quality: 90, effort: 6 }).toFile(file);
    sizes[name] = [info.width, info.height];
  }

  writeFileSync(manifest, `${JSON.stringify(sizes, null, 2)}\n`);
  console.log(`Wrote ${Object.keys(sizes).length} images to ${output}`);
} finally {
  rmSync(rendered, { recursive: true, force: true });
}
