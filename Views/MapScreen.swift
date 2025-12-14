import SwiftUI
import MapKit

struct MapScreen: View {

    @StateObject private var searchVM = SearchViewModel()
    @State private var cameraPosition: MapCameraPosition = .automatic
    @State private var isSearching = false

    var body: some View {
        ZStack(alignment: .top) {

            Map(position: $cameraPosition)
                .ignoresSafeArea()

            VStack(spacing: 8) {

                SearchPillView(
                    searchText: $searchVM.query,
                    isSearching: $isSearching
                )

                if isSearching && !searchVM.results.isEmpty {
                    SearchResultsView(
                        results: searchVM.results
                    ) { completion in
                        select(completion)
                    }
                }

                Spacer()
            }
        }
        .onChange(of: searchVM.query) {
            searchVM.updateQuery(searchVM.query)
        }
    }

    private func select(_ completion: MKLocalSearchCompletion) {
        let request = MKLocalSearch.Request(completion: completion)

        MKLocalSearch(request: request).start { response, _ in
            guard let coordinate = response?.mapItems.first?.placemark.coordinate else { return }

            withAnimation {
                cameraPosition = .region(
                    MKCoordinateRegion(
                        center: coordinate,
                        span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
                    )
                )
            }

            isSearching = false
            searchVM.query = ""
            searchVM.results = []
        }
    }
}
