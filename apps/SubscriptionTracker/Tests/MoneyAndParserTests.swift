import XCTest

final class MoneyAndParserTests: XCTestCase {
    private let english = Locale(identifier: "en_US")

    // MARK: Money

    func testFractionDigits() {
        XCTAssertEqual(Money.fractionDigits(forCurrency: "USD"), 2)
        XCTAssertEqual(Money.fractionDigits(forCurrency: "EUR"), 2)
        XCTAssertEqual(Money.fractionDigits(forCurrency: "PKR"), 2)
        XCTAssertEqual(Money.fractionDigits(forCurrency: "JPY"), 0)
        XCTAssertEqual(Money.fractionDigits(forCurrency: "KRW"), 0)
        XCTAssertEqual(Money.fractionDigits(forCurrency: "KWD"), 3)
        XCTAssertEqual(Money.fractionDigits(forCurrency: "BHD"), 3)
        XCTAssertEqual(Money.fractionDigits(forCurrency: "ZZZ"), 2)
    }

    func testAmountFromMinorUnits() {
        XCTAssertEqual(Money.amount(minorUnits: 999, fractionDigits: 2), Decimal(999) / 100)
        XCTAssertEqual(Money.amount(minorUnits: 1500, fractionDigits: 0), 1500)
        XCTAssertEqual(Money.amount(minorUnits: 1250, fractionDigits: 3), Decimal(125) / 100)
    }

    func testFormattingInEnglish() {
        XCTAssertEqual(Money.format(Decimal(999) / 100, code: "USD", locale: english), "$9.99")
        XCTAssertEqual(Money.format(10, code: "USD", locale: english), "$10")
        XCTAssertEqual(Money.format(1500, code: "JPY", locale: english), "¥1,500")
    }

    // MARK: Currencies

    func testCatalog() {
        let all = CurrencyCatalog.all(nameLocale: english)
        let codes = all.map(\.code)
        for code in ["USD", "JPY", "KWD", "PKR", "IDR", "XOF"] {
            XCTAssertTrue(codes.contains(code), code)
        }
        XCTAssertEqual(Set(codes).count, codes.count)

        let dollars = CurrencyCatalog.filter(all, query: "dollar").map(\.code)
        XCTAssertTrue(dollars.contains("USD"))
        XCTAssertTrue(dollars.contains("CAD"))
        XCTAssertEqual(CurrencyCatalog.filter(all, query: "jp").first?.code, "JPY")
        XCTAssertEqual(CurrencyCatalog.filter(all, query: "  ").count, all.count)
    }

    func testDeviceCurrency() {
        XCTAssertEqual(CurrencyCatalog.deviceCurrencyCode(Locale(identifier: "de_DE")), "EUR")
        XCTAssertEqual(CurrencyCatalog.deviceCurrencyCode(Locale(identifier: "ja_JP")), "JPY")
        XCTAssertEqual(CurrencyCatalog.deviceCurrencyCode(Locale(identifier: "ur_PK")), "PKR")
    }

    // MARK: Parser

    private func parse(_ text: String, digits: Int = 2, separator: String = ".") -> Int? {
        PriceParser.minorUnits(from: text, fractionDigits: digits, decimalSeparator: separator)
    }

    func testParsesLocalizedInput() {
        XCTAssertEqual(parse("9,99", separator: ","), 999)
        XCTAssertEqual(parse("9.99", separator: ","), 999)
        XCTAssertEqual(parse("1.234,56", separator: ","), 123456)
        XCTAssertEqual(parse("1,234.56"), 123456)
        XCTAssertEqual(parse("1,500", digits: 0), 1500)
        XCTAssertEqual(parse("1.500", digits: 0, separator: ","), 1500)
        XCTAssertEqual(parse("12.345", digits: 3), 12345)
        XCTAssertEqual(parse("٩٫٩٩", separator: "٫"), 999)
        XCTAssertEqual(parse("1\u{00A0}500", separator: ","), 150000)
        XCTAssertEqual(parse("10"), 1000)
        XCTAssertEqual(parse("0.5"), 50)
    }

    func testRejectsBadInput() {
        XCTAssertNil(parse("9.999"))
        XCTAssertNil(parse("1.5", digits: 0))
        XCTAssertNil(parse(""))
        XCTAssertNil(parse("abc"))
        XCTAssertNil(parse("."))
        XCTAssertNil(parse("12-3"))
    }

    func testEditingText() {
        XCTAssertEqual(PriceParser.editingText(minorUnits: 999, fractionDigits: 2, locale: english), "9.99")
        XCTAssertEqual(PriceParser.editingText(minorUnits: 1000, fractionDigits: 2, locale: english), "10")
        XCTAssertEqual(PriceParser.editingText(minorUnits: 1500, fractionDigits: 0, locale: Locale(identifier: "de_DE")), "1500")
        XCTAssertEqual(PriceParser.editingText(minorUnits: 999, fractionDigits: 2, locale: Locale(identifier: "de_DE")), "9,99")
    }
}
