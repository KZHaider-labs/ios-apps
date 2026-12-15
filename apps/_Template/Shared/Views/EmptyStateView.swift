import SwiftUI

struct EmptyStateView: View {
    let onAdd: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label("No Items Yet", systemImage: "square.stack")
        } description: {
            Text("Add your first item to get started.")
        } actions: {
            Button("Add Your First Item", action: onAdd)
                .buttonStyle(.borderedProminent)
        }
    }
}
