import SwiftUI

struct AnimatedSplashView: View {

    let goToMap: () -> Void
    @State private var showOnboarding = false

    var body: some View {
        ZStack {
            Color.blue.ignoresSafeArea()

            Text("RoadRupture")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.white)
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.8) {
                showOnboarding = true
            }
        }
        .fullScreenCover(isPresented: $showOnboarding) {
            OnboardingView(goToMap: goToMap)
        }
    }
}
