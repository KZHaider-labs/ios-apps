import SwiftUI

/// Icon grid and color palette shown in the popup.
struct StylePickerPopover: View {
    @Binding var iconName: String
    @Binding var colorName: String

    private var color: Color {
        (SubColor(rawValue: colorName) ?? .blue).color
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                Text("Icon")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.secondary)
                IconPickerView(selection: $iconName, color: color)
                Text("Color")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.secondary)
                ColorPaletteView(selection: $colorName)
            }
            .padding(16)
        }
        .frame(width: 340, height: 470)
    }
}
