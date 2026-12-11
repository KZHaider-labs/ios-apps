import SwiftUI

struct HabitRowView: View {
    let habit: Habit
    let today: Date

    @ScaledMetric(relativeTo: .body) private var tileSize: CGFloat = 36

    var body: some View {
        HStack(spacing: 12) {
            HStack(spacing: 12) {
                HabitIconTile(symbol: habit.symbol, color: habit.tint, size: tileSize)
                VStack(alignment: .leading, spacing: 2) {
                    Text(habit.name)
                        .font(.body)
                    StreakLabel(streak: habit.currentStreak(today: today))
                }
            }
            .accessibilityElement(children: .combine)

            Spacer(minLength: 8)

            CheckButton(habit: habit, today: today)
        }
        .padding(.vertical, 4)
    }
}
