import Foundation

@MainActor
protocol LikesViewModelProtocol: ObservableObject {
    var likedSongs: [Song] { get }
    
    func refresh()
}
