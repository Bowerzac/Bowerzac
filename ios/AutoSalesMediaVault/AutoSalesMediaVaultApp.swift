import SwiftUI

@main
struct AutoSalesMediaVaultApp: App {
    @StateObject private var folderStore = FolderStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(folderStore)
        }
    }
}
