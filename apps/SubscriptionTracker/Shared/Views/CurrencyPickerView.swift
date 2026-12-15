import SwiftUI

/// Searchable list of world currencies with names in the app's language. Shown as its own sheet.
struct CurrencyPickerView: View {
    @Binding var selection: String
    let suggestedCodes: [String]

    @Environment(\.dismiss) private var dismiss
    @State private var query = ""
    @State private var all: [CurrencyInfo]

    init(selection: Binding<String>, suggestedCodes: [String]) {
        _selection = selection
        self.suggestedCodes = suggestedCodes
        let locale = Locale(identifier: Bundle.main.preferredLocalizations.first ?? "en")
        var list = CurrencyCatalog.all(nameLocale: locale)
        let current = selection.wrappedValue
        if !current.isEmpty && !list.contains(where: { $0.code == current }) {
            list.append(CurrencyInfo(code: current, name: CurrencyCatalog.name(for: current, locale: locale)))
        }
        _all = State(initialValue: list)
    }

    private var suggested: [CurrencyInfo] {
        var seen = Set<String>()
        return suggestedCodes.compactMap { code in
            guard !code.isEmpty, seen.insert(code).inserted else { return nil }
            return all.first { $0.code == code }
        }
    }

    private var filtered: [CurrencyInfo] {
        CurrencyCatalog.filter(all, query: query)
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    TextField("Search", text: $query)
                        .autocorrectionDisabled()
                }

                if query.isEmpty && !suggested.isEmpty {
                    Section("Suggested") {
                        ForEach(suggested) { info in row(info) }
                    }
                }

                Section {
                    if filtered.isEmpty {
                        Text("No currencies found")
                            .foregroundStyle(.secondary)
                    } else {
                        ForEach(filtered) { info in row(info) }
                    }
                } header: {
                    query.isEmpty ? Text("All Currencies") : Text("Results")
                }
            }
            .navigationTitle("Currency")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
        #if os(macOS)
        .frame(minWidth: 420, minHeight: 520)
        #endif
    }

    private func row(_ info: CurrencyInfo) -> some View {
        let isSelected = info.code == selection
        return Button {
            selection = info.code
            dismiss()
        } label: {
            HStack(spacing: 8) {
                Text(verbatim: info.name)
                    .foregroundStyle(Color.primary)
                Spacer(minLength: 8)
                Text(verbatim: info.code)
                    .monospaced()
                    .foregroundStyle(.secondary)
                Image(systemName: "checkmark")
                    .foregroundStyle(.tint)
                    .opacity(isSelected ? 1 : 0)
                    .accessibilityHidden(true)
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}
