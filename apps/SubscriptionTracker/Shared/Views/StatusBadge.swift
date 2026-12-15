import SwiftUI

/// Small capsule: "Free Trial" or "Cancelled".
struct StatusBadge: View {
    let isTrial: Bool

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: isTrial ? "gift.fill" : "xmark.circle.fill")
                .foregroundStyle(isTrial ? Color.purple : Color.gray)
                .accessibilityHidden(true)
            isTrial ? Text("Free Trial") : Text("Cancelled")
        }
        .font(.caption.weight(.semibold))
        .padding(.horizontal, 10)
        .padding(.vertical, 4)
        .background(Capsule().fill((isTrial ? Color.purple : Color.gray).opacity(0.15)))
    }
}
