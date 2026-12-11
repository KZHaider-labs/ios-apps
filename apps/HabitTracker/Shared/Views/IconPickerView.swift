import SwiftUI

struct IconPickerView: View {
    @Binding var selection: String
    let color: Color

    private let columns = [GridItem(.adaptive(minimum: 44), spacing: 12)]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(HabitIcons.all) { icon in
                let isSelected = icon.symbol == selection

                Button {
                    selection = icon.symbol
                } label: {
                    Image(systemName: icon.symbol)
                        .font(.title3)
                        .foregroundStyle(isSelected ? Color.white : Color.primary)
                        .frame(width: 44, height: 44)
                        .background {
                            RoundedRectangle(cornerRadius: 10, style: .continuous)
                                .fill(isSelected ? AnyShapeStyle(color) : AnyShapeStyle(HierarchicalShapeStyle.quaternary))
                        }
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(icon.label)
                .accessibilityAddTraits(isSelected ? .isSelected : [])
            }
        }
        .padding(.vertical, 4)
    }
}
