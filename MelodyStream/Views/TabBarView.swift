import SwiftUI

struct TabBarView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Image("iconTabHome")
                    Text("Home")
                }
                .tag(0)
            SearchView()
                .tabItem {
                    Image("iconTabSearch")
                    Text("Search")
                }
                .tag(1)
            LibraryView()
                .tabItem {
                    Image("iconTabLibrary")
                    Text("Library")
                }
                .tag(2)
            SettingsView()
                .tabItem {
                    Image("iconTabSettings")
                    Text("Settings")
                }
                .tag(3)
        }
        .accentColor(.purple)
    }
}

#Preview {
    TabBarView()
}
