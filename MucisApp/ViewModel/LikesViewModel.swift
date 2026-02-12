import Foundation

@MainActor
final class LikesViewModel: LikesViewModelProtocol {
    @Published var likedSongs: [Song] = []
    
    private let repository: SongRepo
    let player: PlayerService
    
    init(repository: SongRepo, player: PlayerService) {
        self.repository = repository
        self.player = player
        refresh()
    }
    
    func toggleLike(song: Song) {
           if repository.isLiked(song: song) {
               repository.unlike(song: song)
           } else {
               repository.like(song: song)
           }
        
        refresh()
       }
    
    func isLiked(song: Song) -> Bool {
            repository.isLiked(song: song)
        }
    
    func play(song: Song) {
        player.play(song: song)
    }
    
    func refresh() {
        likedSongs = repository.fetchLikedSongs()
    }
}



