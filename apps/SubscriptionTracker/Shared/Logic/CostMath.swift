import Foundation

enum CostPeriod {
    case month, year
}

struct CostItem {
    let currencyCode: String
    let price: Decimal
    let cycle: BillingCycle
    let isCancelled: Bool
}

struct CurrencyTotal: Equatable, Identifiable {
    let currencyCode: String
    let amount: Decimal

    var id: String { currencyCode }
}

/// Cost math in Decimal (no binary floating point). Sums are never rounded here; only display rounds.
enum CostMath {
    static func yearlyEquivalent(price: Decimal, cycle: BillingCycle) -> Decimal {
        let count = Decimal(cycle.count)
        switch cycle.unit {
        case .week: return price * 52 / count
        case .month: return price * 12 / count
        case .year: return price / count
        }
    }

    static func monthlyEquivalent(price: Decimal, cycle: BillingCycle) -> Decimal {
        yearlyEquivalent(price: price, cycle: cycle) / 12
    }

    /// Totals per currency for active (`cancelled == false`) or cancelled items.
    /// The preferred currency comes first, then the others by code.
    static func totals(_ items: [CostItem], period: CostPeriod, cancelled: Bool, preferredCurrency: String?) -> [CurrencyTotal] {
        var sums: [String: Decimal] = [:]
        for item in items where item.isCancelled == cancelled {
            let value: Decimal
            switch period {
            case .month: value = monthlyEquivalent(price: item.price, cycle: item.cycle)
            case .year: value = yearlyEquivalent(price: item.price, cycle: item.cycle)
            }
            sums[item.currencyCode, default: 0] += value
        }
        return sums
            .map { CurrencyTotal(currencyCode: $0.key, amount: $0.value) }
            .sorted { a, b in
                let aPreferred = a.currencyCode == preferredCurrency
                let bPreferred = b.currencyCode == preferredCurrency
                if aPreferred != bPreferred { return aPreferred }
                return a.currencyCode < b.currencyCode
            }
    }

    static func rounded(_ value: Decimal, fractionDigits: Int) -> Decimal {
        var input = value
        var result = Decimal()
        NSDecimalRound(&result, &input, fractionDigits, .plain)
        return result
    }
}
