import SwiftUI

/// One charge date with an optional note ("In 3 days", "First charge after trial") and the amount.
struct ChargeRow: View {
    let date: Date
    let note: String?
    let amount: String

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            VStack(alignment: .leading, spacing: 2) {
                Text(date, format: .dateTime.day().month(.abbreviated).year())
                if let note {
                    Text(verbatim: note)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            Spacer(minLength: 8)
            Text(verbatim: amount)
                .monospacedDigit()
                .foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
    }
}
