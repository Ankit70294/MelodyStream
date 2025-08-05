import Foundation

struct Artist: Codable, Identifiable {
    let id: String
    let name: String
    let biography: String?
    let genre: String?
    let thumb: URL?
    
    enum CodingKeys: String, CodingKey {
        case id = "idArtist"
        case name = "strArtist"
        case biography = "strBiographyEN"
        case genre = "strGenre"
        case thumb = "strArtistThumb"
    }
}

struct Album: Codable, Identifiable {
    let id: String
    let title: String
    let artistId: String
    let yearReleased: String?
    let thumb: URL?
    let description: String?
    
    enum CodingKeys: String, CodingKey {
        case id = "idAlbum"
        case title = "strAlbum"
        case artistId = "idArtist"
        case yearReleased = "intYearReleased"
        case thumb = "strAlbumThumb"
        case description = "strDescriptionEN"
    }
}

struct Song: Identifiable, Codable {
    let id = UUID()
    let title: String
    let artist: Artist
    let album: Album
    let duration: TimeInterval
    let trackNumber: Int?

    enum CodingKeys: String, CodingKey {
        case title = "strTrack"
        case duration = "intDuration"
        case trackNumber = "intTrackNumber"
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        title = try container.decode(String.self, forKey: .title)
        duration = TimeInterval(try container.decode(Int.self, forKey: .duration)) / 1000
        trackNumber = try container.decodeIfPresent(Int.self, forKey: .trackNumber)
        artist = Artist(id: "", name: "", biography: nil, genre: nil, thumb: nil) // To be set externally
        album = Album(id: "", title: "", artistId: "", yearReleased: nil, thumb: nil, description: nil) // To be set externally
    }

    init(title: String, artist: Artist, album: Album, duration: TimeInterval, trackNumber: Int? = nil) {
        self.title = title
        self.artist = artist
        self.album = album
        self.duration = duration
        self.trackNumber = trackNumber
    }
}

struct ArtistResponse: Codable {
    let artists: [Artist]
}

struct AlbumResponse: Codable {
    let album: [Album]
}

struct TrackResponse: Codable {
    let track: [Song]
}
