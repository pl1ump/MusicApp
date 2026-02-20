import CoreData
import Foundation

@objc(LikedSongEntity)
final class LikedSongEntity: NSManagedObject {
    @NSManaged var trackId: Int64
    @NSManaged var trackName: String
    @NSManaged var artistName: String
    @NSManaged var artworkUrl100: String?
    @NSManaged var previewUrl: String?
    @NSManaged var trackTimeMillis: Int64
}
