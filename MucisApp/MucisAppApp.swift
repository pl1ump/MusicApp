//
//  MucisAppApp.swift
//  MucisApp
//
//  Created by Vladick  on 24/01/2026.
//

import SwiftUI

@main
struct MucisAppApp: App {
    @StateObject private var player = PlayerService()
    private let repository: SongRepo
    
    init() {
        if ProcessInfo.processInfo.arguments.contains("UI_TESTING") {
            repository = UITestingSongRepository()
        } else {
            let persistenceController = PersistenceController.shared
            let likedSongsStore = CoreDataLikedSongsStore(context: persistenceController.container.viewContext)
            repository = ITunesSongRepository(service: ITunesService(), likedSongsStore: likedSongsStore)
        }
    }

    var body: some Scene {
        WindowGroup {
            RootView(repository: repository)
                .environmentObject(player)
        }
    }
}
