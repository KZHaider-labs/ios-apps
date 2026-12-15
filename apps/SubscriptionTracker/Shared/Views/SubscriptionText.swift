import Foundation

/// Localized phrases built from numbers and dates. Every phrase goes through String(localized:),
/// so translations and plural rules (Localizable.stringsdict) apply.
enum SubscriptionText {
    /// "$9.99 / month", "$30 / 3 months", or "Trial, then $9.99 / month".
    static func priceLine(price: String, cycle: BillingCycle, trialPending: Bool = false) -> String {
        let line = priceWithCycle(price: price, cycle: cycle)
        return trialPending ? String(localized: "Trial, then \(line)") : line
    }

    static func priceWithCycle(price: String, cycle: BillingCycle) -> String {
        if cycle.count == 1 {
            switch cycle.unit {
            case .week: return String(localized: "\(price) / week")
            case .month: return String(localized: "\(price) / month")
            case .year: return String(localized: "\(price) / year")
            }
        }
        let count = cycle.count
        let period: String
        switch cycle.unit {
        case .week: period = String(localized: "\(count) weeks")
        case .month: period = String(localized: "\(count) months")
        case .year: period = String(localized: "\(count) years")
        }
        return String(localized: "\(price) / \(period)")
    }

    /// Stepper label in the editor: "Every month", "Every 3 months".
    static func every(_ cycle: BillingCycle) -> String {
        let count = cycle.count
        switch cycle.unit {
        case .week: return String(localized: "Every \(count) weeks")
        case .month: return String(localized: "Every \(count) months")
        case .year: return String(localized: "Every \(count) years")
        }
    }

    /// Short text for list rows: "Today", "Tomorrow", "In 3 days", or a date.
    static func renewalShort(days: Int, date: Date, isTrialEnd: Bool, today: Date) -> String {
        if isTrialEnd {
            switch days {
            case ...0: return String(localized: "Trial ends today")
            case 1: return String(localized: "Trial ends tomorrow")
            case 2...7: return String(localized: "Trial ends in \(days) days")
            default: return String(localized: "Trial ends \(dateText(date, today: today))")
            }
        }
        switch days {
        case ...0: return String(localized: "Today")
        case 1: return String(localized: "Tomorrow")
        case 2...7: return String(localized: "In \(days) days")
        default: return dateText(date, today: today)
        }
    }

    /// Headline for the detail screen: "Renews today", "Renews in 3 days", "Trial ends tomorrow"...
    static func renewalLong(days: Int, date: Date, isTrialEnd: Bool, today: Date) -> String {
        if isTrialEnd {
            return renewalShort(days: days, date: date, isTrialEnd: true, today: today)
        }
        switch days {
        case ...0: return String(localized: "Renews today")
        case 1: return String(localized: "Renews tomorrow")
        case 2...7: return String(localized: "Renews in \(days) days")
        default: return String(localized: "Renews \(dateText(date, today: today))")
        }
    }

    /// "18 Jan", or "18 Jan 2027" when it isn't this year (order and words follow the locale).
    static func dateText(_ date: Date, today: Date) -> String {
        let calendar = Calendar.current
        if calendar.component(.year, from: date) == calendar.component(.year, from: today) {
            return date.formatted(.dateTime.month(.abbreviated).day())
        }
        return date.formatted(.dateTime.year().month(.abbreviated).day())
    }

    /// "$20 and €5", for the "Saving … a month" line.
    static func list(_ totals: [CurrencyTotal]) -> String {
        totals.map { Money.format($0.amount, code: $0.currencyCode) }.formatted(.list(type: .and))
    }
}
