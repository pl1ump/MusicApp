import Foundation

@MainActor
protocol LikesViewModelProtocol: ObservableObject, SongRowActionsProtocol {
    var likedSongs: [Song] { get }
    
    func refresh()
}
