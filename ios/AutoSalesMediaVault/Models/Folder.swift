import Foundation

struct Folder: Identifiable, Hashable {
    let id: UUID
    var name: String
    var createdAt: Date
    var items: [MediaItem]
}
