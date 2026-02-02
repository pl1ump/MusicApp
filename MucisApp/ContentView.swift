import SwiftUI

struct ContentView: View {
    @StateObject private var player = PlayerService()
    private let repository = ITunesSongRepository(service: ITunesService())
    var body: some View {
        let viewModel = SearchSongViewModel(repository: repository, player: player)
        SearchSongsView(viewModel: viewModel)
            .environmentObject(player)
    }
}

#Preview {
    ContentView()
}
