import SwiftUI

@main
struct RoadRuptureApp: App {

    @State private var showOnboarding = true

    var body: some Scene {
        WindowGroup {
            if showOnboarding {
                AnimatedSplashView {
                    showOnboarding = false
                }
            } else {
                MapScreen()
            }
        }
    }
}
