import Combine
import AVFoundation

class AudioPlayerService: ObservableObject {
    static let shared = AudioPlayerService()
    private var player: AVPlayer?
    @Published var isPlaying = false
    @Published var currentSong: Song?
    @Published var queue: [Song] = []
    @Published var currentTime: TimeInterval = 0
    @Published var duration: TimeInterval = 0
    
    func play(song: Song) {
        currentSong = song
        player = AVPlayer(url: URL(string: "mock://song")!)
        player?.play()
        isPlaying = true
    }
    
    func pause() {
        player?.pause()
        isPlaying = false
    }
    
    func skip() {
        if let currentIndex = queue.firstIndex(where: { $0.id == currentSong?.id }) {
            let nextIndex = min(currentIndex + 1, queue.count - 1)
            play(song: queue[nextIndex])
        }
    }
    
    func previous() {
        if let currentIndex = queue.firstIndex(where: { $0.id == currentSong?.id }) {
            let prevIndex = max(currentIndex - 1, 0)
            play(song: queue[prevIndex])
        }
    }
    
    func addToQueue(song: Song) {
        queue.append(song)
    }
    
    func removeFromQueue(song: Song) {
        queue.removeAll { $0.id == song.id }
    }
}
