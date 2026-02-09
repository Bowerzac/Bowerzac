import SwiftUI

struct NewFolderView: View {
    @EnvironmentObject private var folderStore: FolderStore
    @Environment(\.dismiss) private var dismiss
    @State private var folderName = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Folder name") {
                    TextField("e.g. Stock-1234", text: $folderName)
                        .textInputAutocapitalization(.words)
                }
            }
            .navigationTitle("New Folder")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Create") {
                        folderStore.addFolder(named: folderName)
                        dismiss()
                    }
                    .disabled(folderName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
}

#Preview {
    NewFolderView()
        .environmentObject(FolderStore())
}
