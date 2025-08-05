import SwiftUI

struct OnboardingView: View {
    @StateObject private var viewModel = OnboardingViewModel()
    
    var body: some View {
        VStack {
            TabView(selection: $viewModel.currentPage) {
                ForEach(0..<viewModel.pages.count, id: \.self) { index in
                    VStack {
                        Image("onboarding\(index + 1)")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 400)
                        Text(viewModel.pages[index])
                            .font(.largeTitle)
                            .foregroundColor(.white)
                    }
                    .tag(index)
                }
            }
            .tabViewStyle(PageTabViewStyle())
            .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
            .background(LinearGradient(gradient: Gradient(colors: [Color.blue, Color.purple]), startPoint: .top, endPoint: .bottom))
            
            Button(action: { viewModel.nextPage() }) {
                Text(viewModel.currentPage == viewModel.pages.count - 1 ? "Get Started" : "Next")
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            .padding()
            
            Button("Skip") {
                viewModel.skip()
            }
            .foregroundColor(.gray)
        }
    }
}

#Preview {
    OnboardingView()
}
