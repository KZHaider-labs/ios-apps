import Foundation
import SwiftData

/// Named SubscriptionItem (not Subscription) to avoid clashing with Combine's `Subscription`.
@Model
final class SubscriptionItem {
    var name: String = ""
    /// Whole minor units: 999 = 9.99 USD, 1500 = 1500 JPY, 1250 = 1.250 KWD.
    var priceMinorUnits: Int = 0
    var priceFractionDigits: Int = 2
    var currencyCode: String = "USD"
    var cycleUnitRaw: String = "month"
    var cycleCount: Int = 1
    /// "yyyy-MM-dd". With a free trial, this is the day the trial ends (the first paid charge).
    var firstChargeDayKey: String = ""
    var hasFreeTrial: Bool = false
    var isCancelled: Bool = false
    var cancelledDayKey: String? = nil
    var iconName: String = "creditcard.fill"
    var colorName: String = "blue"
    var createdAt: Date = Date()

    init(draft: SubscriptionDraft, today: Date, calendar: Calendar = .current) {
        self.name = draft.name
        self.priceMinorUnits = draft.priceMinorUnits
        self.priceFractionDigits = draft.priceFractionDigits
        self.currencyCode = draft.currencyCode
        self.cycleUnitRaw = draft.cycleUnit.rawValue
        self.cycleCount = draft.cycleCount
        self.firstChargeDayKey = DayKey.key(for: draft.firstChargeDate, calendar: calendar)
        self.hasFreeTrial = draft.hasFreeTrial
        self.isCancelled = !draft.isActive
        self.cancelledDayKey = draft.isActive ? nil : DayKey.key(for: today, calendar: calendar)
        self.iconName = draft.iconName
        self.colorName = draft.colorName
        self.createdAt = Date()
    }

    func apply(_ draft: SubscriptionDraft, today: Date, calendar: Calendar = .current) {
        name = draft.name
        priceMinorUnits = draft.priceMinorUnits
        priceFractionDigits = draft.priceFractionDigits
        currencyCode = draft.currencyCode
        cycleUnitRaw = draft.cycleUnit.rawValue
        cycleCount = draft.cycleCount
        firstChargeDayKey = DayKey.key(for: draft.firstChargeDate, calendar: calendar)
        hasFreeTrial = draft.hasFreeTrial
        iconName = draft.iconName
        colorName = draft.colorName
        if draft.isActive {
            resume()
        } else if !isCancelled {
            cancel(today: today, calendar: calendar)
        }
    }

    func cancel(today: Date, calendar: Calendar = .current) {
        isCancelled = true
        cancelledDayKey = DayKey.key(for: today, calendar: calendar)
    }

    func resume() {
        isCancelled = false
        cancelledDayKey = nil
    }
}

extension SubscriptionItem {
    var cycleUnit: CycleUnit {
        CycleUnit(rawValue: cycleUnitRaw) ?? .month
    }

    var cycle: BillingCycle {
        BillingCycle(unit: cycleUnit, count: cycleCount)
    }

    var plan: BillingPlan {
        let cancelledKey = isCancelled ? (cancelledDayKey ?? DayKey.key(for: Date(), calendar: .current)) : nil
        return BillingPlan(firstChargeDayKey: firstChargeDayKey, cycle: cycle, hasFreeTrial: hasFreeTrial, cancelledDayKey: cancelledKey)
    }

    var price: Decimal {
        Money.amount(minorUnits: priceMinorUnits, fractionDigits: priceFractionDigits)
    }

    var formattedPrice: String {
        Money.format(price, code: currencyCode)
    }

    var costItem: CostItem {
        CostItem(currencyCode: currencyCode, price: price, cycle: cycle, isCancelled: isCancelled)
    }

    func nextCharge(today: Date) -> Charge? {
        ChargeSchedule.nextCharge(onOrAfter: today, plan: plan, calendar: .current)
    }
}
