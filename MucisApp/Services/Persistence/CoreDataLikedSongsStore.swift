import CoreData
import Foundation

final class CoreDataLikedSongsStore: LikedSongsStore {
    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
    }

    func fetchLikedSongs() -> [Song] {
        
        let request = NSFetchRequest<LikedSongEntity>(entityName: "LikedSongEntity")
        request.sortDescriptors = [NSSortDescriptor(key: "trackName", ascending: true)]

        do {
            return try context.fetch(request).map(Self.mapToSong)
        } catch {
            print("Core Data fetch failed: \(error)")
            return []
        }
    }

    func like(song: Song) {
        guard !isLiked(trackId: song.trackId) else {
            return
        }

        let entity = LikedSongEntity(context: context)
        entity.trackId = Int64(song.trackId)
        entity.trackName = song.trackName
        entity.artistName = song.artistName
        entity.artworkUrl100 = song.artworkUrl100
        entity.previewUrl = song.previewUrl
        entity.trackTimeMillis = Int64(song.trackTimeMillis)

        saveContext()
    }

    func unlike(trackId: Int) {
        let request = NSFetchRequest<LikedSongEntity>(entityName: "LikedSongEntity")
        request.predicate = NSPredicate(format: "trackId == %d", trackId)

        do {
            let matches = try context.fetch(request)
            matches.forEach(context.delete)
            saveContext()
        } catch {
            print("Core Data delete failed: \(error)")
        }
    }

    func isLiked(trackId: Int) -> Bool {
        let request = NSFetchRequest<NSFetchRequestResult>(entityName: "LikedSongEntity")
        request.predicate = NSPredicate(format: "trackId == %d", trackId)
        request.fetchLimit = 1

        do {
            return try context.count(for: request) > 0
        } catch {
            print("Core Data count failed: \(error)")
            return false
        }
    }

    private func saveContext() {
        guard context.hasChanges else {
            return
        }

        do {
            try context.save()
        } catch {
            context.rollback()
            print("Core Data save failed: \(error)")
        }
    }

    private static func mapToSong(entity: LikedSongEntity) -> Song {
        Song(
            trackId: Int(entity.trackId),
            trackName: entity.trackName,
            artistName: entity.artistName,
            artworkUrl100: entity.artworkUrl100,
            previewUrl: entity.previewUrl,
            trackTimeMillis: Int(entity.trackTimeMillis)
        )
    }
}
