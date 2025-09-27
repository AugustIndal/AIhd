import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            NowNextView()
                .tabItem { Label("Home", systemImage: "timer") }

            PlanView()
                .tabItem { Label("Plan", systemImage: "calendar") }

            RemindersView()
                .tabItem { Label("Remind", systemImage: "bell.badge") }

            PlacesView()
                .tabItem { Label("Places", systemImage: "mappin.and.ellipse") }

            SettingsView()
                .tabItem { Label("Settings", systemImage: "gearshape") }
        }
    }
}

#Preview {
    RootTabView()
}
