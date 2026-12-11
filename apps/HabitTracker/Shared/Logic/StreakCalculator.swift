import Foundation

enum StreakCalculator {
    /// Consecutive done days ending today, or ending yesterday if today isn't done yet.
    static func currentStreak(completedDays: Set<String>, today: Date, calendar: Calendar) -> Int {
        guard !completedDays.isEmpty, var day = noon(of: today, calendar: calendar) else { return 0 }

        if !completedDays.contains(DayKey.key(for: day, calendar: calendar)) {
            guard let yesterday = calendar.date(byAdding: .day, value: -1, to: day) else { return 0 }
            day = yesterday
        }

        var count = 0
        while completedDays.contains(DayKey.key(for: day, calendar: calendar)) {
            count += 1
            guard let previous = calendar.date(byAdding: .day, value: -1, to: day) else { break }
            day = previous
        }
        return count
    }

    /// Longest run of consecutive done days ever.
    static func bestStreak(completedDays: Set<String>, calendar: Calendar) -> Int {
        var best = 0
        for key in completedDays {
            guard let start = DayKey.date(from: key, calendar: calendar),
                  let before = calendar.date(byAdding: .day, value: -1, to: start) else { continue }

            // Only count from the first day of each run.
            if completedDays.contains(DayKey.key(for: before, calendar: calendar)) { continue }

            var length = 0
            var day = start
            while completedDays.contains(DayKey.key(for: day, calendar: calendar)) {
                length += 1
                guard let next = calendar.date(byAdding: .day, value: 1, to: day) else { break }
                day = next
            }
            best = max(best, length)
        }
        return best
    }

    static func noon(of date: Date, calendar: Calendar) -> Date? {
        calendar.date(bySettingHour: 12, minute: 0, second: 0, of: date)
    }
}
