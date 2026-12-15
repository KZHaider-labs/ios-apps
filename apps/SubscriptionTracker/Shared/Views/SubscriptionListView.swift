import SwiftUI
import SwiftData

struct SubscriptionListView: View {
    @Query(sort: \SubscriptionItem.createdAt) private var items: [SubscriptionItem]

    @Binding var selection: SubscriptionItem?
    let today: Date
    let onAdd: () -> Void
    let onEdit: (SubscriptionItem) -> Void
    let onDelete: (SubscriptionItem) -> Void
    let onSetCancelled: (SubscriptionItem, Bool) -> Void

    @State private var pendingDelete: SubscriptionItem?
    @State private var pendingDeleteName = ""

    var body: some View {
        Group {
            if items.isEmpty {
                EmptyStateView(onAdd: onAdd)
            } else {
                list
            }
        }
        .navigationTitle("Upcoming")
        .navigationSplitViewColumnWidth(min: 280, ideal: 320)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(action: onAdd) {
                    Label("Add Subscription", systemImage: "plus")
                }
            }
        }
        .confirmationDialog(
            "Delete “\(pendingDeleteName)”?",
            isPresented: isConfirmingDelete,
            titleVisibility: .visible
        ) {
            Button("Delete Subscription", role: .destructive) {
                if let item = pendingDelete {
                    pendingDelete = nil
                    onDelete(item)
                }
            }
            Button("Cancel", role: .cancel) {
                pendingDelete = nil
            }
        } message: {
            Text("Its charge history is deleted too. This can't be undone.")
        }
    }

    private var list: some View {
        let groups = UpcomingGroups(items: items, today: today)
        let preferred = CurrencyCatalog.deviceCurrencyCode(.current)
        let costs = items.map { $0.costItem }

        return List(selection: $selection) {
            Section {
                TotalsCardView(
                    monthly: CostMath.totals(costs, period: .month, cancelled: false, preferredCurrency: preferred),
                    yearly: CostMath.totals(costs, period: .year, cancelled: false, preferredCurrency: preferred),
                    saving: CostMath.totals(costs, period: .month, cancelled: true, preferredCurrency: preferred)
                )
            }
            if !groups.soon.isEmpty {
                Section("Next 7 Days") { rows(groups.soon) }
            }
            if !groups.later.isEmpty {
                Section("Later") { rows(groups.later) }
            }
            if !groups.cancelled.isEmpty {
                // Separate key from the "Cancelled" badge: many languages need a plural here.
                Section("Cancelled Subscriptions") { rows(groups.cancelled) }
            }
        }
    }

    @ViewBuilder
    private func rows(_ entries: [UpcomingEntry]) -> some View {
        ForEach(entries) { entry in
            NavigationLink(value: entry.item) {
                SubscriptionRowView(item: entry.item, charge: entry.charge, today: today)
            }
            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                Button {
                    requestDelete(entry.item)
                } label: {
                    Label("Delete", systemImage: "trash")
                }
                .tint(.red)

                Button {
                    onEdit(entry.item)
                } label: {
                    Label("Edit", systemImage: "pencil")
                }
                .tint(.gray)
            }
            .swipeActions(edge: .leading) {
                cancelResumeButton(entry.item)
            }
            .contextMenu {
                Button {
                    onEdit(entry.item)
                } label: {
                    Label("Edit", systemImage: "pencil")
                }
                cancelResumeButton(entry.item)
                Divider()
                Button(role: .destructive) {
                    requestDelete(entry.item)
                } label: {
                    Label("Delete", systemImage: "trash")
                }
            }
        }
    }

    @ViewBuilder
    private func cancelResumeButton(_ item: SubscriptionItem) -> some View {
        if item.isCancelled {
            Button {
                onSetCancelled(item, false)
            } label: {
                Label("Resume", systemImage: "arrow.clockwise.circle")
            }
            .tint(.green)
        } else {
            Button {
                onSetCancelled(item, true)
            } label: {
                Label("Mark as Cancelled", systemImage: "xmark.circle")
            }
            .tint(.orange)
        }
    }

    private var isConfirmingDelete: Binding<Bool> {
        Binding(
            get: { pendingDelete != nil },
            set: { isPresented in
                if !isPresented {
                    pendingDelete = nil
                }
            }
        )
    }

    private func requestDelete(_ item: SubscriptionItem) {
        pendingDeleteName = item.name
        pendingDelete = item
    }
}
