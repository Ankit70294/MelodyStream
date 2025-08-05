import Combine
import Foundation

class HomeViewModel: ObservableObject {
    @Published var songs: [Song] = []
    private let audioPlayer = AudioPlayerService.shared
    private var cancellables = Set<AnyCancellable>()
    private let audioDBSource = AudioDBMusicSource()

    init() {
        fetchSongs()
        NotificationService.shared.objectWillChange.sink { [weak self] in
            self?.objectWillChange.send()
        }.store(in: &cancellables)
    }

    func fetchSongs() {
        audioDBSource.fetchSongs()
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { completion in
                if case .failure(let error) = completion {
                    print("Fetch failed with error: \(error)")
                }
            }, receiveValue: { [weak self] songs in
                print("Fetched songs count: \(songs.count)")
                self?.songs = songs
            })
            .store(in: &cancellables)
    }

    func play(song: Song) {
        audioPlayer.play(song: song)
    }
}
