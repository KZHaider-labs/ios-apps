import SwiftUI

/// Icon and color are optional, so they're folded away by default:
/// the rest of the editor then fits on one screen.
struct EditorStyleSection: View {
    @Binding var iconName: String
    @Binding var colorName: String
    let color: Color

    @State private var isExpanded = false

    var body: some View {
        Section {
            DisclosureGroup(isExpanded: $isExpanded) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Icon")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    IconPickerView(selection: $iconName, color: color)
                    Text("Color")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    ColorPaletteView(selection: $colorName)
                }
                .padding(.vertical, 4)
            } label: {
                HStack(spacing: 12) {
                    SubscriptionIconTile(symbol: iconName, color: color, size: 28)
                    Text("Icon and Color")
                }
            }
        }
    }
}
