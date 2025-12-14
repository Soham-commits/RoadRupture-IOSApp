import Foundation
import MapKit
import Combine

final class SearchViewModel: NSObject, ObservableObject, MKLocalSearchCompleterDelegate {

    @Published var query: String = ""
    @Published var results: [MKLocalSearchCompletion] = []

    private let completer = MKLocalSearchCompleter()

    override init() {
        super.init()
        completer.delegate = self
        completer.resultTypes = [.address, .pointOfInterest]
    }

    func updateQuery(_ text: String) {
        completer.queryFragment = text
    }

    // 🔥 LIVE RESULTS CALLBACK
    func completerDidUpdateResults(_ completer: MKLocalSearchCompleter) {
        DispatchQueue.main.async {
            self.results = completer.results
        }
    }

    func completer(_ completer: MKLocalSearchCompleter, didFailWithError error: Error) {
        print("Search error:", error.localizedDescription)
    }
}
