import Foundation

protocol LikedSongsStore {
    func fetchLikedSongs() -> [Song]
    func like(song: Song)
    func unlike(trackId: Int)
    func isLiked(trackId: Int) -> Bool
}
