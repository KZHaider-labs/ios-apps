import SwiftUI

/// "[■] Icon and Color ›" row in the editor; opens the icon and color panel.
struct StyleRow: View {
    let symbol: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                SubscriptionIconTile(symbol: symbol, color: color, size: 28)
                Text("Icon and Color")
                    .foregroundStyle(Color.primary)
                Spacer(minLength: 8)
                Image(systemName: "chevron.forward")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(.tertiary)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
