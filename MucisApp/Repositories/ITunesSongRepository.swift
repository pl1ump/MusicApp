import Foundation

final class ITunesSongRepository: SongRepo {
    private var likedSongs: [Song] = []
    private let service: ITunesServiceProtocol
    
    init(service: ITunesServiceProtocol) {
        self.service = service
    }
    
    func searchSong(keyword: String) async throws -> [Song] {
        try await service.searchSongs(keyword: keyword)
    }
    
    func like(song: Song) {
        guard !likedSongs.contains(song) else {
            return
        }
        likedSongs.append(song)
    }
    
    func unlike(song: Song) {
        likedSongs.removeAll() {$0.id == song.id}
    }
    
    func isLiked(song: Song) -> Bool {
            likedSongs.contains(song)
        }
    
    func fetchLikedSongs() -> [Song] {
        likedSongs
    }
    
    
}

