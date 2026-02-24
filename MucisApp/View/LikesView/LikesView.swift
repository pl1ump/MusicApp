//
//  LikesView.swift
//  MucisApp
//
//  Created by Vladick  on 11/02/2026.
//

import SwiftUI

struct LikesView<ViewModel: LikesViewModelProtocol>: View {
    @StateObject var viewModel: ViewModel
    @EnvironmentObject private var player: PlayerService
    
    @State private var isPlayerPresented = false
    
    init(viewModel: ViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    var body: some View {
        VStack(spacing: 4) {
            header
            List(viewModel.likedSongs) { song in
                SongRowView(song: song, isLiked: viewModel.isLiked(song: song), onLikeTap:{ viewModel.toggleLike(song: song)}, 
                            onRowTap: {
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
                }, currentSong: player.currentSong , isPlaying: player.isPlaying)
            } .listStyle(.plain)
            .accessibilityIdentifier("library_list")
            .onAppear {
                viewModel.refresh()
            }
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
    }
}

#Preview {
    let persistenceController = PersistenceController(inMemory: true)
    let likedSongsStore = CoreDataLikedSongsStore(context: persistenceController.container.viewContext)
    let repository = ITunesSongRepository(service: ITunesService(), likedSongsStore: likedSongsStore)
    let player = PlayerService()
    return LikesView(viewModel: LikesViewModel(repository: repository, player: player))
        .environmentObject(player)
}


private extension LikesView {
    var header: some View {
        VStack(spacing: 4) {
            Text("Library")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Your liked songs")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal)
        .padding(.top, 12)
        .padding(.bottom, 8)
    }
}

private extension LikesView {
    @ViewBuilder
    var miniPlayer: some View {
        if let currentSong = player.currentSong {
            MiniPlayerView(artist: currentSong.artistName , track: currentSong.trackName, artWorkURL: currentSong.artworkURL(size: 60), isPlaying: player.isPlaying, currentTime: player.currentTime, duration: player.duration, onTap: { isPlayerPresented = true}, onPlayPauseToggle: {player.togglePausePlay()})
        }
    }
}
