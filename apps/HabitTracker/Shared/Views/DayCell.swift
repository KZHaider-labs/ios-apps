import SwiftUI

/// One day in the completion grid.
struct DayCell: View {
    let dayNumber: Int
    let isDone: Bool
    let isToday: Bool
    let isFuture: Bool
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            // Formatted so each region gets its own digits (e.g. Arabic-Indic numerals).
            Text(dayNumber, format: .number)
                .font(.callout)
                .monospacedDigit()
                .fontWeight(weight)
                .foregroundStyle(foreground)
                .frame(maxWidth: .infinity)
                .frame(height: 40)
                .background {
                    Circle().fill(fill)
                }
                .overlay {
                    if isToday {
                        Circle()
                            .strokeBorder(isDone ? Color.white : color, lineWidth: 2)
                            .padding(isDone ? 4 : 0)
                    }
                }
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(isFuture)
        .accessibilityValue(isDone ? Text("Done") : Text("Not done"))
        .accessibilityHidden(isFuture)
    }

    private var weight: Font.Weight {
        if isToday { return Font.Weight.bold }
        return isDone ? Font.Weight.semibold : Font.Weight.regular
    }

    private var fill: AnyShapeStyle {
        if isFuture { return AnyShapeStyle(Color.clear) }
        if isDone { return AnyShapeStyle(color) }
        return AnyShapeStyle(HierarchicalShapeStyle.quaternary)
    }

    private var foreground: AnyShapeStyle {
        if isFuture { return AnyShapeStyle(HierarchicalShapeStyle.tertiary) }
        if isDone { return AnyShapeStyle(Color.white) }
        return AnyShapeStyle(HierarchicalShapeStyle.primary)
    }
}
