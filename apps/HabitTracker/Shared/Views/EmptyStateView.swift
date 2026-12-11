import SwiftUI

struct EmptyStateView: View {
    let onAdd: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label("No Habits Yet", systemImage: "checklist")
        } description: {
            Text("Small things, done daily, add up. Add a habit and tick it off each day.")
        } actions: {
            Button("Add Your First Habit", action: onAdd)
                .buttonStyle(.borderedProminent)
        }
    }
}
