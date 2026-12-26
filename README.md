# AnimeWave – repaired SwiftUI iOS project

## Project contents
- `AnimeWaveApp.swift`: completed SwiftUI app source. The truncated `FavoritesView` and all referenced reusable views are implemented.
- `project.yml`: XcodeGen project definition for iOS 17 and newer.
- `codemagic.yaml`: Codemagic workflow to compile and package an unsigned IPA.
- `.github/workflows/build-ios.yml`: GitHub Actions workflow to compile and package an unsigned IPA on macOS.

## Build locally on a Mac
1. Install Xcode and XcodeGen (`brew install xcodegen`).
2. From this folder run:
   ```sh
   mkdir -p AnimeWave
   cp AnimeWaveApp.swift AnimeWave/AnimeWaveApp.swift
   xcodegen generate --spec project.yml
   xcodebuild -project AnimeWave.xcodeproj -scheme AnimeWave -configuration Release -sdk iphoneos build
   ```

## Important notes
- The source ZIP supplied for repair contained no image assets, so the app uses designed gradient cover placeholders until matching images are added to the asset catalog.
- The project can be compiled as an unsigned app. Installing on a physical iPhone or distributing through TestFlight/App Store requires an Apple Developer signing certificate, provisioning profile, and matching Team ID/bundle identifier.
- The watch screen is a catalogue/episode UI; no streaming service or video URLs were included in the supplied project.
