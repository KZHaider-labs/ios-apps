import SwiftUI
import SwiftData

struct HabitListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: [SortDescriptor(\Habit.sortOrder), SortDescriptor(\Habit.createdAt)])
    private var habits: [Habit]

    @Binding var selection: Habit?
    let today: Date
    let onAdd: () -> Void
    let onEdit: (Habit) -> Void
    let onDelete: (Habit) -> Void

    @State private var habitPendingDelete: Habit?
    @State private var pendingDeleteName = ""

    var body: some View {
        Group {
            if habits.isEmpty {
                EmptyStateView(onAdd: onAdd)
            } else {
                List(selection: $selection) {
                    Section {
                        ForEach(habits) { habit in
                            NavigationLink(value: habit) {
                                HabitRowView(habit: habit, today: today)
                            }
                            .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                                Button {
                                    requestDelete(habit)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                                .tint(.red)

                                Button {
                                    onEdit(habit)
                                } label: {
                                    Label("Edit", systemImage: "pencil")
                                }
                                .tint(.gray)
                            }
                            .contextMenu {
                                Button {
                                    toggleToday(habit)
                                } label: {
                                    Label(
                                        habit.isDone(on: today)
                                            ? LocalizedStringKey("Undo Today")
                                            : LocalizedStringKey("Mark Done"),
                                        systemImage: "checkmark.circle"
                                    )
                                }
                                Button {
                                    onEdit(habit)
                                } label: {
                                    Label("Edit", systemImage: "pencil")
                                }
                                Divider()
                                Button(role: .destructive) {
                                    requestDelete(habit)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                        }
                        .onMove(perform: move)
                    } header: {
                        Text(headerText)
                    }
                }
            }
        }
        .navigationTitle("Today")
        .navigationSplitViewColumnWidth(min: 240, ideal: 280)
        .toolbar {
            #if os(iOS)
            ToolbarItem(placement: .topBarLeading) {
                EditButton()
            }
            #endif
            ToolbarItem(placement: .primaryAction) {
                Button(action: onAdd) {
                    Label("Add Habit", systemImage: "plus")
                }
            }
        }
        .confirmationDialog(
            "Delete “\(pendingDeleteName)”?",
            isPresented: isConfirmingDelete,
            titleVisibility: .visible
        ) {
            Button("Delete Habit", role: .destructive) {
                if let habit = habitPendingDelete {
                    habitPendingDelete = nil
                    onDelete(habit)
                }
            }
            Button("Cancel", role: .cancel) {
                habitPendingDelete = nil
            }
        } message: {
            Text("This also deletes its history. This can't be undone.")
        }
    }

    private var headerText: String {
        let date = today.formatted(.dateTime.weekday(.wide).month(.abbreviated).day())
        let done = habits.filter { $0.isDone(on: today) }.count
        let total = habits.count
        if done == total {
            return String(localized: "\(date) · All done today")
        }
        return String(localized: "\(date) · \(done) of \(total) done")
    }

    private var isConfirmingDelete: Binding<Bool> {
        Binding(
            get: { habitPendingDelete != nil },
            set: { isPresented in
                if !isPresented {
                    habitPendingDelete = nil
                }
            }
        )
    }

    private func requestDelete(_ habit: Habit) {
        pendingDeleteName = habit.name
        habitPendingDelete = habit
    }

    private func toggleToday(_ habit: Habit) {
        withAnimation(.snappy) {
            habit.toggle(on: today)
        }
        try? modelContext.save()
    }

    /// Reorders a copy of the query results and rewrites sortOrder; never mutates @Query directly.
    private func move(from source: IndexSet, to destination: Int) {
        var items = habits
        items.move(fromOffsets: source, toOffset: destination)
        for (index, habit) in items.enumerated() where habit.sortOrder != index {
            habit.sortOrder = index
        }
        try? modelContext.save()
    }
}
