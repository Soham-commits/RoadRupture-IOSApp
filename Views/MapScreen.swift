//
//  MapScreen.swift
//  RoadRupture
//
//  Created by Soham on 10/12/25.
import SwiftUI
import MapKit
import CoreLocation

struct MapScreen: View {

    @StateObject private var locationService = LocationService()
    @State private var cameraPosition: MapCameraPosition = .automatic

    var body: some View {
        Map(position: $cameraPosition)
            .onReceive(locationService.$userLocation) { location in
                if let location = location {
                    cameraPosition = .region(MKCoordinateRegion(
                        center: location,
                        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                    ))
                }
            }
            .ignoresSafeArea()
    }
}
