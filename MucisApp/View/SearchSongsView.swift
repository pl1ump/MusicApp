import SwiftUI

struct SearchSongsView<ViewModel: SearchSongViewModelProtocol>: View {
    @StateObject private var viewModel: ViewModel
    @State private var searchText: String = ""
    
    @EnvironmentObject var player: PlayerService
    
    
    init(viewModel: ViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    var body: some View {
        VStack {
            TextField("Search song", text: $searchText)
                .textFieldStyle(.roundedBorder)
                .padding()
                .onSubmit {
                    viewModel.search(keyword: searchText)
                }
            
            if viewModel.isLoading {
                ProgressView()
            }
            
            List(viewModel.songs) { song in
                
                    SongRowView(song: song,
                                isLiked: viewModel.isLiked(song: song),
                                onLikeTap: {
                        viewModel.toggleLike(song: song)
                    }, onPlayTap: {
                        viewModel.play(song: song)
                    },
                                currentSong: player.currentSong,
                                isPlaying: player.isPlaying
                    )
                    if player.currentSong?.id == song.id  {
                        AudioProgressBarView(currentTime: player.currentTime, duration: player.duration)
                            .padding(.vertical, 6)
                    }
                
            }
            .listStyle(.plain)
            
            Spacer()
        }
        .background(Color(.white))
        .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    SearchSongsView(viewModel: SearchSongViewModel(repository: ITunesSongRepository(service: ITunesService()), player: PlayerService()))
}
