import Foundation
@MainActor
protocol SongRowActionsProtocol {
    
    func toggleLike(song: Song)
    func isLiked(song: Song) -> Bool
    func play(song: Song)
    
}
