import SwiftUI

enum AppTab: String, CaseIterable {
    case home = "HOME"
    case train = "TRAIN"
    case settings = "SETTINGS"

    var icon: String {
        switch self {
        case .home: return "square.grid.2x2.fill"
        case .train: return "scope"
        case .settings: return "gearshape"
        }
    }
}

struct MainTabView: View {
    @State private var selection: AppTab = .home

    var body: some View {
        TabView(selection: $selection) {
            DashboardView()
                .tabItem { Label("Home", systemImage: "square.grid.2x2.fill") }
                .tag(AppTab.home)

            AimTrainerView()
                .tabItem { Label("Train", systemImage: "scope") }
                .tag(AppTab.train)

            SettingsView()
                .tabItem { Label("Settings", systemImage: "gearshape") }
                .tag(AppTab.settings)
        }
        .toolbarBackground(Color(red: 0.055, green: 0.055, blue: 0.07), for: .tabBar)
        .toolbarBackground(.visible, for: .tabBar)
    }
}
