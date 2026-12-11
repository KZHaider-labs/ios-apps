import XCTest

final class StreakCalculatorTests: XCTestCase {
    private let utc: Calendar = {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "UTC") ?? .current
        return calendar
    }()

    private func day(_ year: Int, _ month: Int, _ day: Int, _ calendar: Calendar? = nil) throws -> Date {
        let cal = calendar ?? utc
        return try XCTUnwrap(cal.date(from: DateComponents(year: year, month: month, day: day, hour: 12)))
    }

    private func keys(_ dates: [Date], _ calendar: Calendar? = nil) -> Set<String> {
        Set(dates.map { DayKey.key(for: $0, calendar: calendar ?? utc) })
    }

    func testEmptyIsZero() throws {
        let today = try day(2026, 12, 11)
        XCTAssertEqual(StreakCalculator.currentStreak(completedDays: [], today: today, calendar: utc), 0)
        XCTAssertEqual(StreakCalculator.bestStreak(completedDays: [], calendar: utc), 0)
    }

    func testOnlyTodayIsOne() throws {
        let today = try day(2026, 12, 11)
        XCTAssertEqual(StreakCalculator.currentStreak(completedDays: keys([today]), today: today, calendar: utc), 1)
    }

    func testOnlyYesterdayCountsWhenTodayNotDone() throws {
        let today = try day(2026, 12, 11)
        let done = keys([try day(2026, 12, 10)])
        XCTAssertEqual(StreakCalculator.currentStreak(completedDays: done, today: today, calendar: utc), 1)
    }

    func testThreeDaysInARow() throws {
        let today = try day(2026, 12, 11)
        let done = keys([today, try day(2026, 12, 10), try day(2026, 12, 9)])
        XCTAssertEqual(StreakCalculator.currentStreak(completedDays: done, today: today, calendar: utc), 3)
    }

    func testGapStopsTheStreak() throws {
        let today = try day(2026, 12, 11)
        let done = keys([today, try day(2026, 12, 10), try day(2026, 12, 8), try day(2026, 12, 7)])
        XCTAssertEqual(StreakCalculator.currentStreak(completedDays: done, today: today, calendar: utc), 2)
    }

    func testLastDoneTwoDaysAgoIsZero() throws {
        let today = try day(2026, 12, 11)
        let done = keys([try day(2026, 12, 9), try day(2026, 12, 8)])
        XCTAssertEqual(StreakCalculator.currentStreak(completedDays: done, today: today, calendar: utc), 0)
    }

    func testTogglingTodayExtendsStreak() throws {
        let today = try day(2026, 12, 11)
        var stored = Array(keys([try day(2026, 12, 10), try day(2026, 12, 9)]))
        XCTAssertEqual(StreakCalculator.currentStreak(completedDays: Set(stored), today: today, calendar: utc), 2)
        stored = DayKey.toggled(stored, key: DayKey.key(for: today, calendar: utc))
        XCTAssertEqual(StreakCalculator.currentStreak(completedDays: Set(stored), today: today, calendar: utc), 3)
    }

    func testBestStreakPicksLongestRun() throws {
        let done = keys([
            try day(2026, 11, 1), try day(2026, 11, 2),
            try day(2026, 11, 5), try day(2026, 11, 6), try day(2026, 11, 7), try day(2026, 11, 8),
            try day(2026, 11, 20),
        ])
        XCTAssertEqual(StreakCalculator.bestStreak(completedDays: done, calendar: utc), 4)
    }

    func testYearBoundary() throws {
        let today = try day(2027, 1, 1)
        let done = keys([try day(2026, 12, 30), try day(2026, 12, 31), today])
        XCTAssertEqual(StreakCalculator.currentStreak(completedDays: done, today: today, calendar: utc), 3)
        XCTAssertEqual(StreakCalculator.bestStreak(completedDays: done, calendar: utc), 3)
    }

    func testLeapDay() throws {
        let today = try day(2028, 3, 1)
        let done = keys([try day(2028, 2, 28), try day(2028, 2, 29), today])
        XCTAssertEqual(StreakCalculator.currentStreak(completedDays: done, today: today, calendar: utc), 3)
    }

    func testDaylightSavingWeek() throws {
        var newYork = Calendar(identifier: .gregorian)
        newYork.timeZone = try XCTUnwrap(TimeZone(identifier: "America/New_York"))
        // Clocks jump forward on 2026-03-08.
        let today = try day(2026, 3, 9, newYork)
        let done = keys([try day(2026, 3, 7, newYork), try day(2026, 3, 8, newYork), today], newYork)
        XCTAssertEqual(StreakCalculator.currentStreak(completedDays: done, today: today, calendar: newYork), 3)
        XCTAssertEqual(StreakCalculator.bestStreak(completedDays: done, calendar: newYork), 3)
    }
}
