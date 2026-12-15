import Foundation

/// Turns what people type ("9,99", "1.234,56", "٩٫٩٩", "1 500") into minor units, and back.
enum PriceParser {
    static func minorUnits(from text: String, fractionDigits: Int, decimalSeparator: String) -> Int? {
        // 1. Normalize digits and separators; drop spaces and apostrophes used for grouping.
        var cleaned = ""
        for character in text {
            if let digit = asciiDigit(character) {
                cleaned.append(digit)
            } else if character == "٫" {
                cleaned.append(".")
            } else if character == "٬" {
                cleaned.append(",")
            } else if [" ", "\u{00A0}", "\u{202F}", "\u{200E}", "\u{200F}", "\u{061C}", "'", "’"].contains(character) {
                continue
            } else {
                cleaned.append(character)
            }
        }
        guard !cleaned.isEmpty else { return nil }

        // 2. Decide whether the last "," or "." is the decimal point.
        let decimalMark: Character = decimalSeparator == "," ? "," : "."
        let otherMark: Character = decimalMark == "," ? "." : ","
        var integerPart = cleaned
        var fraction = ""
        if let last = cleaned.lastIndex(where: { $0 == "," || $0 == "." }) {
            let after = String(cleaned[cleaned.index(after: last)...])
            let isDecimal: Bool
            if cleaned[last] == decimalMark {
                isDecimal = true
            } else {
                // "9.99" typed with a German keyboard setting: one foreign mark not followed by 3 digits.
                isDecimal = cleaned.filter { $0 == otherMark }.count == 1 && after.count != 3
            }
            if isDecimal {
                integerPart = String(cleaned[..<last])
                fraction = after
            }
        }

        // 3. Validate and combine.
        let integerDigits = integerPart.filter { $0 != "," && $0 != "." }
        guard !(integerDigits.isEmpty && fraction.isEmpty),
              integerDigits.allSatisfy(isASCIIDigit),
              fraction.allSatisfy(isASCIIDigit),
              fraction.count <= max(0, fractionDigits),
              integerDigits.count <= 12 else { return nil }

        let padded = fraction + String(repeating: "0", count: max(0, fractionDigits) - fraction.count)
        return Int((integerDigits.isEmpty ? "0" : integerDigits) + padded)
    }

    /// Text to prefill the price field when editing, in the user's locale, without grouping.
    static func editingText(minorUnits: Int, fractionDigits: Int, locale: Locale) -> String {
        let amount = Money.amount(minorUnits: minorUnits, fractionDigits: fractionDigits)
        let digits = Money.displayFractionDigits(for: amount, currencyDigits: fractionDigits)
        return amount.formatted(.number.precision(.fractionLength(digits)).grouping(.never).locale(locale))
    }

    private static func isASCIIDigit(_ character: Character) -> Bool {
        ("0"..."9").contains(character)
    }

    /// ASCII, Arabic-Indic, Persian and full-width digits → ASCII digit.
    private static func asciiDigit(_ character: Character) -> Character? {
        guard character.unicodeScalars.count == 1, let scalar = character.unicodeScalars.first else { return nil }
        let value = scalar.value
        let base: UInt32
        switch value {
        case 0x30...0x39: return character
        case 0x660...0x669: base = 0x660
        case 0x6F0...0x6F9: base = 0x6F0
        case 0xFF10...0xFF19: base = 0xFF10
        default: return nil
        }
        return Character(String(value - base))
    }
}
