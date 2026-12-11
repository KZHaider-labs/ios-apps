import Combine
import SwiftUI
import SwiftData

struct HabitDraft {
    var name: String
    var iconName: String
    var colorName: String
}

struct RootView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.scenePhase) private var scenePhase

    @State private var selection: Habit?
    @State private var isAddingHabit = false
    @State private var editingHabit: Habit?
    @State private var today = Date()

    var body: some View {
        NavigationSplitView {
            HabitListView(
                selection: $selection,
                today: today,
                onAdd: { isAddingHabit = true },
                onEdit: { habit in editingHabit = habit },
                onDelete: delete
            )
        } detail: {
            if let habit = selection, !habit.isDeleted {
                HabitDetailView(habit: habit, today: today) {
                    editingHabit = habit
                }
            } else {
                ContentUnavailableView("Select a Habit", systemImage: "checklist")
            }
        }
        .sheet(isPresented: $isAddingHabit) {
            HabitEditorView(habit: nil, onSave: addHabit, onDelete: nil)
        }
        .sheet(item: $editingHabit) { habit in
            HabitEditorView(
                habit: habit,
                onSave: { draft in update(habit, with: draft) },
                onDelete: { delete(habit) }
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

    private func addHabit(_ draft: HabitDraft) {
        let existing = (try? modelContext.fetch(FetchDescriptor<Habit>())) ?? []
        let nextOrder = (existing.map { $0.sortOrder }.max() ?? -1) + 1
        let habit = Habit(
            name: draft.name,
            iconName: draft.iconName,
            colorName: draft.colorName,
            sortOrder: nextOrder
        )
        modelContext.insert(habit)
        try? modelContext.save()
    }

    private func update(_ habit: Habit, with draft: HabitDraft) {
        habit.name = draft.name
        habit.iconName = draft.iconName
        habit.colorName = draft.colorName
        try? modelContext.save()
    }

    /// Clears every reference to the habit first, then deletes it one run-loop later,
    /// so views that are still animating out never read a deleted model.
    private func delete(_ habit: Habit) {
        editingHabit = nil
        if selection == habit {
            selection = nil
        }
        DispatchQueue.main.async {
            modelContext.delete(habit)
            try? modelContext.save()
        }
    }
}
