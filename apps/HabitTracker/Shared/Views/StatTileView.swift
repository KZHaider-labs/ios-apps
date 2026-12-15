import SwiftUI

/// One big number with a caption, used for current streak, best streak and total.
struct StatTileView: View {
    let value: Int
    let title: LocalizedStringKey
    var showsFlame = false

    var body: some View {
        VStack(spacing: 4) {
            HStack(spacing: 4) {
                if showsFlame && value > 0 {
                    Image(systemName: "flame.fill")
                        .foregroundStyle(.orange)
                        .font(.title3)
                }
                Text(value, format: .number)
                    .font(.title.bold())
                    .monospacedDigit()
                    .contentTransition(.numericText())
            }
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
    }
}
