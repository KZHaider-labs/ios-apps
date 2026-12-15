import Foundation
import SwiftData

struct UpcomingEntry: Identifiable {
    let item: SubscriptionItem
    let charge: Charge?

    var id: PersistentIdentifier { item.persistentModelID }
}

/// Splits subscriptions into "Next 7 Days", "Later" and "Cancelled",
/// working out each next charge once.
struct UpcomingGroups {
    let soon: [UpcomingEntry]
    let later: [UpcomingEntry]
    let cancelled: [UpcomingEntry]

    init(items: [SubscriptionItem], today: Date, calendar: Calendar = .current) {
        let active = items
            .filter { !$0.isCancelled }
            .map { UpcomingEntry(item: $0, charge: $0.nextCharge(today: today)) }
            .sorted { a, b in
                switch (a.charge?.date, b.charge?.date) {
                case let (x?, y?) where x != y: return x < y
                case (nil, _?): return false
                case (_?, nil): return true
                default: return a.item.name.localizedStandardCompare(b.item.name) == .orderedAscending
                }
            }

        soon = active.filter { entry in
            guard let date = entry.charge?.date else { return false }
            return DayKey.days(from: today, to: date, calendar: calendar) <= 7
        }
        later = active.filter { entry in
            guard let date = entry.charge?.date else { return true }
            return DayKey.days(from: today, to: date, calendar: calendar) > 7
        }
        cancelled = items
            .filter { $0.isCancelled }
            .sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
            .map { UpcomingEntry(item: $0, charge: nil) }
    }
}
