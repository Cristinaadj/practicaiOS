import Foundation

enum SortOption: String, CaseIterable, Identifiable {
    case relevance = "Relevance"
    case releaseDate = "Release date"
    case price = "Price"
    case duration = "Duration"
    
    var id: String { rawValue }
    
    func sort(_ songs: [Song], ascending: Bool) -> [Song] {
        let result: [Song]
        
        switch self {
        case .relevance:
            return songs
        case .releaseDate:
            result = songs.sorted { ($0.releaseDate ?? "") < ($1.releaseDate ?? "") }
        case .price:
            result = songs.sorted { ($0.price ?? 0) < ($1.price ?? 0)  }
        case .duration:
            result = songs.sorted { ($0.time ?? 0) < ($1.time ?? 0) }
        }
        
        return ascending ? result : result.reversed()
    }
}
