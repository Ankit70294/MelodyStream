import Combine

class NotificationService {
    static let shared = NotificationService()
    let objectWillChange = PassthroughSubject<Void, Never>()
    
    func notifyChange() {
        objectWillChange.send()
    }
}
