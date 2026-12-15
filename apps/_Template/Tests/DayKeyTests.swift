import XCTest

final class DayKeyTests: XCTestCase {
    private func calendar(_ zone: String = "UTC") -> Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: zone) ?? .current
        return calendar
    }

    func testKeyFormatAndRoundTrip() throws {
        let cal = calendar()
        let date = try XCTUnwrap(cal.date(from: DateComponents(year: 2026, month: 3, day: 7, hour: 23)))
        let key = DayKey.key(for: date, calendar: cal)
        XCTAssertEqual(key, "2026-03-07")
        let back = try XCTUnwrap(DayKey.date(from: key, calendar: cal))
        XCTAssertEqual(DayKey.key(for: back, calendar: cal), key)
    }

    func testInvalidKeyReturnsNil() {
        XCTAssertNil(DayKey.date(from: "not-a-day", calendar: calendar()))
        XCTAssertNil(DayKey.date(from: "", calendar: calendar()))
    }

    func testDaysAcrossDaylightSaving() throws {
        let newYork = calendar("America/New_York")
        let start = try XCTUnwrap(newYork.date(from: DateComponents(year: 2026, month: 3, day: 7, hour: 9)))
        let end = try XCTUnwrap(newYork.date(from: DateComponents(year: 2026, month: 3, day: 9, hour: 8)))
        XCTAssertEqual(DayKey.days(from: start, to: end, calendar: newYork), 2)
        XCTAssertEqual(DayKey.days(from: end, to: start, calendar: newYork), -2)
    }

    func testOtherCalendarsGiveGregorianKeys() throws {
        var islamic = Calendar(identifier: .islamicUmmAlQura)
        islamic.timeZone = TimeZone(identifier: "UTC") ?? .current
        let date = try XCTUnwrap(calendar().date(from: DateComponents(year: 2026, month: 12, day: 15, hour: 12)))
        XCTAssertEqual(DayKey.key(for: date, calendar: islamic), "2026-12-15")
    }
}
