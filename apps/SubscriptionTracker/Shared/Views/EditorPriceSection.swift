import SwiftUI

/// Price text field (typed in the user's own format) and the currency row that opens the picker.
struct EditorPriceSection: View {
    @Binding var priceText: String
    @Binding var currencyCode: String
    let minorUnits: Int?

    @AppStorage("lastCurrencyCode") private var lastCurrencyCode = ""
    @State private var isPickingCurrency = false

    private var placeholder: String {
        let digits = Money.fractionDigits(forCurrency: currencyCode)
        return Decimal(0).formatted(.number.precision(.fractionLength(digits)))
    }

    private var currencyName: String {
        let locale = Locale(identifier: Bundle.main.preferredLocalizations.first ?? "en")
        return CurrencyCatalog.name(for: currencyCode, locale: locale)
    }

    var body: some View {
        Section {
            HStack(spacing: 8) {
                Text("Price")
                Spacer(minLength: 8)
                TextField("Price", text: $priceText, prompt: Text(verbatim: placeholder))
                    .labelsHidden()
                    .multilineTextAlignment(.trailing)
                    .monospacedDigit()
                    #if os(iOS)
                    .keyboardType(.decimalPad)
                    #endif
                Text(verbatim: currencyCode)
                    .foregroundStyle(.secondary)
                    .monospaced()
            }

            Button {
                isPickingCurrency = true
            } label: {
                HStack(spacing: 8) {
                    Text("Currency")
                        .foregroundStyle(Color.primary)
                    Spacer(minLength: 8)
                    Text(verbatim: currencyName)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.trailing)
                    Image(systemName: "chevron.forward")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.tertiary)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .sheet(isPresented: $isPickingCurrency) {
                CurrencyPickerView(
                    selection: $currencyCode,
                    suggestedCodes: [currencyCode, lastCurrencyCode, CurrencyCatalog.deviceCurrencyCode(.current)]
                )
            }
        } header: {
            Text("Price")
        } footer: {
            if !priceText.isEmpty && (minorUnits ?? 0) <= 0 {
                Text("Enter a valid price above zero.")
            }
        }
    }
}
