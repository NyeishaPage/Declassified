import SwiftUI

struct RootView: View {
    @Environment(AppState.self) private var app

    var body: some View {
        TabView {
            ProgressScreen()
                .tabItem { Label("Progress", systemImage: "house") }
            ModulesScreen()
                .tabItem { Label("Modules", systemImage: "book.closed") }
            PortfolioScreen()
                .tabItem { Label("Portfolio", systemImage: "folder") }
            ResourcesScreen()
                .tabItem { Label("Resources", systemImage: "safari") }
        }
        .tint(app.theme.palette.primary)
    }
}

// Placeholders — each gets replaced in a later step
struct ProgressScreen: View {
    var body: some View { ScreenScaffold(title: "Progress") { Text("Coming in Step 4") } }
}
struct ModulesScreen: View {
    var body: some View { ScreenScaffold(title: "Modules") { Text("Coming in Step 5") } }
}
struct PortfolioScreen: View {
    var body: some View { ScreenScaffold(title: "Portfolio") { Text("Coming in Step 7") } }
}
struct ResourcesScreen: View {
    var body: some View { ScreenScaffold(title: "Resources") { Text("Coming in Step 9") } }
}

#Preview {
    RootView().environment(AppState())
}