import Foundation

struct ITunesSearchResponse: Decodable {
    let resultCount: Int
    let results: [Song]
}

struct Song: Identifiable, Decodable {
    let trackId: Int
    let trackName: String
    let artistName: String
    let artworkUrl100: String?
    let previewUrl: String?
    
    var id: Int { trackId }
}
