# Technical Design

## Platform
- iOS (Swift, SwiftUI)
- Minimum iOS version: 16+ (for modern camera APIs and share sheet behavior)

## Key Frameworks
- **AVFoundation** for camera capture (photo + video) without automatic Photo Library save.
- **SwiftUI** for UI and navigation.
- **MessageUI** and **UIActivityViewController** for SMS/email sharing.
- **CoreData** (or lightweight SQLite) for metadata and folder structure.

## Storage Strategy (No Photo Gallery Save)
- Store captured media in the app sandbox:
  - `Application Support/Media/<folder-id>/...` for original files.
  - Thumbnails in `Caches/Thumbnails/...` for fast browsing.
- Only export to Photos when a user explicitly chooses “Save to Photos.”

## Data Model (Suggested)
### Folder
- `id` (UUID)
- `name` (String)
- `createdAt` (Date)

### MediaItem
- `id` (UUID)
- `folderId` (UUID)
- `type` (`photo` | `video`)
- `fileURL` (String)
- `thumbnailURL` (String)
- `createdAt` (Date)
- `notes` (String, optional)

## Capture Flow
1. User selects folder.
2. App opens camera preview via `AVCaptureSession`.
3. User captures photo/video.
4. App writes file to sandbox and adds metadata to database.

## Sharing Flow
- Use `UIActivityViewController` with prepared files for quick sharing.
- For SMS: use `MFMessageComposeViewController` with attachments.
- For Email: use `MFMailComposeViewController` with attachments or share links.
- Large videos: consider export preset or background upload to a share link service later.

## Permissions
- **Camera**: `NSCameraUsageDescription`.
- **Microphone** (for video audio): `NSMicrophoneUsageDescription`.
- Photo Library is optional (only for explicit export).

## Folder Management
- Folders are stored in CoreData.
- Media items reference folder ID.
- Delete folder prompts user to move or delete media.

## Future Enhancements
- Cloud sync (iCloud or custom backend).
- CRM integrations (DealerSocket, VinSolutions).
- VIN scanning to auto-create folder names.
- Android build using Kotlin + Jetpack Compose with parity for capture, storage, and sharing workflows.
