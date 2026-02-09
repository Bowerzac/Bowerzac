import SwiftUI

struct FolderDetailView: View {
    let folder: Folder

    var body: some View {
        List {
            Section("Capture") {
                HStack(spacing: 12) {
                    CaptureButton(title: "Photo", systemImage: "camera", tint: .blue)
                    CaptureButton(title: "Video", systemImage: "video", tint: .orange)
                }
            }

            Section("Media") {
                if folder.items.isEmpty {
                    ContentUnavailableView("No media yet", systemImage: "photo")
                } else {
                    ForEach(folder.items) { item in
                        HStack {
                            Image(systemName: item.type == .photo ? "photo" : "video")
                                .foregroundStyle(item.type == .photo ? .blue : .orange)
                            VStack(alignment: .leading) {
                                Text(item.name)
                                Text(item.createdAt.formatted(date: .abbreviated, time: .shortened))
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
        }
        .navigationTitle(folder.name)
    }
}

private struct CaptureButton: View {
    let title: String
    let systemImage: String
    let tint: Color

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: systemImage)
                .font(.title2)
            Text(title)
                .font(.subheadline)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
        .foregroundStyle(tint)
    }
}

#Preview {
    FolderDetailView(folder: FolderStore().folders[0])
}
