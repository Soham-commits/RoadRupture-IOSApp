import SwiftUI

struct SearchPillView: View {

    @Binding var searchText: String
    @Binding var isSearching: Bool

    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)

            TextField("Search destination", text: $searchText)
                .onTapGesture {
                    isSearching = true
                }
        }
        .padding()
        .background(.ultraThinMaterial)
        .clipShape(Capsule())
        .padding(.horizontal)
    }
}
