import Foundation
@MainActor

protocol SearchSongViewModelProtocol: ObservableObject, SongRowActionsProtocol {
    
    var songs: [Song] { get }
    var isLoading: Bool { get }
    var errorMessage: String? { get }
    
    func search(keyword: String)
    func toggleLike(song: Song)
    func isLiked(song: Song) -> Bool
    
    func play(song: Song)
    func stopPlayback()
    func togglePlayPause()
     
  
}
