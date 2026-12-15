import XCTest

final class CostMathTests: XCTestCase {
    private func money(_ minor: Int, _ digits: Int = 2) -> Decimal {
        Money.amount(minorUnits: minor, fractionDigits: digits)
    }

    private func r2(_ value: Decimal) -> Decimal {
        CostMath.rounded(value, fractionDigits: 2)
    }

    func testEquivalents() {
        let weekly = BillingCycle(unit: .week, count: 1)
        XCTAssertEqual(CostMath.yearlyEquivalent(price: 10, cycle: weekly), 520)
        XCTAssertEqual(r2(CostMath.monthlyEquivalent(price: 10, cycle: weekly)), money(4333))

        let biweekly = BillingCycle(unit: .week, count: 2)
        XCTAssertEqual(CostMath.yearlyEquivalent(price: 10, cycle: biweekly), 260)
        XCTAssertEqual(r2(CostMath.monthlyEquivalent(price: 10, cycle: biweekly)), money(2167))

        let monthly = BillingCycle(unit: .month, count: 1)
        XCTAssertEqual(CostMath.yearlyEquivalent(price: money(999), cycle: monthly), money(11988))
        XCTAssertEqual(CostMath.monthlyEquivalent(price: money(999), cycle: monthly), money(999))

        let quarterly = BillingCycle(unit: .month, count: 3)
        XCTAssertEqual(CostMath.monthlyEquivalent(price: 30, cycle: quarterly), 10)
        XCTAssertEqual(CostMath.yearlyEquivalent(price: 30, cycle: quarterly), 120)

        XCTAssertEqual(CostMath.monthlyEquivalent(price: 120, cycle: BillingCycle(unit: .year, count: 1)), 10)
        XCTAssertEqual(CostMath.yearlyEquivalent(price: 240, cycle: BillingCycle(unit: .year, count: 2)), 120)
    }

    func testZeroAndThreeDigitCurrencies() {
        XCTAssertEqual(CostMath.monthlyEquivalent(price: money(1500, 0), cycle: BillingCycle(unit: .year, count: 1)), 125)
        XCTAssertEqual(CostMath.yearlyEquivalent(price: money(1250, 3), cycle: BillingCycle(unit: .month, count: 1)), 15)
    }

    func testTotalsGroupedByCurrencyAndCancelledExcluded() {
        let monthly = BillingCycle(unit: .month, count: 1)
        let items = [
            CostItem(currencyCode: "USD", price: money(999), cycle: monthly, isCancelled: false),
            CostItem(currencyCode: "USD", price: money(1499), cycle: monthly, isCancelled: false),
            CostItem(currencyCode: "EUR", price: money(500), cycle: monthly, isCancelled: false),
            CostItem(currencyCode: "USD", price: money(2000), cycle: monthly, isCancelled: true),
        ]

        let active = CostMath.totals(items, period: .month, cancelled: false, preferredCurrency: "USD")
        XCTAssertEqual(active.map(\.currencyCode), ["USD", "EUR"])
        XCTAssertEqual(active.map { r2($0.amount) }, [money(2498), money(500)])

        let saving = CostMath.totals(items, period: .month, cancelled: true, preferredCurrency: "USD")
        XCTAssertEqual(saving.map(\.currencyCode), ["USD"])
        XCTAssertEqual(saving.map { r2($0.amount) }, [money(2000)])

        let yearly = CostMath.totals(items, period: .year, cancelled: false, preferredCurrency: "USD")
        XCTAssertEqual(yearly.map { r2($0.amount) }, [money(29976), money(6000)])
    }

    func testOrdering() {
        let monthly = BillingCycle(unit: .month, count: 1)
        let items = ["USD", "EUR", "PKR"].map { CostItem(currencyCode: $0, price: 1, cycle: monthly, isCancelled: false) }
        XCTAssertEqual(CostMath.totals(items, period: .month, cancelled: false, preferredCurrency: "PKR").map(\.currencyCode), ["PKR", "EUR", "USD"])
        XCTAssertEqual(CostMath.totals(items, period: .month, cancelled: false, preferredCurrency: nil).map(\.currencyCode), ["EUR", "PKR", "USD"])
        XCTAssertEqual(CostMath.totals([], period: .month, cancelled: false, preferredCurrency: "USD"), [])
    }
}
