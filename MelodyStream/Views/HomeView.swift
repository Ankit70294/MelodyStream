import SwiftUI
import Foundation

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        NavigationView {
            if viewModel.songs.isEmpty {
                Text("No songs available. Check network or API.")
                    .foregroundColor(.gray)
            } else {
                List(viewModel.songs, id: \.id) { song in
                    VStack(alignment: .leading) {
                        Text(song.title)
                        Text(song.album.title)
                            .font(.caption)
                    }
                    .onTapGesture {
                        viewModel.play(song: song)
                    }
                }
            }
        }
        .navigationTitle("Songs")
        .onAppear {
            DispatchQueue.main.async {
                // Ensure fetch is triggered on appear
                viewModel.fetchSongs()
            }
        }
    }
}

#if DEBUG
struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
    }
}
#endif
