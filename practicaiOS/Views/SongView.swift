import SwiftUI

struct SongView: View {
    @State private var searchText = ""
    @State private var songStore = SongStore()
    
    var body: some View {
        NavigationStack{
            
            List(content: {
                Text("Song1") // Example
            })
            
            .navigationTitle("Songs")
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Introduce song name"
            )
            .onSubmit(of:.search) {
                songStore.getDataForSong(searchText, false)
            }
            
        }
    }
}

#Preview {
    SongView()
}
