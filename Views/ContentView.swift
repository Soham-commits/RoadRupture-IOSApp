//
//  ContentView.swift
//  RoadRupture
//
//  Created by Soham on 10/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                
                // App Title
                Text("RoadRupture")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                // Subtitle
                Text("We show the safest route, not the fastest.")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                
                // Button to open Map Screen
                NavigationLink("Open Map") {
                    MapScreen()
                }
                .font(.headline)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(12)
                .padding(.horizontal)
                
                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
