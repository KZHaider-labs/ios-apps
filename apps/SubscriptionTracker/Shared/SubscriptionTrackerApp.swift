import SwiftUI
import SwiftData

@main
struct SubscriptionTrackerApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(for: SubscriptionItem.self)
        #if os(macOS)
        .defaultSize(width: 960, height: 640)
        #endif
    }
}
