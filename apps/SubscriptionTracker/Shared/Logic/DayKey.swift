import Foundation

/// A calendar day stored as "yyyy-MM-dd" (always Gregorian digits, in the given calendar's time zone).
/// Keys don't shift when the clock time changes, and all day math steps between noons,
/// so daylight-saving changes can't skip or repeat a day.
enum DayKey {
    static func key(for date: Date, calendar: Calendar) -> String {
        let parts = gregorian(like: calendar).dateComponents([.year, .month, .day], from: date)
        return pad(parts.year ?? 0, 4) + "-" + pad(parts.month ?? 0, 2) + "-" + pad(parts.day ?? 0, 2)
    }

    /// Returns noon of that day.
    static func date(from key: String, calendar: Calendar) -> Date? {
        let numbers = key.split(separator: "-").compactMap { Int($0) }
        guard numbers.count == 3 else { return nil }
        var parts = DateComponents()
        parts.year = numbers[0]
        parts.month = numbers[1]
        parts.day = numbers[2]
        parts.hour = 12
        return gregorian(like: calendar).date(from: parts)
    }

    /// Noon of the calendar day that contains `date`.
    static func noon(of date: Date, calendar: Calendar) -> Date? {
        self.date(from: key(for: date, calendar: calendar), calendar: calendar)
    }

    /// Whole calendar days from one day to another (negative if `to` is earlier).
    static func days(from: Date, to: Date, calendar: Calendar) -> Int {
        guard let start = noon(of: from, calendar: calendar),
              let end = noon(of: to, calendar: calendar) else { return 0 }
        return gregorian(like: calendar).dateComponents([.day], from: start, to: end).day ?? 0
    }

    /// Gregorian calendar in the same time zone; used for all storage and charge math,
    /// whatever calendar the user displays.
    static func gregorian(like calendar: Calendar) -> Calendar {
        var result = Calendar(identifier: .gregorian)
        result.timeZone = calendar.timeZone
        return result
    }

    private static func pad(_ number: Int, _ width: Int) -> String {
        let text = String(number)
        return String(repeating: "0", count: max(0, width - text.count)) + text
    }
}
