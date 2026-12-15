import SwiftUI

/// "Week | Month | Year", "Every N …", free trial and the first payment (or trial end) date,
/// with a live preview of the next charge.
struct EditorBillingSection: View {
    @Binding var cycleUnit: CycleUnit
    @Binding var cycleCount: Int
    @Binding var firstChargeDate: Date
    @Binding var hasFreeTrial: Bool
    /// Formatted price, or nil while the price field isn't valid yet.
    let priceText: String?
    let today: Date

    private var cycle: BillingCycle {
        BillingCycle(unit: cycleUnit, count: cycleCount)
    }

    var body: some View {
        Section {
            Picker("Repeats", selection: $cycleUnit) {
                Text("Week").tag(CycleUnit.week)
                Text("Month").tag(CycleUnit.month)
                Text("Year").tag(CycleUnit.year)
            }
            .pickerStyle(.segmented)
            .labelsHidden()

            Stepper(value: $cycleCount, in: 1...12) {
                Text(verbatim: SubscriptionText.every(cycle))
            }

            Toggle("Free trial", isOn: $hasFreeTrial)

            DatePicker(selection: $firstChargeDate, displayedComponents: .date) {
                hasFreeTrial ? Text("Trial ends") : Text("First payment")
            }
        } header: {
            Text("Billing")
        } footer: {
            VStack(alignment: .leading, spacing: 2) {
                if let priceText {
                    Text(verbatim: SubscriptionText.priceWithCycle(price: priceText, cycle: cycle))
                }
                Text(verbatim: previewText)
            }
        }
    }

    private var previewText: String {
        let calendar = Calendar.current
        let plan = BillingPlan(
            firstChargeDayKey: DayKey.key(for: firstChargeDate, calendar: calendar),
            cycle: cycle,
            hasFreeTrial: hasFreeTrial
        )
        guard let next = ChargeSchedule.nextCharge(onOrAfter: today, plan: plan, calendar: calendar) else { return "" }
        let date = next.date.formatted(date: .long, time: .omitted)
        if next.isTrialEnd {
            return String(localized: "First charge on \(date). Cancel before then to pay nothing.")
        }
        return String(localized: "Next charge: \(date)")
    }
}
