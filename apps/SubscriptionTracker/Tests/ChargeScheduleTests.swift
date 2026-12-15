import XCTest

final class ChargeScheduleTests: XCTestCase {
    private func calendar(_ zone: String = "UTC") -> Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: zone) ?? .current
        return calendar
    }

    private func date(_ y: Int, _ m: Int, _ d: Int, hour: Int = 12, minute: Int = 0, _ cal: Calendar) throws -> Date {
        try XCTUnwrap(cal.date(from: DateComponents(year: y, month: m, day: d, hour: hour, minute: minute)))
    }

    private func plan(_ start: String, _ unit: CycleUnit, every count: Int = 1, trial: Bool = false, cancelled: String? = nil) -> BillingPlan {
        BillingPlan(firstChargeDayKey: start, cycle: BillingCycle(unit: unit, count: count), hasFreeTrial: trial, cancelledDayKey: cancelled)
    }

    private func keys(_ plan: BillingPlan, count: Int, _ cal: Calendar) -> [String] {
        (0..<count).compactMap { ChargeSchedule.chargeDate(index: $0, plan: plan, calendar: cal) }
            .map { DayKey.key(for: $0, calendar: cal) }
    }

    func testMonthEndDoesNotDrift() {
        let cal = calendar()
        XCTAssertEqual(
            keys(plan("2026-01-31", .month), count: 5, cal),
            ["2026-01-31", "2026-02-28", "2026-03-31", "2026-04-30", "2026-05-31"]
        )
        XCTAssertEqual(keys(plan("2024-01-31", .month), count: 2, cal), ["2024-01-31", "2024-02-29"])
    }

    func testLeapDayYearly() {
        XCTAssertEqual(
            keys(plan("2024-02-29", .year), count: 5, calendar()),
            ["2024-02-29", "2025-02-28", "2026-02-28", "2027-02-28", "2028-02-29"]
        )
    }

    func testWeeklyAcrossDaylightSaving() throws {
        let newYork = calendar("America/New_York")
        XCTAssertEqual(keys(plan("2026-03-01", .week), count: 3, newYork), ["2026-03-01", "2026-03-08", "2026-03-15"])
        XCTAssertEqual(DayKey.days(from: try date(2026, 3, 1, newYork), to: try date(2026, 3, 8, newYork), calendar: newYork), 7)

        let berlin = calendar("Europe/Berlin")
        XCTAssertEqual(keys(plan("2026-10-18", .week), count: 3, berlin), ["2026-10-18", "2026-10-25", "2026-11-01"])
        XCTAssertEqual(DayKey.days(from: try date(2026, 10, 18, berlin), to: try date(2026, 10, 25, berlin), calendar: berlin), 7)
    }

    func testEveryThreeMonthsAndOtherCounts() {
        let cal = calendar()
        XCTAssertEqual(
            keys(plan("2026-01-31", .month, every: 3), count: 5, cal),
            ["2026-01-31", "2026-04-30", "2026-07-31", "2026-10-31", "2027-01-31"]
        )
        XCTAssertEqual(keys(plan("2025-11-30", .month, every: 3), count: 3, cal), ["2025-11-30", "2026-02-28", "2026-05-30"])
        XCTAssertEqual(keys(plan("2026-01-01", .week, every: 2), count: 3, cal), ["2026-01-01", "2026-01-15", "2026-01-29"])
        XCTAssertEqual(keys(plan("2026-06-15", .year, every: 2), count: 3, cal), ["2026-06-15", "2028-06-15", "2030-06-15"])
    }

    func testRenewalDayCountsAsUpcoming() throws {
        let tokyo = calendar("Asia/Tokyo")
        let subscription = plan("2026-01-15", .month)
        for today in [try date(2026, 3, 15, hour: 23, minute: 30, tokyo), try date(2026, 3, 15, hour: 0, minute: 5, tokyo)] {
            let next = try XCTUnwrap(ChargeSchedule.nextCharge(onOrAfter: today, plan: subscription, calendar: tokyo))
            XCTAssertEqual(DayKey.key(for: next.date, calendar: tokyo), "2026-03-15")
            XCTAssertEqual(DayKey.days(from: today, to: next.date, calendar: tokyo), 0)
            XCTAssertEqual(ChargeSchedule.chargeCount(before: today, plan: subscription, calendar: tokyo), 2)
        }
    }

    func testFirstPaymentInTheFuture() throws {
        let cal = calendar()
        let today = try date(2026, 12, 15, cal)
        let subscription = plan("2027-01-01", .month)
        XCTAssertEqual(ChargeSchedule.nextCharge(onOrAfter: today, plan: subscription, calendar: cal)?.index, 0)
        XCTAssertEqual(ChargeSchedule.chargeCount(before: today, plan: subscription, calendar: cal), 0)
        XCTAssertEqual(ChargeSchedule.previousCharges(before: today, limit: 3, plan: subscription, calendar: cal), [])
    }

    func testFreeTrial() throws {
        let cal = calendar()
        let subscription = plan("2026-12-20", .month, trial: true)

        let duringTrial = try date(2026, 12, 15, cal)
        let first = try XCTUnwrap(ChargeSchedule.nextCharge(onOrAfter: duringTrial, plan: subscription, calendar: cal))
        XCTAssertTrue(first.isTrialEnd)
        XCTAssertEqual(DayKey.days(from: duringTrial, to: first.date, calendar: cal), 5)
        XCTAssertEqual(ChargeSchedule.chargeCount(before: duringTrial, plan: subscription, calendar: cal), 0)

        let later = try date(2027, 1, 21, cal)
        let next = try XCTUnwrap(ChargeSchedule.nextCharge(onOrAfter: later, plan: subscription, calendar: cal))
        XCTAssertFalse(next.isTrialEnd)
        XCTAssertEqual(DayKey.key(for: next.date, calendar: cal), "2027-02-20")
        XCTAssertEqual(ChargeSchedule.chargeCount(before: later, plan: subscription, calendar: cal), 2)
    }

    func testCancelledStopsCharges() throws {
        let cal = calendar()
        let today = try date(2026, 12, 15, cal)
        let subscription = plan("2026-01-10", .month, cancelled: "2026-04-10")
        XCTAssertNil(ChargeSchedule.nextCharge(onOrAfter: today, plan: subscription, calendar: cal))
        XCTAssertEqual(ChargeSchedule.upcomingCharges(onOrAfter: today, limit: 3, plan: subscription, calendar: cal), [])
        XCTAssertEqual(ChargeSchedule.chargeCount(before: today, plan: subscription, calendar: cal), 3)
    }

    func testPreviousAndUpcomingLists() throws {
        let cal = calendar()
        let today = try date(2026, 6, 15, cal)
        let subscription = plan("2026-01-31", .month)
        XCTAssertEqual(
            ChargeSchedule.previousCharges(before: today, limit: 3, plan: subscription, calendar: cal).map { DayKey.key(for: $0, calendar: cal) },
            ["2026-05-31", "2026-04-30", "2026-03-31"]
        )
        XCTAssertEqual(
            ChargeSchedule.upcomingCharges(onOrAfter: today, limit: 3, plan: subscription, calendar: cal).map { DayKey.key(for: $0.date, calendar: cal) },
            ["2026-06-30", "2026-07-31", "2026-08-31"]
        )
    }

    func testLongHistoryMatchesSimpleLoop() throws {
        let cal = calendar()
        let today = try date(2026, 12, 15, cal)
        for unit in CycleUnit.allCases {
            let subscription = plan("2016-01-01", unit)
            var expected = 0
            while let charge = ChargeSchedule.chargeDate(index: expected, plan: subscription, calendar: cal),
                  DayKey.key(for: charge, calendar: cal) < "2026-12-15" {
                expected += 1
            }
            XCTAssertEqual(ChargeSchedule.firstIndex(onOrAfter: today, plan: subscription, calendar: cal), expected, "\(unit)")
        }
    }

    func testOtherCalendarsGiveSameDays() throws {
        var islamic = Calendar(identifier: .islamicUmmAlQura)
        islamic.timeZone = TimeZone(identifier: "UTC") ?? .current
        let gregorian = calendar()
        let subscription = plan("2026-01-31", .month)
        XCTAssertEqual(keys(subscription, count: 4, islamic), keys(subscription, count: 4, gregorian))
        let day = try date(2026, 12, 15, gregorian)
        XCTAssertEqual(DayKey.key(for: day, calendar: islamic), "2026-12-15")
    }

    func testInvalidInputs() throws {
        let cal = calendar()
        XCTAssertNil(ChargeSchedule.chargeDate(index: 0, plan: plan("not-a-date", .month), calendar: cal))
        XCTAssertNil(ChargeSchedule.nextCharge(onOrAfter: try date(2026, 1, 1, cal), plan: plan("", .month), calendar: cal))
        XCTAssertEqual(BillingCycle(unit: .month, count: 0).count, 1)
        XCTAssertEqual(BillingCycle(unit: .month, count: 99).count, 12)
    }
}
