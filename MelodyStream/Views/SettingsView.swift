import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationView {
            List {
                Text("Settings")
            }
            .navigationTitle("Settings")
        }
        .background(Color.black.opacity(0.1))
    }
}

#Preview {
    SettingsView()
}
