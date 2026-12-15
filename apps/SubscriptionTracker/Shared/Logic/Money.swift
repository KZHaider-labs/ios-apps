import Foundation

/// Prices are stored as whole minor units (cents, fils...) plus the number of fraction digits.
enum Money {
    /// ISO 4217 minor-unit exceptions; everything else uses 2.
    private static let zeroDigitCurrencies: Set<String> = [
        "BIF", "CLP", "DJF", "GNF", "ISK", "JPY", "KMF", "KRW", "PYG",
        "RWF", "UGX", "UYI", "VND", "VUV", "XAF", "XOF", "XPF",
    ]
    private static let threeDigitCurrencies: Set<String> = ["BHD", "IQD", "JOD", "KWD", "LYD", "OMR", "TND"]
    private static let fourDigitCurrencies: Set<String> = ["CLF", "UYW"]

    static func fractionDigits(forCurrency code: String) -> Int {
        let upper = code.uppercased()
        if zeroDigitCurrencies.contains(upper) { return 0 }
        if threeDigitCurrencies.contains(upper) { return 3 }
        if fourDigitCurrencies.contains(upper) { return 4 }
        return 2
    }

    static func amount(minorUnits: Int, fractionDigits: Int) -> Decimal {
        Decimal(
            sign: minorUnits < 0 ? .minus : .plus,
            exponent: -max(0, fractionDigits),
            significand: Decimal(minorUnits.magnitude)
        )
    }

    /// Whole amounts drop their decimals ("$10", "Rp 54.000"); others use the currency's digits.
    static func displayFractionDigits(for amount: Decimal, currencyDigits: Int) -> Int {
        let rounded = CostMath.rounded(amount, fractionDigits: currencyDigits)
        return rounded == CostMath.rounded(rounded, fractionDigits: 0) ? 0 : currencyDigits
    }

    /// Localized currency text, e.g. "$9.99", "1.234,56 €", "¥1,500".
    static func format(_ amount: Decimal, code: String, locale: Locale = .current) -> String {
        let digits = displayFractionDigits(for: amount, currencyDigits: fractionDigits(forCurrency: code))
        return amount.formatted(.currency(code: code).precision(.fractionLength(digits)).locale(locale))
    }
}
