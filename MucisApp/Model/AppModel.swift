import Foundation

struct ITunesSearchResponse: Decodable {
    let resultCount: Int
    let results: [Song]
}

struct Song: Identifiable, Decodable, Equatable {
    let trackId: Int
    let trackName: String
    let artistName: String
    let artworkUrl100: String?
    let previewUrl: String?
    let trackTimeMillis: Int
    
    var id: Int { trackId }
}

extension Song {
    static let preview = Song(
        trackId: 1,
        trackName: "Blinding Lights",
        artistName: "The Weeknd",
        artworkUrl100: "https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/5d/5f/92/5d5f92b2-ff65-7fa5-28c3-9f9bb0e2c2fa/20UMGIM01173.rgb.jpg/100x100bb.jpg",
        previewUrl: "200_000",
        trackTimeMillis: 2000
    )
}

extension Song {
    func artworkURL(size: Int) -> URL? {
        guard let artworkUrl100 else { return nil }
        let urlString = artworkUrl100
            .replacingOccurrences(of: "100x100bb.jpg",
                                  with: "\(size)x\(size)bb.jpg")
        return URL(string: urlString)
    }
}
