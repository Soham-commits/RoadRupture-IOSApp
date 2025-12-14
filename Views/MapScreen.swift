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
                                span: .init(latitudeDelta: 0.01, longitudeDelta: 0.01)
                            )
                        )
                    }
                }

            VStack(spacing: 8) {

                SearchPillView(
                    text: $searchVM.query,
                    isSearching: $showResults,
                    searchVM: searchVM
                )
                if showResults && !searchVM.results.isEmpty {
                    SearchResultsView(results: searchVM.results) { item in
                        zoomTo(item)
                    }
                }

                Spacer()
            }
            .padding(.top, 60)
        }
    }

    private func zoomTo(_ completion: MKLocalSearchCompletion) {

        let request = MKLocalSearch.Request(completion: completion)

        MKLocalSearch(request: request).start { response, _ in
            guard let item = response?.mapItems.first else { return }

            let coord = item.placemark.coordinate

            DispatchQueue.main.async {
                withAnimation(.easeInOut(duration: 0.3)) {
                    cameraPosition = .region(
                        MKCoordinateRegion(
                            center: coord,
                            span: .init(latitudeDelta: 0.01, longitudeDelta: 0.01)
                        )
                    )
                }

                // Collapse UI
                searchVM.query = item.name ?? ""
                searchVM.results = []
                showResults = false
            }
        }
    }
}
