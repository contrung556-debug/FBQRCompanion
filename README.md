# FBQR Companion

Independent iOS companion app built with SwiftUI. It works only with content the user explicitly enters, imports, or shares.

## Build with GitHub Actions
Every push to `main` runs the **iOS Simulator Build** workflow. The workflow generates the Xcode project with XcodeGen, builds for the iOS Simulator, and uploads the `.app` as an artifact.

This is a simulator build, not an installable signed IPA. Device distribution requires an Apple signing certificate and provisioning profile configured securely in GitHub Actions secrets.

## Current starter features
- SwiftUI dashboard and OLED/dark appearance toggle
- Text workspace and on-device Vietnamese speech synthesis
- Manual friend-candidate list ranked by mutual-friend count
- Native iOS contact picker; only selected contact names are imported

## Platform limitations
A standalone iOS app cannot inject into or modify the official Facebook app, remove Facebook's in-app ads, secretly view Stories, extract private media, or automatically like/comment/send friend requests. The friend list is a user-managed shortlist; mutual-friend counts must be entered manually.

## Local build
Install Xcode and XcodeGen, then run:
```sh
xcodegen generate
xcodebuild -project FBQRCompanion.xcodeproj -scheme FBQRCompanion -sdk iphonesimulator -configuration Debug -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO build
```
