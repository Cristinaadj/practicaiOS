import Foundation

struct Song: Identifiable, Decodable, Equatable {
    let id: Int
    let kind: String
    let name: String
    let artistName: String
    let collectionName: String?
    let artworkUrl: String?
    let releaseDate: String?
    let genre: String?
    let time: Int?
    let price: Double?
    let currency: String?
    let country: String?
    let previewUrl: String?
    let trackExplicitness: String?
    
    
    enum CodingKeys: String, CodingKey {
        case id = "trackId"
        case kind
        case name = "trackName"
        case artistName
        case collectionName
        case artworkUrl = "artworkUrl100"
        case releaseDate
        case genre = "primaryGenreName"
        case time = "trackTimeMillis"
        case price = "trackPrice"
        case currency
        case country
        case previewUrl
        case trackExplicitness
    }
    
    
    var isExplicit: Bool {
        trackExplicitness?.lowercased() == "explicit"
    }
    
    var duration: String {
        guard let time, time >= 0 else { return "Duration not available" }
        
        let totalSeconds = time / 1000
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        
        return String(format: "%d:%02d", minutes, seconds)
    }
    
    var formattedReleaseDate: String {
        guard let releaseDate else { return "Release date not available" }
        
        return String(releaseDate.prefix(10))
    }
    
    var formattedPrice: String {
        guard let price, price >= 0 else { return "Price not available" }
        
        if let currency { return price.formatted(.currency(code: currency)) }
        
        return price.formatted(.number.precision(.fractionLength(2)))
    }
    
    var displayGenre: String {
        genre ?? "Genre not available"
    }
    
    var displayAlbum: String {
        collectionName ?? "Album not available"
    }
    
    var displayCountry: String {
        country ?? "Country not available"
    }
    
    var artworkURL: URL? {
        artworkUrl.flatMap { URL(string: $0) }
    }
    
    var trackExplicitnessText: String {
        switch trackExplicitness?.lowercased() {
        case "explicit": return "Explicit"
        case "cleaned": return "Clean version"
        case "notexplicit": return "Not explicit"
            
        default: return "Not available"
        }
        
    }
}
	
