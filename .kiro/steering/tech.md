# Tech and identifiers

## App Store / Apple Developer

- App Store name: `Black Screen - Wipe Mode` (uses a hyphen, not an en dash)
- App Store Connect app ID: 6842037823 (https://appstoreconnect.apple.com/apps/6842037823)
- Bundle ID: `me.kairyu.blackscreen` (registered as an explicit App ID)
- Team ID: `7HEYR55QH8`
- SKU: `blackscreen`
- Platform: iOS (iPhone only). Primary language: English (U.S.)
- TestFlight: internal group "Me" with automatic distribution, so every uploaded build reaches the owner's phone.

## Naming

- GitHub repo: `kairyu/blackscreen`
- Xcode project, target and Swift module: `BlackScreen`
- Home screen name (`CFBundleDisplayName`): `Black Screen`
- The owner's bundle IDs follow `me.kairyu.<app>`. Use `me.kairyu.blackscreen.tests` for test targets.

## Stack

- Swift and SwiftUI. Minimum iOS 17. One small UIKit view (`UIViewRepresentable` with a `UILongPressGestureRecognizer`) handles touches and the exit gesture.
- `project.yml` (XcodeGen) is the source of truth. `BlackScreen.xcodeproj` and `BlackScreen/Info.plist` are generated; run `xcodegen generate` after editing `project.yml`.
- Translations live in `BlackScreen/Localizable.xcstrings`.
- Development happens on macOS (Apple Silicon). On the owner's Mac, Xcode is `/Applications/Xcode-27.1.0.app`; set `DEVELOPER_DIR` to its `Contents/Developer` for command-line builds.

## Release

1. Raise `CURRENT_PROJECT_VERSION` in `project.yml` (every upload needs a new build number). Raise `MARKETING_VERSION` for a new App Store version.
2. `xcodegen generate`
3. Archive: `xcodebuild -project BlackScreen.xcodeproj -scheme BlackScreen -configuration Release -destination 'generic/platform=iOS' -archivePath build/BlackScreen.xcarchive -allowProvisioningUpdates archive`
4. Upload: `xcodebuild -exportArchive -archivePath build/BlackScreen.xcarchive -exportOptionsPlist ExportOptions.plist -exportPath build/export -allowProvisioningUpdates`. `ExportOptions.plist` uses method `app-store-connect`, destination `upload`, team `7HEYR55QH8`, automatic signing.
