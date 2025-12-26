import SwiftUI

struct ContentView: View {
    
    init() {
        // Customize Tab Bar Appearance
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(Color.appBackground)
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
            
            MemesView()
                .tabItem {
                    Image(systemName: "sparkles")
                    Text("Memes")
                }
            
            // Discover View
            DiscoverView()
                .tabItem {
                    Image(systemName: "safari")
                    Text("Discover")
                }
            
            AccountView()
                .tabItem {
                    Image(systemName: "wallet.pass")
                    Text("Account")
                }
        }
        .accentColor(.appGreen)
    }
}
