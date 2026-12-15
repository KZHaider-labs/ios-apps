import SwiftUI
import SwiftData

/// The big tick button that marks a habit done (or undone) for one day.
struct CheckButton: View {
    let habit: Habit
    let today: Date

    @Environment(\.modelContext) private var modelContext
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        let isDone = habit.isDone(on: today)

        Button {
            if reduceMotion {
                habit.toggle(on: today)
            } else {
                withAnimation(.snappy) {
                    habit.toggle(on: today)
                }
            }
            try? modelContext.save()
        } label: {
            Image(systemName: isDone ? "checkmark.circle.fill" : "circle")
                .font(.title)
                // Palette: first style = the tick, second = the circle. A solid white tick
                // stays crisp on every habit color in light and dark mode (the default
                // tick is see-through and turns black on dark backgrounds).
                // The empty "circle" symbol has one layer, so it takes the first style.
                .symbolRenderingMode(.palette)
                .foregroundStyle(isDone ? Color.white : habit.tint, habit.tint)
                .contentTransition(.symbolEffect(.replace))
                .frame(minWidth: 44, minHeight: 44)
                .contentShape(Rectangle())
        }
        .buttonStyle(.borderless)
        .checkHaptic(isDone)
        .accessibilityLabel("Mark \(habit.name) done")
        .accessibilityValue(isDone ? Text("Done today") : Text("Not done today"))
        .accessibilityAddTraits(isDone ? .isSelected : [])
    }
}

extension View {
    /// Success haptic when ticking off, a light tap when undoing. iPhone only.
    @ViewBuilder
    func checkHaptic(_ isDone: Bool) -> some View {
        #if os(iOS)
        self.sensoryFeedback(trigger: isDone) { _, newValue in
            newValue ? SensoryFeedback.success : SensoryFeedback.selection
        }
        #else
        self
        #endif
    }
}
