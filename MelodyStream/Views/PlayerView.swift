import SwiftUI

struct PlayerView: View {
    @StateObject private var viewModel = PlayerViewModel()
    
    var body: some View {
        VStack {
            Image("playerBackground")
                .resizable()
                .scaledToFill()
                .frame(height: 300)
            Text(viewModel.currentSong?.title ?? "No Song")
                .font(.title)
                .foregroundColor(.white)
            Slider(value: $viewModel.currentTime, in: 0...viewModel.duration)
            HStack {
                Button(action: { viewModel.previous() }) { Image(systemName: "backward.fill") }
                Button(action: { viewModel.isPlaying ? viewModel.pause() : viewModel.play(song: viewModel.currentSong!) }) {
                    Image(systemName: viewModel.isPlaying ? "pause.fill" : "play.fill")
                }
                Button(action: { viewModel.skip() }) { Image(systemName: "forward.fill") }
            }
            .foregroundColor(.white)
            .padding()
        }
        .background(LinearGradient(gradient: Gradient(colors: [Color.blue, Color.purple]), startPoint: .top, endPoint: .bottom))
    }
}

#Preview {
    PlayerView()
}
