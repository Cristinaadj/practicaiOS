import SwiftUI

struct SongView: View {
    @State private var searchText = ""
    @State private var songStore = SongStore()
    @State private var sortOption = SortOption.relevance
    @State private var ascending = true
    
    var body: some View {
        NavigationStack{
            Group {
                switch songStore.state {
                case .idle:
                    Text("Seach for a song or artist")
                        .foregroundStyle(Color("PrimaryFontColor"))
                    
                case .loading:
                    VStack(spacing: 32) {
                        ProgressView()
                            .controlSize(.large)
                            .tint(Color("PrimaryFontColor"))
                            .scaleEffect(1.5)
                        
                        Text("Loading songs...")
                            .font(.subheadline)
                            .foregroundStyle(Color("SecondaryFontColor"))
                    }
                    
                case .loaded(let songs):
                    if songs.isEmpty {
                        Text("No results found for \"\(searchText)\"").bold()
                    } else {
                        List(sortOption.sort(songs, ascending: ascending)) { song in
                            NavigationLink {
                                SongDetailView(song: song)
                            } label: { ResultRowView(song: song) }
                        }
                    }
                    
                case .error(let message):
                    Text(message).foregroundStyle(.red)
                }
                
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Songs")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundStyle(Color("PrimaryFontColor"))
                        .padding(.top, 48)
                        .padding(.bottom, 48)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    SortMenu(sortOption: $sortOption, ascending: $ascending)
                }
            }
            .searchable(text: $searchText, placement: .navigationBarDrawer(displayMode: .always),
                        prompt: "Introduce song name"
            )
            .onSubmit(of:.search) {
                songStore.getDataForSong(searchText, false)
            }
            
        }
    }
    
    
}   // } de navigationstack



#Preview {
    SongView()
}
