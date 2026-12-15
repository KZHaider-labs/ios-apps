import SwiftUI

/// The icon next to the name: tap it to choose icon and color in a popup,
/// so the editor never grows and never needs scrolling for them.
struct StyleButton: View {
    @Binding var iconName: String
    @Binding var colorName: String
    let color: Color

    @State private var isShowingPicker = false

    var body: some View {
        Button {
            isShowingPicker = true
        } label: {
            SubscriptionIconTile(symbol: iconName, color: color, size: 36)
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
        .popover(isPresented: $isShowingPicker, arrowEdge: .top) {
            StylePickerPopover(iconName: $iconName, colorName: $colorName)
                .presentationCompactAdaptation(.popover)
        }
    }
}
