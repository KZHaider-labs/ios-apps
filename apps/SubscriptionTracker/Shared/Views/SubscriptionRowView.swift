import SwiftUI

struct SubscriptionRowView: View {
    let item: SubscriptionItem
    let charge: Charge?
    let today: Date

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .body) private var tileSize: CGFloat = 36

    var body: some View {
        Group {
            if dynamicTypeSize.isAccessibilitySize {
                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 12) {
                        tile
                        name
                    }
                    priceLine
                    RenewalLabel(charge: charge, today: today)
                }
            } else {
                // Side by side when name, price and date fit on one line each;
                // otherwise the date moves under the price instead of squeezing it.
                ViewThatFits(in: .horizontal) {
                    HStack(alignment: .top, spacing: 12) {
                        tile
                        VStack(alignment: .leading, spacing: 2) {
                            name
                            priceLine
                        }
                        Spacer(minLength: 8)
                        RenewalLabel(charge: charge, today: today)
                    }
                    HStack(alignment: .top, spacing: 12) {
                        tile
                        VStack(alignment: .leading, spacing: 3) {
                            name
                            priceLine
                            RenewalLabel(charge: charge, today: today)
                        }
                        Spacer(minLength: 0)
                    }
                }
            }
        }
        .padding(.vertical, 2)
        .accessibilityElement(children: .combine)
    }

    private var tile: some View {
        SubscriptionIconTile(symbol: item.symbol, color: item.isCancelled ? .gray : item.tint, size: tileSize)
    }

    private var name: some View {
        Text(item.name)
            .font(.body)
            .lineLimit(dynamicTypeSize.isAccessibilitySize ? nil : 2)
            .foregroundStyle(item.isCancelled ? Color.secondary : Color.primary)
    }

    private var priceLine: some View {
        Text(verbatim: SubscriptionText.priceLine(
            price: item.formattedPrice,
            cycle: item.cycle,
            trialPending: charge?.isTrialEnd ?? false
        ))
        .font(.subheadline)
        .foregroundStyle(.secondary)
    }
}
