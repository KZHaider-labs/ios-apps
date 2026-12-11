import SwiftUI

struct HabitDetailView: View {
    let habit: Habit
    let today: Date
    let onEdit: () -> Void

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    private let weeks = 5

    var body: some View {
        let days = CalendarGrid.days(endingWeekOf: today, weeks: weeks, calendar: .current)

        Form {
            Section {
                statsRow
                    .padding(.vertical, 8)
            }

            Section {
                CompletionGridView(habit: habit, today: today, days: days)
                    .padding(.vertical, 4)
            } header: {
                HStack {
                    Text("Last \(weeks) Weeks")
                    Spacer()
                    Text(rangeText(days))
                }
            } footer: {
                Text("Tap a past day to fix a missed check-off.")
            }
        }
        .formStyle(.grouped)
        .navigationTitle(habit.name)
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

    private var statsRow: some View {
        let layout = dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(spacing: 16))
            : AnyLayout(HStackLayout(spacing: 8))

        return layout {
            StatTileView(value: habit.currentStreak(today: today), title: "Current streak", showsFlame: true)
            StatTileView(value: habit.bestStreak(), title: "Best streak")
            StatTileView(value: habit.totalCompletions, title: "Total days")
        }
    }

    private func rangeText(_ days: [Date]) -> String {
        guard let first = days.first, let last = days.last else { return "" }
        let style = Date.FormatStyle.dateTime.month(.abbreviated).day()
        return "\(first.formatted(style)) – \(last.formatted(style))"
    }
}
