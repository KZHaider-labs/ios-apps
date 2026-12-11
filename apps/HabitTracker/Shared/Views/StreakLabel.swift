import SwiftUI

/// "🔥 12 days" under a habit's name, or "Start today" when there's no streak.
struct StreakLabel: View {
    let streak: Int

    var body: some View {
        if streak > 0 {
            HStack(spacing: 4) {
                Image(systemName: "flame.fill")
                    .foregroundStyle(.orange)
                Text(streak == 1 ? "1 day" : "\(streak) days")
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
