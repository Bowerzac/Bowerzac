import Foundation

enum MediaType: String, CaseIterable {
    case photo
    case video
}

struct MediaItem: Identifiable, Hashable {
    let id: UUID
    var name: String
    var type: MediaType
    var createdAt: Date
}
