import SwiftUI

struct SearchSongsView<ViewModel: SearchSongViewModelProtocol>: View {
    @StateObject private var viewModel: ViewModel
    @State private var searchText: String = ""
    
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
                            onLikeTap: { viewModel.toggleLike(song: song)
                })
            }
            .listStyle(.plain)
            
            Spacer()
        }
        .background(Color(.white))
        .ignoresSafeArea(edges: .bottom)
    }
} //https://chatgpt.com/s/t_697b5a5de77481918e42df341ec9c848

#Preview {
    SearchSongsView(viewModel: SearchSongViewModel(repository: ITunesSongRepository(service: ITunesService())))
}
