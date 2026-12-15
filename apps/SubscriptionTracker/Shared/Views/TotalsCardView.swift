import SwiftUI

/// Top of the list: cost per month and per year for each currency, plus what cancelling saved.
struct TotalsCardView: View {
    let monthly: [CurrencyTotal]
    let yearly: [CurrencyTotal]
    let saving: [CurrencyTotal]

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            if monthly.isEmpty {
                Text("No active subscriptions")
                    .foregroundStyle(.secondary)
            } else if dynamicTypeSize.isAccessibilitySize {
                stacked
            } else {
                grid
            }

            if !saving.isEmpty {
                Divider()
                Label {
                    Text("Saving \(SubscriptionText.list(saving)) a month")
                } icon: {
                    Image(systemName: "arrow.down.circle.fill")
                        .foregroundStyle(.green)
                }
                .font(.subheadline)
            }
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
    }

    /// Month on the leading edge, year on the trailing edge, one row per currency.
    private var grid: some View {
        VStack(spacing: 4) {
            HStack {
                Text("Per month")
                Spacer(minLength: 16)
                Text("Per year")
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)

            ForEach(monthly) { total in
                HStack(alignment: .firstTextBaseline) {
                    Text(verbatim: Money.format(total.amount, code: total.currencyCode))
                        .font(.title3.weight(.semibold))
                    Spacer(minLength: 16)
                    Text(verbatim: yearlyText(total.currencyCode))
                        .foregroundStyle(.secondary)
                }
            }
        }
        .monospacedDigit()
    }

    private var stacked: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(monthly) { total in
                VStack(alignment: .leading, spacing: 2) {
                    Text(verbatim: SubscriptionText.priceWithCycle(
                        price: Money.format(total.amount, code: total.currencyCode),
                        cycle: BillingCycle(unit: .month, count: 1)
                    ))
                    .font(.title3.weight(.semibold))
                    Text(verbatim: SubscriptionText.priceWithCycle(
                        price: yearlyText(total.currencyCode),
                        cycle: BillingCycle(unit: .year, count: 1)
                    ))
                    .foregroundStyle(.secondary)
                }
            }
        }
    }

    private func yearlyText(_ code: String) -> String {
        let amount = yearly.first { $0.currencyCode == code }?.amount ?? 0
        return Money.format(amount, code: code)
    }
}
