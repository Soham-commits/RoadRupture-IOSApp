import SwiftUI

struct OnboardingView: View {

    // 🔗 Callback to move to Map
    let goToMap: () -> Void

    @State private var currentPage = 0

    var body: some View {
        VStack {

            TabView(selection: $currentPage) {

                OnboardPage(
                    title: "Find safer routes",
                    subtitle: "Not just the fastest. Avoid accident-prone and risky roads.",
                    image: "shield.lefthalf.filled"
                )
                .tag(0)

                OnboardPage(
                    title: "Real-time alerts",
                    subtitle: "Get warnings for floods, closures and unsafe roads.",
                    image: "exclamationmark.triangle.fill"
                )
                .tag(1)

                OnboardPage(
                    title: "Built for India",
                    subtitle: "Smarter navigation designed for Indian roads.",
                    image: "map.fill"
                )
                .tag(2)
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
            .animation(.easeInOut, value: currentPage)

            Spacer()

            Button {
                if currentPage < 2 {
                    currentPage += 1
                } else {
                    goToMap()
                }
            } label: {
                Text(currentPage == 2 ? "Get Started →" : "Next")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(14)
                    .padding(.horizontal, 24)
                    .padding(.bottom, 30)
            }
        }
    }
}

struct OnboardPage: View {

    let title: String
    let subtitle: String
    let image: String

    var body: some View {
        VStack(spacing: 24) {

            Spacer()

            Image(systemName: image)
                .font(.system(size: 80))
                .foregroundColor(.blue)

            Text(title)
                .font(.largeTitle)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Text(subtitle)
                .font(.body)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)

            Spacer()
            Spacer()
        }
    }
}

#Preview {
    OnboardingView {
        print("Go to map")
    }
}
