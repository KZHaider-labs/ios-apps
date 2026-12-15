import SwiftUI
import SwiftData

struct ItemListView: View {
    @Query(sort: \Item.createdAt) private var items: [Item]

    @Binding var selection: Item?
    let today: Date
    let onAdd: () -> Void
    let onEdit: (Item) -> Void
    let onDelete: (Item) -> Void

    @State private var pendingDelete: Item?
    @State private var pendingDeleteName = ""

    var body: some View {
        Group {
            if items.isEmpty {
                EmptyStateView(onAdd: onAdd)
            } else {
                List(selection: $selection) {
                    ForEach(items) { item in
                        NavigationLink(value: item) {
                            ItemRowView(item: item)
                        }
                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                            Button {
                                requestDelete(item)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                            .tint(.red)

                            Button {
                                onEdit(item)
                            } label: {
                                Label("Edit", systemImage: "pencil")
                            }
                            .tint(.gray)
                        }
                        .contextMenu {
                            Button {
                                onEdit(item)
                            } label: {
                                Label("Edit", systemImage: "pencil")
                            }
                            Divider()
                            Button(role: .destructive) {
                                requestDelete(item)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle("Items")
        .navigationSplitViewColumnWidth(min: 240, ideal: 280)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(action: onAdd) {
                    Label("Add Item", systemImage: "plus")
                }
            }
        }
        .confirmationDialog(
            "Delete “\(pendingDeleteName)”?",
            isPresented: isConfirmingDelete,
            titleVisibility: .visible
        ) {
            Button("Delete", role: .destructive) {
                if let item = pendingDelete {
                    pendingDelete = nil
                    onDelete(item)
                }
            }
            Button("Cancel", role: .cancel) {
                pendingDelete = nil
            }
        } message: {
            Text("This can't be undone.")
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

    /// Keeps the name in a separate string so the dialog never reads a deleted model.
    private func requestDelete(_ item: Item) {
        pendingDeleteName = item.name
        pendingDelete = item
    }
}
