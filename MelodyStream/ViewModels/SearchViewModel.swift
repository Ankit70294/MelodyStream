import Combine
  import Foundation

  class SearchViewModel: ObservableObject {
      @Published var songs: [Song] = []
      private var cancellables = Set<AnyCancellable>()

      // Define mockSongs with a proper initializer
      private let mockSongs: [Song] = [
          Song(title: "D.D.", artist: Artist(id: "112024", name: "The Weeknd", biography: nil, genre: nil, thumb: nil), album: Album(id: "2115888", title: "Echoes of Silence", artistId: "112024", yearReleased: "2011", thumb: nil, description: nil), duration: 274, trackNumber: 1),
          Song(title: "Montreal", artist: Artist(id: "112024", name: "The Weeknd", biography: nil, genre: nil, thumb: nil), album: Album(id: "2115888", title: "Echoes of Silence", artistId: "112024", yearReleased: "2011", thumb: nil, description: nil), duration: 251, trackNumber: 2)
      ]

      init() {
          songs = mockSongs // Load mock data on init
      }

      func search(query: String) {
          let filteredSongs = mockSongs.filter { $0.title.lowercased().contains(query.lowercased()) }
          songs = filteredSongs
      }
  }
