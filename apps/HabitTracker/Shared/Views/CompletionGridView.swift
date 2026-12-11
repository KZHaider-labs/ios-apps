import SwiftUI
import SwiftData

/// Calendar of the last few weeks. Done days are filled; past days can be tapped to fix them.
struct CompletionGridView: View {
    let habit: Habit
    let today: Date
    let days: [Date]

    @Environment(\.modelContext) private var modelContext

    private let calendar = Calendar.current
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 6), count: 7)

    var body: some View {
        let done = habit.completedSet
        let todayKey = DayKey.key(for: today, calendar: calendar)
        let symbols = CalendarGrid.weekdaySymbols(calendar: calendar)

        LazyVGrid(columns: columns, spacing: 6) {
            ForEach(Array(symbols.enumerated()), id: \.offset) { item in
                Text(item.element)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .frame(maxWidth: .infinity)
                    .accessibilityHidden(true)
            }

            ForEach(days, id: \.self) { day in
                let key = DayKey.key(for: day, calendar: calendar)
                DayCell(
                    dayNumber: calendar.component(.day, from: day),
                    isDone: done.contains(key),
                    isToday: key == todayKey,
                    isFuture: key > todayKey,
                    color: habit.tint
                ) {
                    withAnimation(.snappy) {
                        habit.toggle(on: day, calendar: calendar)
                    }
                    try? modelContext.save()
                }
                .accessibilityLabel(Text(day, format: .dateTime.weekday(.wide).month(.wide).day()))
            }
        }
        .dynamicTypeSize(...DynamicTypeSize.xxxLarge)
    }
}
