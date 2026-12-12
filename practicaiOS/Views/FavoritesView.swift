import SwiftUI

struct FavoritesView: View {
    @Environment(FavoritesStore.self) private var favoritesStore

    var body: some View {
        NavigationStack {
            Group {
                if favoritesStore.favorites.isEmpty {
                    Text("No favorites yet")
                        .foregroundStyle(Color("PrimaryFontColor"))
                } else {
                    List(favoritesStore.favorites) { song in
                        NavigationLink {
                           SongDetailView(song: song)
                        } label: {
                            ResultRowView(song: song)
                        }
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Favorites")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundStyle(Color("PrimaryFontColor"))
                        .padding(.top, 48)
                }
            }
        }
    }
}



#Preview {
    FavoritesView()
        .environment(FavoritesStore())
}
