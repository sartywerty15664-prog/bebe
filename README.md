# Seele Studio — iOS

An independent SwiftUI music-player implementation created as a portfolio engineering project. This is **not an official Seele release** and is not affiliated with the maintainers of Seele Music.

## Current features
- Native SwiftUI interface with a dark, adaptive layout.
- Import local audio files through the iOS document picker.
- Local audio playback using AVFoundation.
- Search by track title and artist.
- Favorites library.
- Mini-player with play/pause, progress seeking, elapsed time and duration.
- GitHub Actions workflow for building on a macOS runner.

## Requirements
- Xcode 15 or newer
- iOS 17.0+
- macOS runner for building the iOS target

## Open the project
Open `SeeleStudio.xcodeproj` in Xcode and run the `SeeleStudio` scheme on an iPhone simulator or connected device.

## Build in CI
The workflow at `.github/workflows/ios-build.yml` builds the project for the iOS Simulator on pushes, pull requests, and manual dispatches.

## Scope and next engineering steps
This version is a working local-library player foundation. It does not yet connect to Seele Music's backend, stream YouTube/SoundCloud content, synchronize accounts, or implement subscriptions. Those integrations require maintainer-approved API contracts and platform-policy review.

## Credits and provenance
The app source in this repository is an original implementation. It does not copy source files from Luma or the Seele Music repository. The project is intended for technical evaluation and portfolio discussion.
