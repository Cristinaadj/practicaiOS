import SwiftUI

struct MusicVideoView: View {
    @State private var searchText = ""
    @State private var songStore = SongStore()
    @State private var sortOption = SortOption.relevance
    @State private var ascending = true
    
    var body: some View {
        NavigationStack{
            Group {
                switch songStore.state {
                case .idle:
                    Text("Seach for a music video or artist")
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
                        .foregroundStyle(Color("PrimaryFontColor"))
                        
                    } else {
                        List(sortOption.sort(songs, ascending: ascending)) { song in
                            NavigationLink {
                                MusicVideoDetailView(song: song)
                            } label: { ResultRowView(song: song) }
                        }
                    }
                    
                case .error(let message):
                    Text(message).foregroundStyle(.red)
                }
                
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Music Videos")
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
                        prompt: "Introduce music video name"
            )
            .onSubmit(of:.search) {
                songStore.getDataForSong(searchText, true)
            }
            
        }   // } de navigationstack
    }
}

#Preview {
    MusicVideoView()
}
