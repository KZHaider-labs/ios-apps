import SwiftUI

/// "Today" / "Tomorrow" / "In 5 days" / a date. Urgency is shown by words, a symbol and weight,
/// never by color alone; only the symbol is colored, so the text keeps full contrast.
struct RenewalLabel: View {
    let charge: Charge?
    let today: Date

    var body: some View {
        if let charge {
            let days = DayKey.days(from: today, to: charge.date, calendar: .current)
            HStack(spacing: 4) {
                if let symbol = urgencySymbol(days) {
                    Image(systemName: symbol)
                        .foregroundStyle(days <= 0 ? Color.red : Color.orange)
                        .accessibilityHidden(true)
                }
                Text(verbatim: SubscriptionText.renewalShort(
                    days: days,
                    date: charge.date,
                    isTrialEnd: charge.isTrialEnd,
                    today: today
                ))
                .fontWeight(days <= 1 ? Font.Weight.semibold : Font.Weight.regular)
            }
            .font(.subheadline)
            .foregroundStyle(days > 7 ? Color.secondary : Color.primary)
        }
    }

    private func urgencySymbol(_ days: Int) -> String? {
        switch days {
        case ...0: return "exclamationmark.circle.fill"
        case 1: return "clock.fill"
        case 2...7: return "clock"
        default: return nil
        }
    }
}
