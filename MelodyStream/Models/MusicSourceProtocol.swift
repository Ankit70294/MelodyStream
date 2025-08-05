import Combine

protocol MusicSourceProtocol {
    var name: String { get }
    func initialize() -> AnyPublisher<Void, Error>
    func play(song: Song) -> AnyPublisher<Void, Error>
    func pause() -> AnyPublisher<Void, Error>
    func stop() -> AnyPublisher<Void, Error>
}
