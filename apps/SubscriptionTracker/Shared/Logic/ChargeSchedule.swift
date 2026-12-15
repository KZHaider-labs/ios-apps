import Foundation

/// Charge dates are always first charge + k × cycle (never "previous charge + cycle"),
/// so month ends don't drift: Jan 31 → Feb 28 → Mar 31. All dates are noon of their day.
enum ChargeSchedule {
    static func chargeDate(index: Int, plan: BillingPlan, calendar: Calendar) -> Date? {
        guard index >= 0, let start = DayKey.date(from: plan.firstChargeDayKey, calendar: calendar) else { return nil }
        let gregorian = DayKey.gregorian(like: calendar)
        let steps = plan.cycle.count * index
        let result: Date?
        switch plan.cycle.unit {
        case .week: result = gregorian.date(byAdding: .day, value: 7 * steps, to: start)
        case .month: result = gregorian.date(byAdding: .month, value: steps, to: start)
        case .year: result = gregorian.date(byAdding: .year, value: steps, to: start)
        }
        guard let date = result else { return nil }
        return DayKey.noon(of: date, calendar: calendar)
    }

    /// Index of the first charge on or after `day`. Equals the number of charges before `day`.
    static func firstIndex(onOrAfter day: Date, plan: BillingPlan, calendar: Calendar) -> Int? {
        guard let start = chargeDate(index: 0, plan: plan, calendar: calendar),
              let target = DayKey.noon(of: day, calendar: calendar) else { return nil }
        if start >= target { return 0 }

        // Start from an estimate that is never too high, then step forward.
        let maxDaysPerUnit: Int
        switch plan.cycle.unit {
        case .week: maxDaysPerUnit = 7
        case .month: maxDaysPerUnit = 31
        case .year: maxDaysPerUnit = 366
        }
        let days = DayKey.days(from: start, to: target, calendar: calendar)
        var index = max(0, days / (maxDaysPerUnit * plan.cycle.count) - 1)
        var steps = 0
        while let date = chargeDate(index: index, plan: plan, calendar: calendar), date < target {
            index += 1
            steps += 1
            if steps > 10_000 { return nil }
        }
        return index
    }

    /// The next charge on or after `day`; nil when cancelled or the plan is invalid.
    static func nextCharge(onOrAfter day: Date, plan: BillingPlan, calendar: Calendar) -> Charge? {
        guard plan.cancelledDayKey == nil,
              let index = firstIndex(onOrAfter: day, plan: plan, calendar: calendar),
              let date = chargeDate(index: index, plan: plan, calendar: calendar) else { return nil }
        return Charge(index: index, date: date, isTrialEnd: plan.hasFreeTrial && index == 0)
    }

    /// Charges paid so far: strictly before `day`, and before the cancel day if cancelled.
    static func chargeCount(before day: Date, plan: BillingPlan, calendar: Calendar) -> Int {
        guard let limit = countingLimit(day, plan: plan, calendar: calendar) else { return 0 }
        return firstIndex(onOrAfter: limit, plan: plan, calendar: calendar) ?? 0
    }

    /// The most recent paid charges, newest first.
    static func previousCharges(before day: Date, limit: Int, plan: BillingPlan, calendar: Calendar) -> [Date] {
        let count = chargeCount(before: day, plan: plan, calendar: calendar)
        guard count > 0, limit > 0 else { return [] }
        return (max(0, count - limit)..<count).reversed().compactMap { index in
            chargeDate(index: index, plan: plan, calendar: calendar)
        }
    }

    /// The next `limit` charges on or after `day`; empty when cancelled.
    static func upcomingCharges(onOrAfter day: Date, limit: Int, plan: BillingPlan, calendar: Calendar) -> [Charge] {
        guard limit > 0, let first = nextCharge(onOrAfter: day, plan: plan, calendar: calendar) else { return [] }
        return (first.index..<(first.index + limit)).compactMap { index in
            chargeDate(index: index, plan: plan, calendar: calendar).map { date in
                Charge(index: index, date: date, isTrialEnd: plan.hasFreeTrial && index == 0)
            }
        }
    }

    private static func countingLimit(_ day: Date, plan: BillingPlan, calendar: Calendar) -> Date? {
        guard let today = DayKey.noon(of: day, calendar: calendar) else { return nil }
        if let key = plan.cancelledDayKey, let cancelled = DayKey.date(from: key, calendar: calendar) {
            return min(today, cancelled)
        }
        return today
    }
}
