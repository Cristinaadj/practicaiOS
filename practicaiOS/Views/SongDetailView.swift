import SwiftUI

struct SongDetailView: View {
    
    let song: Song
    
    var body: some View {
        
        ScrollView {
            VStack {
                if let url = song.artworkURL {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .frame(width: 120, height: 120)
                            
                        case .success(let image):
                            VStack(alignment: .trailing, spacing: 6) {
                                image
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 220, height: 220)
                                    .background(Color.gray.opacity(0.15))
                                    .clipShape(RoundedRectangle(cornerRadius: 16))
                                
                                Text(song.duration)
                                    .font(.headline)
                            }
                            
                        case .failure:
                            placeholder
                        @unknown default:
                            placeholder
                        }
                    }
                    .padding(.top, 32)
                } else {
                    placeholder
                        .padding(.top, 32)
                }
                
                VStack {
                    Text(song.name)
                        .padding(.top, 10)
                        .font(.title2)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                    
                    Text(song.artistName)
                        .font(.headline)
                        .foregroundStyle(.secondary)
                }
                
                Divider().frame(height:15).padding()
                
                VStack {
                    DetailRowView(label: "Genre", value: song.displayGenre)
                    DetailRowView(label: "Release", value: song.formattedReleaseDate)
                    DetailRowView(label: "Album", value: song.collectionName)
                    DetailRowView(label: "Explicitness", value: song.trackExplicitnessText)
                    DetailRowView(label: "Price", value: song.formattedPrice)
                    
                }
                .padding(.horizontal, 64)
                
            }
            .padding(.bottom, 24)           // } de vstack
        }
        .navigationTitle("Song Detail")     // } de scrollview
        
    }                                       // } de someview
    
    // Icono de respaldo (fallo o sin URL)
    private var placeholder: some View {
        Image(systemName: "music.note")
            .resizable()
            .scaledToFit()
            .frame(width: 120, height: 120)
            .padding(60)
            .background(Color.gray.opacity(0.15))
            .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}


struct DetailRowView: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .font(.body)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
            
            Spacer()
            
            Text(value)
                .font(.body)
                .multilineTextAlignment(.trailing)
        }
        .padding(.vertical, 4)
        
    }
}




#Preview {
    NavigationStack {
        SongDetailView(song: Song(
            id: 1, kind: "song", name: "Hello, World!", artistName: "Artist",
            collectionName: "ROCKSTAR", artworkUrl: "https://is1-ssl.mzstatic.com/image/thumb/Music125/v4/8f/10/e6/8f10e6d1-bcba-bb29-87d5-8255386cef30/886447540626.jpg/30x30bb.jpg", releaseDate: "2026-12-06T08:00:00Z",
            genre: "Pop latino", time: 201000, price: 1.29, currency: "EUR",
            country: "colombia", previewUrl: "https://audio-ssl.itunes.apple.com/itunes-assets/AudioPreview221/v4/af/82/35/af8235a9-c0b7-23ae-410c-6eac4e44bdd9/mzaf_7487086402820102212.plus.aac.p.m4a", trackExplicitness: "explicit"
        ))
    }
}
