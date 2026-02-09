import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var folderStore: FolderStore
    @State private var isPresentingNewFolder = false

    var body: some View {
        NavigationStack {
            List {
                Section("Folders") {
                    ForEach(folderStore.folders) { folder in
                        NavigationLink(value: folder) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(folder.name)
                                    .font(.headline)
                                Text("\(folder.items.count) items")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Media Vault")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        isPresentingNewFolder = true
                    } label: {
                        Label("New Folder", systemImage: "folder.badge.plus")
                    }
                }
            }
            .navigationDestination(for: Folder.self) { folder in
                FolderDetailView(folder: folder)
            }
            .sheet(isPresented: $isPresentingNewFolder) {
                NewFolderView()
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(FolderStore())
}
