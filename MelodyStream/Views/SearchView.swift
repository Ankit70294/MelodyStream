import SwiftUI
import Foundation

struct SearchView: View {
    @StateObject private var viewModel = SearchViewModel()
    @State private var searchText: String = ""

    var body: some View {
        NavigationView {
            List(viewModel.songs, id: \.id) { song in
                VStack(alignment: .leading) {
                    Text(song.title)
                    Text(song.album.title)
                        .font(.caption)
                }
                .onTapGesture {
                    // Add play or add to queue action if needed
                }
            }
            .navigationTitle("Search")
            .searchable(text: $searchText, prompt: "Search songs...")
            .onChange(of: searchText) { newValue in
                viewModel.search(query: newValue)
            }
        }
    }
}

#if DEBUG
struct SearchView_Previews: PreviewProvider {
    static var previews: some View {
        SearchView()
    }
}
#endif
