import SwiftUI

struct ContentView: View {
    @State private var favoritesStore = FavoritesStore()

    var body: some View {
        TabView {
            SongView()
                .tabItem {
                    Label("Songs", systemImage: "music.note")
                }

            MusicVideoView()
                .tabItem {
                    Label("Video", systemImage: "play.rectangle")
                }
            FavoritesView()
                .tabItem {
                    Label("Favorites", systemImage: "heart")
                }
        }
        .tint(Color("PrimaryFontColor"))
        .environment(favoritesStore)
    }
}

#Preview {
    ContentView()
}
