import SwiftUI

struct RootView: View {
    @EnvironmentObject var player: PlayerService
    private let repository: SongRepo
    
    init(repository: SongRepo) {
        self.repository = repository
    }
    
    var body: some View {
        TabView {
            
            SearchSongsView(viewModel: SearchSongViewModel(repository: repository, player: player))
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass") }
            
            LikesView(viewModel: LikesViewModel(repository: repository, player: player))
                .tabItem {
                    Label("Library", systemImage: "heart.fill")
                }
        }
    }
}


#Preview {
    let repository = ITunesSongRepository(service: ITunesService())
    let player = PlayerService()
    return RootView(repository: repository)
        .environmentObject(player)
    
}
 

