//
//  LaunchScreen.swift
//  RoadRupture
//
//  Created by Soham on 10/12/25.
//

import SwiftUI

struct LaunchScreen: View {
    var body: some View {
        ZStack {
            LinearGradient(colors: [
                Color.white,
                Color(.systemGray6)
            ], startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()

            VStack(spacing: 12) {
                Image(systemName: "shield.lefthalf.filled")
                    .font(.system(size: 60))
                    .foregroundColor(.blue)

                Text("RoadRupture")
                    .font(.largeTitle)
                    .fontWeight(.semibold)

                Text("Safer routes. Smarter navigation.")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
        }
    }
}

#Preview {
    LaunchScreen()
}
