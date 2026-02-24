import Foundation

final class UITestingSongRepository: SongRepo {
    private let catalog: [Song] = [
        Song(
            trackId: 1,
            trackName: "Blinding Lights",
            artistName: "The Weeknd",
            artworkUrl100: "https://example.com/artwork1.jpg",
            previewUrl: nil,
            trackTimeMillis: 200_000
        ),
        Song(
            trackId: 2,
            trackName: "Starboy",
            artistName: "The Weeknd",
            artworkUrl100: "https://example.com/artwork2.jpg",
            previewUrl: nil,
            trackTimeMillis: 230_000
        ),
        Song(
            trackId: 3,
            trackName: "Levitating",
            artistName: "Dua Lipa",
            artworkUrl100: "https://example.com/artwork3.jpg",
            previewUrl: nil,
            trackTimeMillis: 203_000
        ),
    ]

    private var likedSongIDs = Set<Int>()

    func searchSong(keyword: String) async throws -> [Song] {
        let term = keyword.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !term.isEmpty else { return [] }

        return catalog.filter { song in
            song.trackName.lowercased().contains(term) ||
            song.artistName.lowercased().contains(term)
        }
    }

    func like(song: Song) {
        likedSongIDs.insert(song.id)
    }

    func unlike(song: Song) {
        likedSongIDs.remove(song.id)
    }

    func isLiked(song: Song) -> Bool {
        likedSongIDs.contains(song.id)
    }

    func fetchLikedSongs() -> [Song] {
        catalog.filter { likedSongIDs.contains($0.id) }
    }
}
