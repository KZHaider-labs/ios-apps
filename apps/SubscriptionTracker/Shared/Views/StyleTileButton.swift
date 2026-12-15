import SwiftUI

/// The icon next to the name, with a pencil badge. Tapping it opens the icon and color panel.
struct StyleTileButton: View {
    let symbol: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            SubscriptionIconTile(symbol: symbol, color: color, size: 36)
                .overlay(alignment: .bottomTrailing) {
                    Image(systemName: "pencil.circle.fill")
                        .symbolRenderingMode(.palette)
                        .foregroundStyle(Color.white, Color.accentColor)
                        .font(.system(size: 15))
                        .offset(x: 5, y: 5)
                }
        }
        .buttonStyle(.borderless)
        .accessibilityLabel(Text("Icon and Color"))
    }
}
