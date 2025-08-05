import Combine
import Foundation

class PlayerViewModel: ObservableObject {
    @Published var isPlaying = false
    @Published var currentSong: Song?
    @Published var queue: [Song] = []
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 0
    
    private var cancellables = Set<AnyCancellable>()
    private let audioPlayer = AudioPlayerService.shared
    
    init() {
        audioPlayer.objectWillChange.sink { [weak self] in
            self?.isPlaying = self?.audioPlayer.isPlaying ?? false
            self?.currentSong = self?.audioPlayer.currentSong
            self?.queue = self?.audioPlayer.queue ?? []
            self?.currentTime = self?.audioPlayer.currentTime ?? 0
            self?.duration = self?.audioPlayer.duration ?? 0
        }.store(in: &cancellables)
    }
    
    func play(song: Song) { audioPlayer.play(song: song) }
    func pause() { audioPlayer.pause() }
    func skip() { audioPlayer.skip() }
    func previous() { audioPlayer.previous() }
    func addToQueue(song: Song) { audioPlayer.addToQueue(song: song) }
}
