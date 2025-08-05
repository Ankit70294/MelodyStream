import Combine
import Foundation

struct AudioDBMusicSource: MusicSourceProtocol {
    let name = "AudioDB"
    
    func initialize() -> AnyPublisher<Void, Error> {
        Just(()).setFailureType(to: Error.self).eraseToAnyPublisher()
    }
    
    func fetchSongs() -> AnyPublisher<[Song], Error> {
        let artistId = "112024" // TADB_Artist_ID for The Weeknd
        let artistUrl = URL(string: "https://theaudiodb.com/api/v1/json/2/artist.php?i=\(artistId)")!
        let albumUrl = URL(string: "https://theaudiodb.com/api/v1/json/2/album.php?i=\(artistId)")!
        let trackUrl = URL(string: "https://theaudiodb.com/api/v1/json/2/track.php?m=2115888")! // TADB_Album_ID for "Echoes of Silence"
        
        return URLSession.shared.dataTaskPublisher(for: artistUrl)
            .map { $0.data }
            .decode(type: ArtistResponse.self, decoder: JSONDecoder())
            .flatMap { artistResponse in
                URLSession.shared.dataTaskPublisher(for: albumUrl)
                    .map { $0.data }
                    .decode(type: AlbumResponse.self, decoder: JSONDecoder())
                    .flatMap { albumResponse in
                        URLSession.shared.dataTaskPublisher(for: trackUrl)
                            .map { $0.data }
                            .decode(type: TrackResponse.self, decoder: JSONDecoder())
                            .map { trackResponse in
                                let artist = artistResponse.artists.first ?? Artist(id: "", name: "", biography: nil, genre: nil, thumb: nil)
                                let album = albumResponse.album.first { $0.id == "2115888" } ?? Album(id: "", title: "", artistId: artist.id, yearReleased: nil, thumb: nil, description: nil)
                                return trackResponse.track.map { track in
                                    Song(
                                        title: track.title,
                                        artist: artist,
                                        album: album,
                                        duration: track.duration,
                                        trackNumber: track.trackNumber
                                    )
                                }
                            }
                    }
            }
            .mapError { $0 as Error }
            .eraseToAnyPublisher()
    }
    
    func play(song: Song) -> AnyPublisher<Void, Error> {
        Just(()).setFailureType(to: Error.self).eraseToAnyPublisher()
    }
    
    func pause() -> AnyPublisher<Void, Error> {
        Just(()).setFailureType(to: Error.self).eraseToAnyPublisher()
    }
    
    func stop() -> AnyPublisher<Void, Error> {
        Just(()).setFailureType(to: Error.self).eraseToAnyPublisher()
    }
}
