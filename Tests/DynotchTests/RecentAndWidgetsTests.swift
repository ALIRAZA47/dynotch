import CoreGraphics
import Foundation
import Testing
@testable import Dynotch

/// Live's Recent button turns the open notch to the recent list in the glance. The list keeps the open
/// notch's width so the pointer that pressed Recent stays on it, and it waits for the pointer all the
/// same, as it does for a tool call, rather than closing on the next mouse move.
@MainActor
@Suite(.serialized)
struct RecentFromLiveTests {
    private let geometry = NotchGeometry(screenFrame: CGRect(x: 0, y: 0, width: 1728, height: 1117),
                                         closedSize: CGSize(width: 185, height: 32), hasHardwareNotch: true)

    private func openOnLive() -> NotchViewModel {
        SnapshotRenderer.useScratchDefaults()
        let viewModel = NotchViewModel(geometry: geometry)
        viewModel.stage(phase: .open, activity: .idle, tab: .live)
        return viewModel
    }

    @Test func recentTurnsTheOpenNotchToTheList() {
        let viewModel = openOnLive()
        defer { viewModel.stage(phase: .closed, activity: .idle) }
        var turned = false
        viewModel.onTurnToGlance = { turned = true }
        viewModel.showRecent()
        #expect(turned)
        #expect(viewModel.isGlancing)
        #expect(viewModel.isShowingRecent)
        if case .recent = viewModel.glanceContent {} else { Issue.record("The glance shows \(viewModel.glanceContent)") }
    }

    @Test func theListWaitsForThePointer() {
        let viewModel = openOnLive()
        defer { viewModel.stage(phase: .closed, activity: .idle) }
        // Nothing else holds the glance: no notice with buttons, no tool call.
        #expect(!viewModel.noticeHasActions)
        viewModel.showRecent()
        #expect(viewModel.glanceWaitsForPointer)
    }

    @Test func closingLetsItGo() {
        let viewModel = openOnLive()
        viewModel.showRecent()
        viewModel.close()
        #expect(!viewModel.glanceWaitsForPointer)
    }

    /// Recent sits at the end of Live's header, well out to the side of an ordinary glance. The list
    /// keeps the open notch's width, so it lands under the pointer that pressed it.
    @Test func theListIsAsWideAsTheOpenNotch() {
        let viewModel = openOnLive()
        defer { viewModel.stage(phase: .closed, activity: .idle) }
        let open = viewModel.metrics.width
        viewModel.showRecent()
        #expect(viewModel.metrics.width == open)
    }

    @Test func anOrdinaryGlanceDoesntWait() {
        let viewModel = openOnLive()
        defer { viewModel.stage(phase: .closed, activity: .idle) }
        viewModel.stage(phase: .glance, activity: .idle)
        #expect(!viewModel.glanceWaitsForPointer)
    }
}

/// The Calendar is a section of its own since 2.0 and the camera mirror is gone, so neither is a
/// widget. Settings and profiles saved with them still read.
@MainActor
@Suite(.serialized)
struct WidgetChoiceTests {
    @Test func neitherIsAWidget() {
        #expect(HomeWidget(rawValue: "calendar") == nil)
        #expect(HomeWidget(rawValue: "mirror") == nil)
        #expect(!HomeWidget.allCases.map(\.title).contains("Calendar"))
        #expect(!HomeWidget.allCases.map(\.title).contains("Mirror"))
    }

    @Test func aProfileThatPickedThemKeepsTheCurrentWidgets() {
        SnapshotRenderer.useScratchDefaults()
        let settings = AppSettings.shared
        settings.homeWidgetA = .weather
        settings.homeWidgetB = .clock
        ProfileSetting.apply(["homeWidgetA": .text("calendar"), "homeWidgetB": .text("mirror")], to: settings)
        #expect(settings.homeWidgetA == .weather)
        #expect(settings.homeWidgetB == .clock)
    }

    @Test func aProfileWithAWidgetThatsLeftStillApplies() {
        SnapshotRenderer.useScratchDefaults()
        let settings = AppSettings.shared
        settings.homeWidgetA = .weather
        ProfileSetting.apply(["homeWidgetA": .text("shortcuts")], to: settings)
        #expect(settings.homeWidgetA == .shortcuts)
        settings.homeWidgetA = .weather
    }
}
