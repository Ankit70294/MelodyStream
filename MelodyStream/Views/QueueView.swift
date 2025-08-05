import SwiftUI

struct QueueView: View {
    @StateObject private var viewModel = PlayerViewModel()
    
    var body: some View {
        NavigationView {
            List {
                ForEach(viewModel.queue) { song in
                    Text(song.title)
                }
            }
            .navigationTitle("Queue")
        }
        .background(Color.black.opacity(0.1))
    }
}

#Preview {
    QueueView()
}
