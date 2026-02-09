# iOS App Prototype

This folder contains a lightweight SwiftUI prototype for the Auto Sales Media Vault app. It focuses on the core flows requested:

- Folder-based organization for customer/vehicle media.
- In-app capture entry points for photos and videos (no Photos app clutter by default).
- A simple navigation flow to manage media per folder.

## Next Steps
- Wire the capture buttons to `AVFoundation` camera sessions and write media into the app sandbox.
- Add a share flow using `UIActivityViewController`, `MFMessageComposeViewController`, and `MFMailComposeViewController`.
- Persist folders and media metadata in Core Data or a lightweight database.

## How to Run
Open the `ios/AutoSalesMediaVault` folder in Xcode and run on an iPhone simulator or device.

## Working in Visual Studio Code
If you prefer VS Code (and already have Swift installed), you can use it for editing while still relying on Xcode for simulator/device runs.

### Recommended VS Code Extensions
- Swift (swiftlang.swift) for syntax highlighting and basic tooling.
- SwiftFormat (vknabel.vscode-swiftformat) if you want on-save formatting.

### Suggested Workflow
1. Open the repo in VS Code.
2. Use VS Code for editing Swift files in `ios/AutoSalesMediaVault`.
3. Open the same folder in Xcode when you need to build/run on a simulator or device.

### Optional Command Line Build (macOS)
If you later add an Xcode project/workspace, you can build from the terminal:
```bash
xcodebuild -scheme AutoSalesMediaVault -destination 'platform=iOS Simulator,name=iPhone 15'
```
