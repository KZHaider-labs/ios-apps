import SwiftUI

/// Add or edit an item. Works on its own copies of the values, so Cancel discards changes
/// and the sheet never reads a deleted model.
struct ItemEditorView: View {
    let isEditing: Bool
    let onSave: (ItemDraft) -> Void
    let onDelete: (() -> Void)?

    @Environment(\.dismiss) private var dismiss

    @State private var name: String
    @State private var iconName: String
    @State private var colorName: String
    @State private var isPickingStyle = false
    @State private var isConfirmingDelete = false
    @FocusState private var isNameFocused: Bool

    init(item: Item?, defaultColor: String, onSave: @escaping (ItemDraft) -> Void, onDelete: (() -> Void)?) {
        self.isEditing = item != nil
        self.onSave = onSave
        self.onDelete = onDelete
        _name = State(initialValue: item?.name ?? "")
        _iconName = State(initialValue: item?.symbol ?? AppIcons.defaultSymbol)
        _colorName = State(initialValue: item?.colorName ?? defaultColor)
    }

    private var trimmedName: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var color: Color {
        (AppColor(rawValue: colorName) ?? .blue).color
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
                            .onSubmit(save)
                    }
                }

                Section {
                    StyleRow(symbol: iconName, color: color) { isPickingStyle = true }
                }

                if onDelete != nil {
                    Section {
                        Button("Delete", role: .destructive) {
                            isConfirmingDelete = true
                        }
                    }
                }
            }
            .formStyle(.grouped)
            .scrollDismissesKeyboard(.interactively)
            // Presented from the Form, not from inside a row: iOS handles that reliably.
            .sheet(isPresented: $isPickingStyle) {
                StylePickerSheet(iconName: $iconName, colorName: $colorName)
            }
            .navigationTitle(isEditing ? Text("Edit Item") : Text("New Item"))
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(saveTitle, action: save)
                        .disabled(trimmedName.isEmpty)
                }
            }
            .confirmationDialog(
                "Delete “\(trimmedName)”?",
                isPresented: $isConfirmingDelete,
                titleVisibility: .visible
            ) {
                Button("Delete", role: .destructive) {
                    onDelete?()
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("This can't be undone.")
            }
            .onAppear {
                // Focusing inside a sheet only sticks after the sheet is on screen.
                if !isEditing {
                    DispatchQueue.main.async {
                        isNameFocused = true
                    }
                }
            }
        }
        #if os(macOS)
        .frame(minWidth: 420, idealWidth: 460, minHeight: 360)
        #endif
    }

    private func save() {
        guard !trimmedName.isEmpty else { return }
        onSave(ItemDraft(name: trimmedName, iconName: iconName, colorName: colorName))
        dismiss()
    }
}
