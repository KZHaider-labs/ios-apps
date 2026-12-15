import SwiftUI

/// "Label ........ value". Stacks vertically at accessibility text sizes so amounts never truncate.
struct AmountRow: View {
    let title: LocalizedStringKey
    let value: String

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        let stacked = dynamicTypeSize.isAccessibilitySize
        let layout = stacked
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 4))
            : AnyLayout(HStackLayout(spacing: 8))

        layout {
            Text(title)
            if !stacked {
                Spacer(minLength: 8)
            }
            Text(verbatim: value)
                .monospacedDigit()
                .foregroundStyle(.secondary)
                .multilineTextAlignment(stacked ? .leading : .trailing)
        }
        .accessibilityElement(children: .combine)
    }
}
