import XCTest

final class DayKeyAndGridTests: XCTestCase {
    private func calendar(firstWeekday: Int = 1) -> Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "UTC") ?? .current
        calendar.firstWeekday = firstWeekday
        return calendar
    }

    func testKeyFormatAndRoundTrip() throws {
        let cal = calendar()
        let date = try XCTUnwrap(cal.date(from: DateComponents(year: 2026, month: 3, day: 7, hour: 23)))
        let key = DayKey.key(for: date, calendar: cal)
        XCTAssertEqual(key, "2026-03-07")
        let back = try XCTUnwrap(DayKey.date(from: key, calendar: cal))
        XCTAssertEqual(DayKey.key(for: back, calendar: cal), key)
        XCTAssertEqual(cal.component(.hour, from: back), 12)
    }

    func testInvalidKeyReturnsNil() {
        XCTAssertNil(DayKey.date(from: "not-a-day", calendar: calendar()))
        XCTAssertNil(DayKey.date(from: "", calendar: calendar()))
    }

    func testToggledAddsRemovesDedupesAndSorts() {
        XCTAssertEqual(
            DayKey.toggled(["2026-01-02", "2026-01-01"], key: "2026-01-03"),
            ["2026-01-01", "2026-01-02", "2026-01-03"]
        )
        XCTAssertEqual(DayKey.toggled(["2026-01-01", "2026-01-02"], key: "2026-01-01"), ["2026-01-02"])
        XCTAssertEqual(DayKey.toggled(["2026-01-02", "2026-01-02"], key: "2026-01-05"), ["2026-01-02", "2026-01-05"])
    }

    func testGridHas35DaysStartingOnFirstWeekday() throws {
        for firstWeekday in [1, 2, 7] {
            let cal = calendar(firstWeekday: firstWeekday)
            let today = try XCTUnwrap(cal.date(from: DateComponents(year: 2026, month: 12, day: 11, hour: 9)))
            let days = CalendarGrid.days(endingWeekOf: today, weeks: 5, calendar: cal)

            XCTAssertEqual(days.count, 35)
            let first = try XCTUnwrap(days.first)
            XCTAssertEqual(cal.component(.weekday, from: first), firstWeekday)

            let lastRowKeys = days.suffix(7).map { DayKey.key(for: $0, calendar: cal) }
            XCTAssertTrue(lastRowKeys.contains(DayKey.key(for: today, calendar: cal)))
        }
    }

    func testWeekdaySymbolsRotate() {
        let monday = CalendarGrid.weekdaySymbols(calendar: calendar(firstWeekday: 2))
        let sunday = CalendarGrid.weekdaySymbols(calendar: calendar(firstWeekday: 1))
        XCTAssertEqual(monday.count, 7)
        XCTAssertEqual(monday.first, sunday[1])
        XCTAssertEqual(monday.last, sunday[0])
    }
}
