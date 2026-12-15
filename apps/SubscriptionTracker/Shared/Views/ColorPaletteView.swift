import SwiftUI

struct ColorPaletteView: View {
    @Binding var selection: String

    private let columns = Array(repeating: GridItem(.flexible(minimum: 44), spacing: 8), count: 5)

    var body: some View {
        LazyVGrid(columns: columns, spacing: 8) {
            ForEach(SubColor.allCases) { item in
                let isSelected = item.rawValue == selection

                Button {
                    selection = item.rawValue
                } label: {
                    ZStack {
                        Circle()
                            .fill(item.color)
                            .frame(width: 30, height: 30)
                        if isSelected {
                            Circle()
                                .strokeBorder(item.color, lineWidth: 2)
                                .frame(width: 38, height: 38)
                            Image(systemName: "checkmark")
                                .font(.caption.bold())
                                .foregroundStyle(.white)
                        }
                    }
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(item.displayName)
                .accessibilityAddTraits(isSelected ? .isSelected : [])
            }
        }
        .padding(.vertical, 4)
    }
}
