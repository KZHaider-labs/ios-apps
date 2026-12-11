import Foundation

/// A calendar day stored as "yyyy-MM-dd" (always Gregorian digits, in the given calendar's time zone).
/// Keys sort correctly as plain strings and don't shift when the clock time changes.
enum DayKey {
    static func key(for date: Date, calendar: Calendar) -> String {
        let parts = gregorian(like: calendar).dateComponents([.year, .month, .day], from: date)
        return pad(parts.year ?? 0, 4) + "-" + pad(parts.month ?? 0, 2) + "-" + pad(parts.day ?? 0, 2)
    }

    /// Returns noon of that day, which is safe to step from across daylight-saving changes.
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

    /// Adds the key if missing, removes it if present. Result has no duplicates and is sorted.
    static func toggled(_ keys: [String], key: String) -> [String] {
        var set = Set(keys)
        if set.contains(key) {
            set.remove(key)
        } else {
            set.insert(key)
        }
        return set.sorted()
    }

    private static func gregorian(like calendar: Calendar) -> Calendar {
        var result = Calendar(identifier: .gregorian)
        result.timeZone = calendar.timeZone
        return result
    }

    private static func pad(_ number: Int, _ width: Int) -> String {
        let text = String(number)
        return String(repeating: "0", count: max(0, width - text.count)) + text
    }
}
