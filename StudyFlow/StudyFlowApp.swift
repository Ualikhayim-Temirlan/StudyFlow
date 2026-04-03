import SwiftUI

@main
struct StudyFlowApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(nil) // Follows system light/dark mode.
        }
    }
}
