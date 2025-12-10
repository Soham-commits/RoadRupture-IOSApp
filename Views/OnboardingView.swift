//
//  OnboardingView.swift
//  RoadRupture
//
//  Created by Soham on 10/12/25.
//

import SwiftUI

struct OnboardingView: View {
    
    @State private var currentPage = 0
    
    var body: some View {
        VStack {
            
            TabView(selection: $currentPage) {
                
                OnboardPage(
                    title: "Find safer routes",
                    subtitle: "Not just the fastest. Avoid accident-prone and high-risk roads.",
                    image: "shield.lefthalf.filled"
                )
                .tag(0)
                
                OnboardPage(
                    title: "Real-time risk alerts",
                    subtitle: "Get alerts for floods, potholes, closures and more.",
                    image: "exclamationmark.triangle.fill"
                )
                .tag(1)
                
                OnboardPage(
                    title: "Built for Indian roads",
                    subtitle: "Smarter, safer navigation for your daily commute.",
                    image: "map.fill"
                )
                .tag(2)
            }
            .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
            .animation(.easeInOut, value: currentPage)
            
            // NEXT / GET STARTED button
            Button(action: {
                if currentPage < 2 {
                    currentPage += 1
                } else {
                    goToMap = true
                }
            }) {
                Text(currentPage == 2 ? "Get Started →" : "Next")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(14)
                    .padding(.horizontal, 20)
                    .padding(.bottom, 40)
            }
        }
    }
}

// The reusable onboarding page layout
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
                .padding(.bottom, 10)
            
            Text(title)
                .font(.largeTitle)
                .fontWeight(.semibold)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Text(subtitle)
                .font(.body)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 30)
            
            Spacer()
            Spacer()
        }
    }
}

#Preview {
    OnboardingView()
}
