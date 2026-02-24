import SwiftUI

struct SearchSongsView<ViewModel: SearchSongViewModelProtocol>: View {
    @StateObject private var viewModel: ViewModel
    @State private var searchText: String = ""
    @State private var isPlayerPresented = false
    
    @EnvironmentObject var player: PlayerService
    
    
    init(viewModel: ViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    var body: some View {
        ZStack(alignment: .bottom) {
            content
                .disabled(viewModel.isLoading)
            
        }
        .safeAreaInset(edge: .bottom) {
            miniPlayer }
        .sheet(isPresented: $isPlayerPresented) {
            if let currentSong = player.currentSong {
                SongDetailView(song: currentSong)
                    .environmentObject(player)
                    .interactiveDismissDisabled(true)
            }
        }
        .background(Color(.white))
    }
}

#Preview {
    let player = PlayerService()
    let persistenceController = PersistenceController(inMemory: true)
    let likedSongsStore = CoreDataLikedSongsStore(context: persistenceController.container.viewContext)
    
    return SearchSongsView(viewModel: SearchSongViewModel(repository: ITunesSongRepository(service: ITunesService(), likedSongsStore: likedSongsStore), player: player))
        .environmentObject(player)
}

private extension SearchSongsView {
    var content: some View {
        VStack(spacing: 0) {
            header
            searchTextField
            loadingView
            songsList
        }
    }
}

private extension SearchSongsView {
    var searchTextField: some View {
        TextField("Search song", text: $searchText)
            .textFieldStyle(.roundedBorder)
            .padding()
            .accessibilityIdentifier("search_input")
            .onSubmit {
                viewModel.search(keyword: searchText)
            }
    }
}

private extension SearchSongsView {
    @ViewBuilder
    var loadingView: some View {
        VStack(spacing: 8) {
            if viewModel.isLoading {
                ProgressView()
                Text("Songs is loading")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }
}

private extension SearchSongsView {
    var songsList: some View {
        List(viewModel.songs) { song in
            
            SongRowView(song: song,
                        isLiked: viewModel.isLiked(song: song),
                        onLikeTap: {
                viewModel.toggleLike(song: song)
            }, onRowTap: {
                let isSameSong = player.currentSong?.id == song.id
                if !isSameSong {
                    viewModel.play(song: song)
                } else if !player.isPlaying {
                    player.togglePausePlay()
                }
                isPlayerPresented = true
                
            }, onPauseButtonTap: {
                if player.currentSong?.id == song.id {
                    player.togglePausePlay()
                } else {
                    viewModel.play(song: song)
                }
            },
                        currentSong: player.currentSong,
                        isPlaying: player.isPlaying
            )
            
        }
        .listStyle(.plain)
        .accessibilityIdentifier("search_results_list")
    }
}

private extension SearchSongsView {
    @ViewBuilder
    var miniPlayer: some View {
        if let currentSong = player.currentSong, !isPlayerPresented {
            MiniPlayerView(
                artist: currentSong.artistName,
                track: currentSong.trackName,
                artWorkURL: currentSong.artworkURL(size: 60),
                isPlaying: player.isPlaying,
                currentTime: player.currentTime,
                duration: player.duration,
                onTap: { isPlayerPresented = true },
                onPlayPauseToggle: { player.togglePausePlay() }
            )
            .transition(.move(edge: .bottom))
        }
    }
}

private extension SearchSongsView {
    var header: some View {
        VStack(spacing: 4) {
            Text("Search Music")
                .font(.largeTitle)
                .fontWeight(.bold)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal)
        .padding(.top, 12)
        .padding(.bottom, 4)
    }
}
