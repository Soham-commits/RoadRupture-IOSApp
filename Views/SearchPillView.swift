import SwiftUI

struct SearchPillView: View {

    @Binding var text: String
    @Binding var isSearching: Bool
    let searchVM: SearchViewModel

    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)

            TextField("Search destination", text: $text)
                .onChange(of: text) { newValue in
                    isSearching = !newValue.isEmpty
                    searchVM.updateQuery(newValue)
                }
        }
        .padding()
        .background(.ultraThinMaterial)
        .cornerRadius(18)
        .padding(.horizontal)
    }
}
