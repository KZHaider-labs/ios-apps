import SwiftUI

struct ContentView: View {
    @AppStorage("tapCount") private var tapCount = 0

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: "hammer.fill")
                .font(.system(size: 56))
                .foregroundStyle(.tint)
                .accessibilityHidden(true)

            Text("Pipeline works!")
                .font(.title.bold())

            Text("Written on Windows, built on a cloud Mac.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)

            Button("Tapped \(tapCount) times") {
                tapCount += 1
            }
            .buttonStyle(.borderedProminent)

            Text(platformName)
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding(32)
        .frame(minWidth: 320, minHeight: 360)
    }

    private var platformName: String {
        #if os(macOS)
        return "Running on Mac"
        #else
        return "Running on iPhone"
        #endif
    }
}

#Preview {
    ContentView()
}
