import SwiftUI
import Foundation

struct LibraryView: View {
    @StateObject private var viewModel = LibraryViewModel()

    var body: some View {
        NavigationView {
            List(viewModel.songs, id: \.id) { song in
                VStack(alignment: .leading) {
                    Text(song.title)
                    Text(song.album.title)
                        .font(.caption)
                }
                .onTapGesture {
                    // Add play action if needed
                }
            }
            .navigationTitle("Library")
        }
    }
}

#if DEBUG
struct LibraryView_Previews: PreviewProvider {
    static var previews: some View {
        LibraryView()
    }
}
#endif
