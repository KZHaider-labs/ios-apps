import SwiftUI

/// Add or edit a subscription. Works on its own copies of the values, so Cancel discards changes
/// and the sheet never reads a deleted model.
struct SubscriptionEditorView: View {
    let isEditing: Bool
    let today: Date
    let onSave: (SubscriptionDraft) -> Void
    let onDelete: (() -> Void)?

    @Environment(\.dismiss) private var dismiss

    @State private var name: String
    @State private var priceText: String
    @State private var currencyCode: String
    @State private var cycleUnit: CycleUnit
    @State private var cycleCount: Int
    @State private var firstChargeDate: Date
    @State private var hasFreeTrial: Bool
    @State private var isActive: Bool
    @State private var iconName: String
    @State private var colorName: String
    @State private var isConfirmingDelete = false
    @State private var isPickingStyle = false
    @FocusState private var isNameFocused: Bool

    init(
        item: SubscriptionItem?,
        today: Date,
        defaultCurrency: String,
        defaultColor: String,
        onSave: @escaping (SubscriptionDraft) -> Void,
        onDelete: (() -> Void)?
    ) {
        self.isEditing = item != nil
        self.today = today
        self.onSave = onSave
        self.onDelete = onDelete
        _name = State(initialValue: item?.name ?? "")
        _currencyCode = State(initialValue: item?.currencyCode ?? defaultCurrency)
        if let item {
            _priceText = State(initialValue: PriceParser.editingText(
                minorUnits: item.priceMinorUnits,
                fractionDigits: item.priceFractionDigits,
                locale: .current
            ))
        } else {
            _priceText = State(initialValue: "")
        }
        _cycleUnit = State(initialValue: item?.cycleUnit ?? .month)
        _cycleCount = State(initialValue: item?.cycleCount ?? 1)
        let storedDate = item.flatMap { DayKey.date(from: $0.firstChargeDayKey, calendar: .current) }
        _firstChargeDate = State(initialValue: storedDate ?? today)
        _hasFreeTrial = State(initialValue: item?.hasFreeTrial ?? false)
        _isActive = State(initialValue: !(item?.isCancelled ?? false))
        _iconName = State(initialValue: item?.symbol ?? SubIcons.defaultSymbol)
        _colorName = State(initialValue: item?.colorName ?? defaultColor)
    }

    private var trimmedName: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var fractionDigits: Int {
        Money.fractionDigits(forCurrency: currencyCode)
    }

    private var minorUnits: Int? {
        PriceParser.minorUnits(
            from: priceText,
            fractionDigits: fractionDigits,
            decimalSeparator: Locale.current.decimalSeparator ?? "."
        )
    }

    private var canSave: Bool {
        !trimmedName.isEmpty && (minorUnits ?? 0) > 0
    }

    private var color: Color {
        (SubColor(rawValue: colorName) ?? .blue).color
    }

    private var saveTitle: LocalizedStringKey {
        isEditing ? "Save" : "Add"
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack(spacing: 12) {
                        StyleTileButton(symbol: iconName, color: color) { isPickingStyle = true }
                        TextField("Name", text: $name)
                            .focused($isNameFocused)
                            #if os(iOS)
                            .textInputAutocapitalization(.words)
                            #endif
                    }
                }

                EditorPriceSection(priceText: $priceText, currencyCode: $currencyCode, minorUnits: minorUnits)

                EditorBillingSection(
                    cycleUnit: $cycleUnit,
                    cycleCount: $cycleCount,
                    firstChargeDate: $firstChargeDate,
                    hasFreeTrial: $hasFreeTrial,
                    priceText: minorUnits.map {
                        Money.format(Money.amount(minorUnits: $0, fractionDigits: fractionDigits), code: currencyCode)
                    },
                    today: today
                )

                Section {
                    StyleRow(symbol: iconName, color: color) { isPickingStyle = true }
                }

                if onDelete != nil {
                    Section {
                        Toggle("Active", isOn: $isActive)
                    } footer: {
                        Text("Turn this off after you cancel with the provider. It moves to Cancelled and leaves the totals.")
                    }
                    Section {
                        Button("Delete Subscription", role: .destructive) {
                            isConfirmingDelete = true
                        }
                    }
                }
            }
            .formStyle(.grouped)
            .scrollDismissesKeyboard(.interactively)
            .sheet(isPresented: $isPickingStyle) {
                StylePickerSheet(iconName: $iconName, colorName: $colorName)
            }
            .navigationTitle(isEditing ? Text("Edit Subscription") : Text("New Subscription"))
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(saveTitle, action: save)
                        .disabled(!canSave)
                }
            }
            .confirmationDialog(
                "Delete “\(trimmedName)”?",
                isPresented: $isConfirmingDelete,
                titleVisibility: .visible
            ) {
                Button("Delete Subscription", role: .destructive) {
                    onDelete?()
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("Its charge history is deleted too. This can't be undone.")
            }
            .onAppear {
                if !isEditing {
                    DispatchQueue.main.async {
                        isNameFocused = true
                    }
                }
            }
        }
        #if os(macOS)
        .frame(minWidth: 460, idealWidth: 500, minHeight: 520)
        #endif
    }

    private func save() {
        guard canSave, let minor = minorUnits else { return }
        onSave(SubscriptionDraft(
            name: trimmedName,
            priceMinorUnits: minor,
            priceFractionDigits: fractionDigits,
            currencyCode: currencyCode,
            cycleUnit: cycleUnit,
            cycleCount: cycleCount,
            firstChargeDate: firstChargeDate,
            hasFreeTrial: hasFreeTrial,
            isActive: isActive,
            iconName: iconName,
            colorName: colorName
        ))
        dismiss()
    }
}
