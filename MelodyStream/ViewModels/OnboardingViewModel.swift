import Combine

class OnboardingViewModel: ObservableObject {
    @Published var currentPage = 0
    let pages = [
        "Welcome to MelodyStream",
        "Discover Music",
        "Start Streaming"
    ]
    
    func nextPage() {
        currentPage = min(currentPage + 1, pages.count - 1)
    }
    
    func skip() {
        currentPage = pages.count - 1
    }
}
