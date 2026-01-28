import Foundation
enum ITunesEndPoint {
    
    case searchSongs(keyword: String, limit: Int)
    case searchSongsAndAlbums(keyword: String, limit: Int)
    
}

extension ITunesEndPoint {
    var path: String {
        switch self {
        case .searchSongs,
                .searchSongsAndAlbums:
            return "/search"
        }
    }
}

extension ITunesEndPoint {
    var queryItems: [URLQueryItem] {
        switch self {
        case .searchSongs(let keyword, let limit):
            return [
                URLQueryItem(name: "term", value: keyword),
                URLQueryItem(name: "media", value: "music"),
                URLQueryItem(name: "entity", value: "song"),
                URLQueryItem(name: "limit", value: "\(limit)")
            ]
        case .searchSongsAndAlbums(let keyword, let limit):
            return [
                URLQueryItem(name: "term", value: keyword),
                URLQueryItem(name: "media", value: "music"),
                URLQueryItem(name: "entity", value: "song,album"),
                URLQueryItem(name: "limit", value: "\(limit)")
            ]
        }
    }
}
