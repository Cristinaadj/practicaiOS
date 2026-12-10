import Observation
import Foundation

@Observable //constantemente mirando si hay cambios
class SongStore {
    private(set) var state = APIState.idle
    
    func getDataFromAPI(_ url:String){
        state = APIState.loading
        	
        Task{
            do {
                let posts = try await APIService.fetchData(stringURL: url)
                state = .loaded(posts)
            } catch {
                state = .error(error.localizedDescription)
            }
        }
        
    }
    
    func getDataForSong(_ songText:String, _ isMusicVideo:Bool){
        state = APIState.loading
        
        
        let trimmedText = songText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmedText.isEmpty == false else {
            state = APIState.error("Invalid input") // provisional (cambiar)
            return
        }
        
        var components = URLComponents(string: "https://itunes.apple.com/search")
        let media = isMusicVideo ? "musicVideo" : "music"
        let entity = isMusicVideo ? "musicVideo" : "song"

        components?.queryItems = [
            URLQueryItem(name: "term", value: trimmedText),
            URLQueryItem(name: "media", value: media),
            URLQueryItem(name: "entity", value: entity)
        ]
        guard let urlString = components?.url?.absoluteString else{
            state = APIState.error("Invalid url")
            return
        }

        getDataFromAPI(urlString)
    }
    
    
    
}
