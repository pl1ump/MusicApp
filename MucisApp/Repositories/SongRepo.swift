import Foundation

protocol SongRepo {
    func searchSong(keyword: String) async throws -> [Song]
    func like(song: Song)
    func unlike(song: Song)
    func isLiked(song: Song) -> Bool
    func fetchLikedSongs() -> [Song]
}
