import SwiftUI
import MapKit
import CoreLocation

struct MapScreen: View {

    @StateObject private var locationService = LocationService()
    @StateObject private var searchVM = SearchViewModel()

    @State private var cameraPosition: MapCameraPosition = .automatic
    @State private var showResults = false

    var body: some View {
        ZStack(alignment: .top) {

            Map(position: $cameraPosition)
                .ignoresSafeArea()
                .onReceive(locationService.$userLocation) { location in
                    if let location {
                        cameraPosition = .region(
                            MKCoordinateRegion(
                                center: location,
                                span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
                            )
                        )
                    }
                }

            VStack(spacing: 0) {

                // 🔍 SEARCH BAR
                TextField("Search destination", text: $searchVM.query)
                    .padding(12)
                    .background(.ultraThinMaterial)
                    .cornerRadius(14)
                    .padding()
                    .onChange(of: searchVM.query) {
                        showResults = true
                        searchVM.updateQuery(searchVM.query)
                    }

                // 📋 RESULTS
                if showResults && !searchVM.results.isEmpty {
                    List(searchVM.results, id: \.self) { item in
                        Button {
                            selectResult(item)
                        } label: {
                            VStack(alignment: .leading) {
                                Text(item.title)
                                    .font(.headline)
                                Text(item.subtitle)
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .frame(maxHeight: 300)
                }

                Spacer()
            }
            .padding(.top, 50)
        }
    }

    // 🎯 ZOOM TO RESULT
    private func selectResult(_ completion: MKLocalSearchCompletion) {

        let request = MKLocalSearch.Request(completion: completion)

        MKLocalSearch(request: request).start { response, _ in
            guard let item = response?.mapItems.first else { return }

            let coord = item.placemark.coordinate

            DispatchQueue.main.async {
                withAnimation(.easeInOut) {
                    cameraPosition = .region(
                        MKCoordinateRegion(
                            center: coord,
                            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                        )
                    )
                }

                searchVM.query = item.name ?? ""
                searchVM.results = []
                showResults = false
            }
        }
    }
}
