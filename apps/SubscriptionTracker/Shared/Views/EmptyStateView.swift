import SwiftUI

struct EmptyStateView: View {
    let onAdd: () -> Void

    var body: some View {
        ContentUnavailableView {
            Label("No Subscriptions Yet", systemImage: "calendar.badge.clock")
        } description: {
            Text("Add what you pay for and see what renews next, so you can cancel before you're charged.")
        } actions: {
            Button("Add Your First Subscription", action: onAdd)
                .buttonStyle(.borderedProminent)
        }
    }
}
