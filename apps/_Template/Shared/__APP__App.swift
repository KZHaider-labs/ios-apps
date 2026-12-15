import SwiftUI
import SwiftData

@main
struct __APP__App: App {
    var body: some Scene {
        WindowGroup {
            RootView()
        }
        .modelContainer(for: Item.self)
        #if os(macOS)
        .defaultSize(width: 900, height: 600)
        #endif
    }
}
