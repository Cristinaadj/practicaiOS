import SwiftUI

struct SongView: View {
    @State private var searchText = ""
    @State private var songStore = SongStore()
    
    var body: some View {
        NavigationStack{
            Group {
                switch songStore.state {
                case .idle:
                    Text("Seach for a song or artist")
                        .foregroundStyle(.secondary)
                    
                case .loading:
                    ProgressView()
                    
                case .loaded(let songs):
                    if songs.isEmpty {
                        Text("No results found for \"\(searchText)\"").bold()
                    } else {
                        List(songs) { song in
                            NavigationLink {
                                SongDetailView(song: song)
                            } label: { SongRowView(song: song) }
                        }
                    }
                    
                case .error(let message):
                    Text(message).foregroundStyle(.red)
                }
                
            }
            .navigationTitle("Songs")
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always),
                        prompt: "Introduce song name"
            )
            .onSubmit(of:.search) {
                songStore.getDataForSong(searchText, false)
            }
            
        }   // } de navigationstack
    }
}


struct SongRowView: View {
    let song: Song
    
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(song.name)
                .font(.headline)
            Text(song.artistName)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    SongView()
}
