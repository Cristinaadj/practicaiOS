import Foundation

struct Song: Identifiable, Decodable, Equatable {
    let id: Int
    let kind: String
    let name: String
    let artistName: String
    let collectionName: String
    let artworkUrl: String
    let releaseDate: Date
    let genre: String
    let time: Int
    let price: Double
    let currency: String
    let country: String
    let previewUrl: String
    let isExplicit: Bool

    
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
        case isExplicit = "trackExplicitness"
    }
}
