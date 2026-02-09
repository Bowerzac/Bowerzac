# Product Requirements

## Problem Statement
Car salespeople need to take high volumes of vehicle photos and videos, but saving everything to the iPhone Photos app clutters personal galleries and makes organization and sharing time-consuming.

## Objectives
1. Capture photos and videos directly in-app without saving to the Photos gallery by default.
2. Organize media into folders (by customer, vehicle, stock number, or deal stage).
3. Share selected media via SMS and email in a few taps.
4. Keep media searchable and easily retrievable.

## Target Users
- Car salespeople and sales managers at dealerships.
- Finance/insurance teams who send follow-up media to customers.

## Core Use Cases
### 1. Capture Media
- User opens app and selects a folder (or creates one).
- User taps **Photo** or **Video** capture.
- Media is stored in the app’s private storage (not Photos).

### 2. Organize Into Folders
- User creates folders with name templates (e.g., `Stock-1234`, `VIN-XXXX`, `Customer-Name`).
- Media is automatically associated to the active folder.
- Bulk move media between folders.

### 3. Share Media
- User selects media and taps **Share**.
- App provides options for **Text** and **Email**.
- Share links or attachments depending on size and channel.

## Functional Requirements
- Capture photos and videos with camera preview and autofocus.
- Store media locally within the app sandbox.
- Folder CRUD (create, rename, delete, move).
- Quick share via SMS and email.
- Basic metadata: capture date/time, folder, optional notes.

## Non-Functional Requirements
- Fast capture (camera opens within 1–2 seconds).
- Offline-first: all core features work without network.
- Security: device-only storage with optional Face ID gate.

## Out of Scope (Initial Release)
- Cloud syncing across devices.
- CRM integrations.
- Automatic inventory feed ingestion.
- Android build (planned for a future release).

## Metrics of Success
- Time-to-share under 30 seconds for a 10-photo set.
- 90% of users report reduced personal photo clutter.
- Repeat weekly usage.

## Future Platform Expansion
- Android support with feature parity for capture, folder organization, and sharing.
