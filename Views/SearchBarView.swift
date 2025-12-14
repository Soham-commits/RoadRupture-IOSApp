import SwiftUI

struct SearchBarView: View {

    @Binding var searchText: String
    @Binding var isSearching: Bool

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.secondary)

            TextField("Search destinations", text: $searchText)
                .onTapGesture {
                    isSearching = true
                }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background(.ultraThinMaterial)
        .clipShape(Capsule())
        .shadow(color: .black.opacity(0.15), radius: 8, y: 4)
        .padding(.horizontal, 16)
    }
}
