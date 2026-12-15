import Combine
import SwiftUI
import SwiftData

struct RootView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.scenePhase) private var scenePhase
    @AppStorage("lastCurrencyCode") private var lastCurrencyCode = ""

    @State private var selection: SubscriptionItem?
    @State private var isAdding = false
    @State private var editing: SubscriptionItem?
    @State private var today = Date()

    var body: some View {
        NavigationSplitView {
            SubscriptionListView(
                selection: $selection,
                today: today,
                onAdd: { isAdding = true },
                onEdit: { item in editing = item },
                onDelete: delete,
                onSetCancelled: setCancelled
            )
        } detail: {
            if let item = selection, !item.isDeleted {
                SubscriptionDetailView(
                    item: item,
                    today: today,
                    onEdit: { editing = item },
                    onSetCancelled: { cancelled in setCancelled(item, cancelled) }
                )
            } else {
                ContentUnavailableView("Select a Subscription", systemImage: "creditcard")
            }
        }
        .sheet(isPresented: $isAdding) {
            SubscriptionEditorView(
                item: nil,
                today: today,
                defaultCurrency: defaultCurrency,
                defaultColor: nextColorName(),
                onSave: add,
                onDelete: nil
            )
        }
        .sheet(item: $editing) { item in
            SubscriptionEditorView(
                item: item,
                today: today,
                defaultCurrency: defaultCurrency,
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
        .frame(minWidth: 680, minHeight: 460)
        #endif
    }

    private var defaultCurrency: String {
        lastCurrencyCode.isEmpty ? CurrencyCatalog.deviceCurrencyCode(.current) : lastCurrencyCode
    }

    /// New subscriptions rotate through the palette so a fresh list isn't all one color.
    private func nextColorName() -> String {
        let count = (try? modelContext.fetchCount(FetchDescriptor<SubscriptionItem>())) ?? 0
        let colors = SubColor.allCases
        return colors[count % colors.count].rawValue
    }

    private func add(_ draft: SubscriptionDraft) {
        modelContext.insert(SubscriptionItem(draft: draft, today: today))
        lastCurrencyCode = draft.currencyCode
        try? modelContext.save()
    }

    private func update(_ item: SubscriptionItem, with draft: SubscriptionDraft) {
        item.apply(draft, today: today)
        lastCurrencyCode = draft.currencyCode
        try? modelContext.save()
    }

    private func setCancelled(_ item: SubscriptionItem, _ cancelled: Bool) {
        withAnimation(.snappy) {
            if cancelled {
                item.cancel(today: today)
            } else {
                item.resume()
            }
        }
        try? modelContext.save()
    }

    /// Clears every reference first, then deletes one run-loop later,
    /// so views that are still animating out never read a deleted model.
    private func delete(_ item: SubscriptionItem) {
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
