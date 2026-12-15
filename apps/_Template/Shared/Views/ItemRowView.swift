import SwiftUI

struct ItemRowView: View {
    let item: Item

    @ScaledMetric(relativeTo: .body) private var tileSize: CGFloat = 36

    var body: some View {
        HStack(spacing: 12) {
            IconTile(symbol: item.symbol, color: item.tint, size: tileSize)
            Text(item.name)
                .font(.body)
        }
        .padding(.vertical, 2)
        .accessibilityElement(children: .combine)
    }
}
