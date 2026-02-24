import XCTest
@testable import MucisApp

final class ITunesSongRepositoryTests: XCTestCase {
    func testSearchSongDelegatesToService() async throws {
        let expected = [Song.preview]
        let service = ITunesServiceMock(searchResult: expected)
        let store = LikedSongsStoreMock()
        let repository = ITunesSongRepository(service: service, likedSongsStore: store)

        let songs = try await repository.searchSong(keyword: "query")

        XCTAssertEqual(songs, expected)
        XCTAssertEqual(service.lastKeyword, "query")
    }

    func testLikeAndUnlikeDelegatesToStore() {
        let service = ITunesServiceMock(searchResult: [])
        let store = LikedSongsStoreMock()
        let repository = ITunesSongRepository(service: service, likedSongsStore: store)

        repository.like(song: .preview)
        XCTAssertEqual(store.likedTrackIDs, [Song.preview.id])

        repository.unlike(song: .preview)
        XCTAssertTrue(store.unlikedTrackIDs.contains(Song.preview.id))
    }

    func testFetchLikedSongsReturnsStoreData() {
        let service = ITunesServiceMock(searchResult: [])
        let store = LikedSongsStoreMock()
        store.fetchResult = [Song.preview]
        let repository = ITunesSongRepository(service: service, likedSongsStore: store)

        let songs = repository.fetchLikedSongs()

        XCTAssertEqual(songs, [Song.preview])
    }
}

private final class ITunesServiceMock: ITunesServiceProtocol {
    var lastKeyword: String?
    private let searchResult: [Song]

    init(searchResult: [Song]) {
        self.searchResult = searchResult
    }

    func searchSongs(keyword: String) async throws -> [Song] {
        lastKeyword = keyword
        return searchResult
    }
}

private final class LikedSongsStoreMock: LikedSongsStore {
    var likedTrackIDs: [Int] = []
    var unlikedTrackIDs: [Int] = []
    var fetchResult: [Song] = []

    func fetchLikedSongs() -> [Song] {
        fetchResult
    }

    func like(song: Song) {
        likedTrackIDs.append(song.id)
    }

    func unlike(trackId: Int) {
        unlikedTrackIDs.append(trackId)
    }

    func isLiked(trackId: Int) -> Bool {
        likedTrackIDs.contains(trackId) && !unlikedTrackIDs.contains(trackId)
    }
}
