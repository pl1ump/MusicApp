import CoreData
import Foundation

final class PersistenceController {
    static let shared = PersistenceController()

    let container: NSPersistentContainer

    init(inMemory: Bool = false) {
        let model = Self.makeManagedObjectModel()
        container = NSPersistentContainer(name: "LikesModel", managedObjectModel: model)

        if inMemory {
            container.persistentStoreDescriptions.first?.url = URL(fileURLWithPath: "/dev/null")
        }

        container.loadPersistentStores { _, error in
            if let error {
                fatalError("Failed to load Core Data store: \(error)")
            }
        }

        container.viewContext.automaticallyMergesChangesFromParent = true
        container.viewContext.mergePolicy = NSMergeByPropertyObjectTrumpMergePolicy
    }

    private static func makeManagedObjectModel() -> NSManagedObjectModel {
        let model = NSManagedObjectModel()

        let likedSong = NSEntityDescription()
        likedSong.name = "LikedSongEntity"
        likedSong.managedObjectClassName = NSStringFromClass(LikedSongEntity.self)

        let trackId = NSAttributeDescription()
        trackId.name = "trackId"
        trackId.attributeType = .integer64AttributeType
        trackId.isOptional = false

        let trackName = NSAttributeDescription()
        trackName.name = "trackName"
        trackName.attributeType = .stringAttributeType
        trackName.isOptional = false

        let artistName = NSAttributeDescription()
        artistName.name = "artistName"
        artistName.attributeType = .stringAttributeType
        artistName.isOptional = false

        let artworkUrl100 = NSAttributeDescription()
        artworkUrl100.name = "artworkUrl100"
        artworkUrl100.attributeType = .stringAttributeType
        artworkUrl100.isOptional = true

        let previewUrl = NSAttributeDescription()
        previewUrl.name = "previewUrl"
        previewUrl.attributeType = .stringAttributeType
        previewUrl.isOptional = true

        let trackTimeMillis = NSAttributeDescription()
        trackTimeMillis.name = "trackTimeMillis"
        trackTimeMillis.attributeType = .integer64AttributeType
        trackTimeMillis.isOptional = false

        likedSong.properties = [trackId, trackName, artistName, artworkUrl100, previewUrl, trackTimeMillis]
        likedSong.uniquenessConstraints = [["trackId"]]

        model.entities = [likedSong]
        return model
    }
}
