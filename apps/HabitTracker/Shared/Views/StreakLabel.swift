import SwiftUI

/// "🔥 12 days" under a habit's name, or "Start today" when there's no streak.
struct StreakLabel: View {
    let streak: Int

    var body: some View {
        if streak > 0 {
            HStack(spacing: 4) {
                Image(systemName: "flame.fill")
                    .foregroundStyle(.orange)
                // Plural forms per language live in Localizable.stringsdict ("%lld days").
                Text("\(streak) days")
                    .contentTransition(.numericText())
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)
        } else {
            Text("Start today")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}
