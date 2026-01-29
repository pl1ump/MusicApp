//
//  ContentView.swift
//  MucisApp
//
//  Created by Vladick  on 24/01/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        SearchSongsView(viewModel: SearchSongViewModel(repository: ITunesSongRepository(service: ITunesService())))
    }
}

#Preview {
    ContentView()
}
