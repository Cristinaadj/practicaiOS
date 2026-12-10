import SwiftUI

struct ContentView: View {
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
        }
        .tint(Color("PrimaryFontColor"))
    }
}

#Preview {
    ContentView()
}
