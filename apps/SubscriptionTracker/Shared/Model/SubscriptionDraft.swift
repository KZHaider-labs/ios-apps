import Foundation

/// The editor's result. Plain values, so the editor never touches the live model.
struct SubscriptionDraft {
    var name: String
    var priceMinorUnits: Int
    var priceFractionDigits: Int
    var currencyCode: String
    var cycleUnit: CycleUnit
    var cycleCount: Int
    var firstChargeDate: Date
    var hasFreeTrial: Bool
    var isActive: Bool
    var iconName: String
    var colorName: String
}
