import SwiftUI

struct ResultRowView: View {
    let song: Song
    
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(song.name)
                .font(.headline)
            .foregroundStyle(Color("PrimaryFontColor"))

            Text(song.artistName)
                .font(.subheadline)
                .foregroundStyle(Color("SecondaryFontColor"))
        }
    }
}
