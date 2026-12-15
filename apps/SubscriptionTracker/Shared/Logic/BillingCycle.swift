import Foundation

enum CycleUnit: String, CaseIterable, Identifiable {
    case week, month, year

    var id: String { rawValue }
}

/// "Every `count` `unit`s", e.g. every 1 month or every 3 months. Count is kept within 1...12.
struct BillingCycle: Equatable {
    let unit: CycleUnit
    let count: Int

    init(unit: CycleUnit, count: Int) {
        self.unit = unit
        self.count = min(max(count, 1), 12)
    }
}

/// Everything needed to compute charge dates.
/// With a free trial, `firstChargeDayKey` is the day the trial ends (the first paid charge).
struct BillingPlan: Equatable {
    var firstChargeDayKey: String
    var cycle: BillingCycle
    var hasFreeTrial: Bool = false
    var cancelledDayKey: String? = nil
}

struct Charge: Equatable {
    let index: Int
    let date: Date
    let isTrialEnd: Bool
}
