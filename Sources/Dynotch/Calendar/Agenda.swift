import Foundation

/// The day as the Calendar section tells it: the event to show in full and what comes after it.
struct Agenda {
    enum Moment { case now, next, tomorrow, clear }

    /// Happening now, starting next, or tomorrow's first once today is done.
    let event: CalendarService.Event?
    let moment: Moment
    /// The rest of today after `event`, all-day events first.
    let later: [CalendarService.Event]

    @MainActor
    init(calendar: CalendarService, now: Date) {
        let today = calendar.events(on: now)
        let timed = today.filter { !$0.isAllDay && $0.end > now }
        let allDay = today.filter(\.isAllDay)
        if let first = timed.first {
            event = first
            moment = first.isHappening(at: now) ? .now : .next
            later = allDay + timed.dropFirst()
        } else if let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: now),
                  let first = calendar.events(on: tomorrow).first(where: { !$0.isAllDay }) {
            event = first
            moment = .tomorrow
            later = allDay
        } else {
            event = nil
            moment = .clear
            later = allDay
        }
    }

    /// Soon enough to say so in orange.
    func isSoon(at now: Date) -> Bool {
        guard let event else { return false }
        return moment == .now || (moment == .next && event.start.timeIntervalSince(now) < 15 * 60)
    }
}
