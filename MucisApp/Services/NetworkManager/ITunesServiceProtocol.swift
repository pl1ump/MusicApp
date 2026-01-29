import Foundation

protocol ITunesServiceProtocol {
    func searchSongs (keyword: String) async throws -> [Song]
}
