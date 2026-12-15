import SwiftUI

struct ItemDetailView: View {
    let item: Item
    let today: Date
    let onEdit: () -> Void

    var body: some View {
        Form {
            Section {
                VStack(spacing: 8) {
                    IconTile(symbol: item.symbol, color: item.tint, size: 64)
                    Text(item.name)
                        .font(.title3.weight(.semibold))
                        .multilineTextAlignment(.center)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 8)
                .accessibilityElement(children: .combine)
            }

            Section {
                LabeledContent("Created") {
                    Text(item.createdAt, format: .dateTime.day().month(.abbreviated).year())
                }
            }
        }
        .formStyle(.grouped)
        .navigationTitle(item.name)
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
        #if os(macOS)
        .frame(maxWidth: 560)
        .frame(maxWidth: .infinity)
        #endif
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(action: onEdit) {
                    Label("Edit", systemImage: "pencil")
                }
            }
        }
    }
}
