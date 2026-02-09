import Foundation

final class FolderStore: ObservableObject {
    @Published var folders: [Folder]

    init() {
        self.folders = [
            Folder(
                id: UUID(),
                name: "Stock-1842",
                createdAt: Date().addingTimeInterval(-3600),
                items: [
                    MediaItem(id: UUID(), name: "Front Exterior", type: .photo, createdAt: Date().addingTimeInterval(-3500)),
                    MediaItem(id: UUID(), name: "Interior Overview", type: .photo, createdAt: Date().addingTimeInterval(-3400)),
                    MediaItem(id: UUID(), name: "Walkaround", type: .video, createdAt: Date().addingTimeInterval(-3300))
                ]
            ),
            Folder(
                id: UUID(),
                name: "Customer-Smith",
                createdAt: Date().addingTimeInterval(-7200),
                items: [
                    MediaItem(id: UUID(), name: "SUV Option", type: .photo, createdAt: Date().addingTimeInterval(-7100))
                ]
            )
        ]
    }

    func addFolder(named name: String) {
        let folder = Folder(id: UUID(), name: name, createdAt: Date(), items: [])
        folders.insert(folder, at: 0)
    }
}
