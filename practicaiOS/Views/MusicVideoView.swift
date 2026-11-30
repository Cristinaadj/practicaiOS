import SwiftUI

struct MusicVideoView: View {
    @State private var searchText = ""
    @State private var songStore = SongStore()
    
    var body: some View {
        NavigationStack{
            
            List(content: {
                Text("MusicVideo1") // Example
            })
            
            .navigationTitle("Music Videos")
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Introduce song name"
            )
            .onSubmit(of:.search) {
                songStore.getDataForSong(searchText, true)
            }
        }
    }
}

#Preview {
    MusicVideoView()
}
