import SwiftUI

struct SubscriptionDetailView: View {
    let item: SubscriptionItem
    let today: Date
    let onEdit: () -> Void
    let onSetCancelled: (Bool) -> Void

    private let calendar = Calendar.current

    var body: some View {
        let plan = item.plan
        let next = ChargeSchedule.nextCharge(onOrAfter: today, plan: plan, calendar: calendar)
        let paidCount = ChargeSchedule.chargeCount(before: today, plan: plan, calendar: calendar)
        let upcoming = ChargeSchedule.upcomingCharges(onOrAfter: today, limit: 3, plan: plan, calendar: calendar)
        let previous = ChargeSchedule.previousCharges(before: today, limit: 3, plan: plan, calendar: calendar)
        let monthly = CostMath.monthlyEquivalent(price: item.price, cycle: item.cycle)

        Form {
            Section {
                hero(next: next, monthly: monthly)
            }

            Section {
                AmountRow(title: "Price", value: SubscriptionText.priceWithCycle(price: item.formattedPrice, cycle: item.cycle))
                AmountRow(title: "Per month", value: Money.format(monthly, code: item.currencyCode))
                AmountRow(title: "Per year", value: Money.format(
                    CostMath.yearlyEquivalent(price: item.price, cycle: item.cycle),
                    code: item.currencyCode
                ))
                AmountRow(title: "Paid so far", value: Money.format(item.price * Decimal(paidCount), code: item.currencyCode))
            } header: {
                Text("Cost")
            } footer: {
                Text("\(paidCount) charges so far") + Text(verbatim: "\n") + Text("Estimated from the first payment date.")
            }

            if !upcoming.isEmpty {
                Section("Next Charges") {
                    ForEach(upcoming, id: \.index) { charge in
                        ChargeRow(date: charge.date, note: note(for: charge), amount: item.formattedPrice)
                    }
                }
            }

            Section("Recent Charges") {
                if previous.isEmpty {
                    Text("No charges yet")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(previous, id: \.self) { date in
                        ChargeRow(date: date, note: nil, amount: item.formattedPrice)
                    }
                }
            }

            Section {
                Button(cancelTitle) {
                    onSetCancelled(!item.isCancelled)
                }
            }
        }
        .formStyle(.grouped)
        .navigationTitle(item.name)
        #if os(iOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
        #if os(macOS)
        .frame(maxWidth: 560)
        .frame(maxWidth: .infinity)
        #endif
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(action: onEdit) {
                    Label("Edit", systemImage: "pencil")
                }
            }
        }
    }

    private var cancelTitle: LocalizedStringKey {
        item.isCancelled ? "Resume Subscription" : "Mark as Cancelled"
    }

    private func hero(next: Charge?, monthly: Decimal) -> some View {
        VStack(spacing: 8) {
            SubscriptionIconTile(symbol: item.symbol, color: item.isCancelled ? .gray : item.tint, size: 64)
            Text(item.name)
                .font(.title3.weight(.semibold))
                .multilineTextAlignment(.center)

            if item.isCancelled {
                StatusBadge(isTrial: false)
                Text("No more charges")
                    .font(.title2.bold())
                Text("Saving \(Money.format(monthly, code: item.currencyCode)) a month")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            } else if let next {
                if next.isTrialEnd {
                    StatusBadge(isTrial: true)
                }
                Text(verbatim: SubscriptionText.renewalLong(
                    days: DayKey.days(from: today, to: next.date, calendar: calendar),
                    date: next.date,
                    isTrialEnd: next.isTrialEnd,
                    today: today
                ))
                .font(.title2.bold())
                .multilineTextAlignment(.center)
                Text(next.date, format: .dateTime.weekday(.wide).day().month(.wide).year())
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .accessibilityElement(children: .combine)
    }

    private func note(for charge: Charge) -> String? {
        if charge.isTrialEnd {
            return String(localized: "First charge after trial")
        }
        let days = DayKey.days(from: today, to: charge.date, calendar: calendar)
        return days <= 7 ? SubscriptionText.renewalShort(days: days, date: charge.date, isTrialEnd: false, today: today) : nil
    }
}
