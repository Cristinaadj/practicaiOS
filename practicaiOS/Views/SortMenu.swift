import SwiftUI

struct SortMenu: View {
    
    @Binding var sortOption: SortOption
    @Binding var ascending: Bool
    
    var body: some View {
        Menu {
            Picker("Sort by", selection: $sortOption) {
                ForEach(SortOption.allCases) { option in
                    Text(option.rawValue).tag(option)
                }
            }
            
            Picker("Order", selection: $ascending) {
                Label("Ascending", systemImage: "arrow.up").tag(true)
                Label("Descending", systemImage: "arrow.down").tag(false)
            }
            .disabled(sortOption == .relevance)
        } label: {
            Image(systemName: "arrow.up.arrow.down")
        }
    }
}

#Preview {
    SortMenu(
            sortOption: .constant(.relevance),
            ascending: .constant(true)
        )
}
