import SwiftUI
import SwiftData

@main
struct HabitTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(for: Habit.self)
        #if os(macOS)
        .defaultSize(width: 900, height: 600)
        #endif
    }
}
