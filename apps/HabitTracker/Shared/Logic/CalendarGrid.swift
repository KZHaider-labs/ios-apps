import Foundation

enum CalendarGrid {
    /// `weeks * 7` days (at noon). The first day is the calendar's first weekday;
    /// the last row is the week that contains `today`.
    static func days(endingWeekOf today: Date, weeks: Int, calendar: Calendar) -> [Date] {
        guard weeks > 0,
              let weekStart = calendar.dateInterval(of: .weekOfYear, for: today)?.start,
              let weekStartNoon = StreakCalculator.noon(of: weekStart, calendar: calendar),
              let first = calendar.date(byAdding: .day, value: -7 * (weeks - 1), to: weekStartNoon)
        else { return [] }

        return (0..<(weeks * 7)).compactMap { offset in
            calendar.date(byAdding: .day, value: offset, to: first)
        }
    }

    /// Very short weekday names, starting at the calendar's first weekday.
    static func weekdaySymbols(calendar: Calendar) -> [String] {
        let symbols = calendar.veryShortStandaloneWeekdaySymbols
        let start = calendar.firstWeekday - 1
        guard symbols.count == 7, (0..<7).contains(start) else { return symbols }
        return Array(symbols[start...] + symbols[..<start])
    }
}
