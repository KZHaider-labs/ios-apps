import Combine
import SwiftUI
import SwiftData

struct RootView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.scenePhase) private var scenePhase

    @State private var selection: Item?
    @State private var isAdding = false
    @State private var editing: Item?
    /// "Today" for date logic; refreshed when the app becomes active and at midnight.
    @State private var today = Date()

    var body: some View {
        NavigationSplitView {
            ItemListView(
                selection: $selection,
                today: today,
                onAdd: { isAdding = true },
                onEdit: { item in editing = item },
                onDelete: delete
            )
        } detail: {
            if let item = selection, !item.isDeleted {
                ItemDetailView(item: item, today: today) {
                    editing = item
                }
            } else {
                ContentUnavailableView("Select an Item", systemImage: "square.stack")
            }
        }
        .sheet(isPresented: $isAdding) {
            ItemEditorView(item: nil, defaultColor: nextColorName(), onSave: add, onDelete: nil)
        }
        .sheet(item: $editing) { item in
            ItemEditorView(
                item: item,
                defaultColor: item.colorName,
                onSave: { draft in update(item, with: draft) },
                onDelete: { delete(item) }
            )
        }
        .onChange(of: scenePhase) { _, phase in
            if phase == .active {
                today = Date()
            }
        }
        .onReceive(
            NotificationCenter.default
                .publisher(for: .NSCalendarDayChanged)
                .receive(on: DispatchQueue.main)
        ) { _ in
            today = Date()
        }
        #if os(macOS)
        .frame(minWidth: 640, minHeight: 420)
        #endif
    }

    /// New items rotate through the palette so a fresh list isn't all one color.
    private func nextColorName() -> String {
        let count = (try? modelContext.fetchCount(FetchDescriptor<Item>())) ?? 0
        let colors = AppColor.allCases
        return colors[count % colors.count].rawValue
    }

    private func add(_ draft: ItemDraft) {
        modelContext.insert(Item(draft: draft))
        try? modelContext.save()
    }

    private func update(_ item: Item, with draft: ItemDraft) {
        item.apply(draft)
        try? modelContext.save()
    }

    /// Clears every reference first, then deletes one run-loop later,
    /// so views that are still animating out never read a deleted model.
    private func delete(_ item: Item) {
        editing = nil
        if selection == item {
            selection = nil
        }
        DispatchQueue.main.async {
            modelContext.delete(item)
            try? modelContext.save()
        }
    }
}
