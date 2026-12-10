import SwiftUI

struct ResultRowView: View {
    let song: Song
    
    var body: some View {
        HStack(alignment: .center, spacing: 12) {
            
            AsyncImage(url: song.artworkURL) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Image(systemName: "music.note")
                    .foregroundStyle(.secondary)
                    .background(Color.gray.opacity(0.15))
            }
               .frame(width: 55, height: 55)
            .clipShape(RoundedRectangle(cornerRadius: 8))

            VStack(alignment: .leading, spacing: 2) {
                Text(song.name)
                    .font(.headline)
                .foregroundStyle(Color("PrimaryFontColor"))

                Text(song.artistName)
                    .font(.subheadline)
                    .foregroundStyle(Color("SecondaryFontColor"))
            }
            
            Spacer()
            
            Text(song.duration)
                .font(.subheadline)
                .foregroundStyle(Color("SecondaryFontColor"))
                .fixedSize()
        }
    }
}
    
