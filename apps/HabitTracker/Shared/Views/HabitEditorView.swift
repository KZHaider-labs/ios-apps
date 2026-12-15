import SwiftUI

/// Add or edit a habit. Works on its own copies of the values, so Cancel discards changes
/// and the sheet never reads a deleted model.
struct HabitEditorView: View {
    let isEditing: Bool
    let onSave: (HabitDraft) -> Void
    let onDelete: (() -> Void)?

    @Environment(\.dismiss) private var dismiss

    @State private var name: String
    @State private var iconName: String
    @State private var colorName: String
    @State private var isConfirmingDelete = false
    @FocusState private var isNameFocused: Bool

    init(habit: Habit?, onSave: @escaping (HabitDraft) -> Void, onDelete: (() -> Void)?) {
        self.isEditing = habit != nil
        self.onSave = onSave
        self.onDelete = onDelete
        _name = State(initialValue: habit?.name ?? "")
        _iconName = State(initialValue: habit?.symbol ?? HabitIcons.defaultSymbol)
        _colorName = State(initialValue: habit?.colorName ?? HabitColor.blue.rawValue)
    }

    private var trimmedName: String {
        name.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var saveTitle: LocalizedStringKey {
        isEditing ? "Save" : "Add"
    }

    private var color: Color {
        (HabitColor(rawValue: colorName) ?? .blue).color
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    HStack(spacing: 12) {
                        HabitIconTile(symbol: iconName, color: color, size: 36)
                        TextField("Name", text: $name)
                            .focused($isNameFocused)
                            .onSubmit(save)
                    }
                }

                Section("Icon") {
                    IconPickerView(selection: $iconName, color: color)
                }

                Section("Color") {
                    ColorPaletteView(selection: $colorName)
                }

                if onDelete != nil {
                    Section {
                        Button("Delete Habit", role: .destructive) {
                            isConfirmingDelete = true
                        }
                    }
                }
            }
            .formStyle(.grouped)
            .navigationTitle(isEditing ? Text("Edit Habit") : Text("New Habit"))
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
                Button("Delete Habit", role: .destructive) {
                    onDelete?()
                }
                Button("Cancel", role: .cancel) {}
            } message: {
                Text("This also deletes its history. This can't be undone.")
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
        .frame(minWidth: 420, idealWidth: 440, minHeight: 480)
        #endif
    }

    private func save() {
        guard !trimmedName.isEmpty else { return }
        onSave(HabitDraft(name: trimmedName, iconName: iconName, colorName: colorName))
        dismiss()
    }
}
