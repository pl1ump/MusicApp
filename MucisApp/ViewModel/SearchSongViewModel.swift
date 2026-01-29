import Foundation

@MainActor

final class SearchSongViewModel: SearchSongViewModelProtocol {
    @Published var songs: [Song] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let repository: SongRepo
    
    init (repository: SongRepo) {
        self.repository = repository
    }
    
    func search(keyword: String) {
        guard !keyword.isEmpty else {
            songs = []
            return
        }
        isLoading = true
        errorMessage = nil
        
        Task {
            do {
                songs = try await repository.searchSong(keyword: keyword)
            }
            catch {
                errorMessage = error.localizedDescription
            }
            isLoading = false
        }
    }
    
    func toggleLike(song: Song) {
           if repository.isLiked(song: song) {
               repository.unlike(song: song)
           } else {
               repository.like(song: song)
           }
           objectWillChange.send()
       }
    
    func isLiked(song: Song) -> Bool {
            repository.isLiked(song: song)
        }
    
}
