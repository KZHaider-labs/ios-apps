import SwiftUI

/// Half-height panel with the icon grid and color palette.
struct StylePickerSheet: View {
    @Binding var iconName: String
    @Binding var colorName: String

    @Environment(\.dismiss) private var dismiss

    private var color: Color {
        (AppColor(rawValue: colorName) ?? .blue).color
    }

    var body: some View {
        NavigationStack {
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
            .navigationTitle("Icon and Color")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .presentationDetents([.fraction(0.62), .large])
        .presentationDragIndicator(.visible)
        #if os(macOS)
        .frame(minWidth: 420, minHeight: 460)
        #endif
    }
}
