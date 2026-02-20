import Foundation

final class ITunesSongRepository: SongRepo {
    private let service: ITunesServiceProtocol
    private let likedSongsStore: LikedSongsStore
    
    init(service: ITunesServiceProtocol, likedSongsStore: LikedSongsStore) {
        self.service = service
        self.likedSongsStore = likedSongsStore
    }
    
    func searchSong(keyword: String) async throws -> [Song] {
        try await service.searchSongs(keyword: keyword)
    }
    
    func like(song: Song) {
        likedSongsStore.like(song: song)
    }
    
    func unlike(song: Song) {
        likedSongsStore.unlike(trackId: song.id)
    }
    
    func isLiked(song: Song) -> Bool {
        likedSongsStore.isLiked(trackId: song.id)
    }
    
    func fetchLikedSongs() -> [Song] {
        likedSongsStore.fetchLikedSongs()
    }
}
