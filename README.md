# Black Screen - Wipe Mode

An iPhone app for cleaning your screen. It shows a pure black screen and ignores every touch, so you can wipe the display without tapping anything.

On OLED iPhones, black pixels are switched off, which makes smudges and dust easy to see.

## Using it

1. Open the app. The screen turns black and ignores taps, swipes and multi-finger gestures.
2. Wipe the screen.
3. To exit, hold two fingers still on the screen for 3 seconds. A wiping cloth keeps moving, so it won't trigger this by accident. The phone vibrates briefly and shows a screen where you can start wiping again.

A short hint about the exit gesture appears for 4 seconds when the app opens.

The app is available in English, Japanese, Simplified Chinese, Traditional Chinese, Korean, Spanish, French and German.

### Blocking system gestures and buttons

An iOS app can only ignore touches inside its own window. The app hides the status bar and home indicator, and makes edge swipes need a second swipe, but iOS still handles the Home gesture, Control Center, Notification Center and the hardware buttons.

To block those too, use Guided Access:

1. Turn it on in Settings > Accessibility > Guided Access.
2. Open Black Screen and triple-click the side button to start Guided Access.
3. When you're done, triple-click again and enter your passcode.

## Building

Requirements: macOS with Xcode 16 or later, and [XcodeGen](https://github.com/yonaskolb/XcodeGen) (`brew install xcodegen`). The app targets iOS 17 and later.

The Xcode project is generated from `project.yml` and isn't checked in.

```sh
xcodegen generate
open BlackScreen.xcodeproj
```

To run on your own device, change `DEVELOPMENT_TEAM` and `PRODUCT_BUNDLE_IDENTIFIER` in `project.yml` to your own team and a bundle ID you own, then run `xcodegen generate` again.

## Project layout

| Path | Contents |
|---|---|
| `project.yml` | XcodeGen spec: targets, build settings and Info.plist keys |
| `BlackScreen/BlackScreenApp.swift` | App entry point. Hides system overlays and keeps the screen awake while the app is active |
| `BlackScreen/WipeView.swift` | The black screen, the touch-absorbing view and the exit gesture |
| `BlackScreen/DoneView.swift` | The screen shown after exiting wipe mode |
| `BlackScreen/Localizable.xcstrings` | Translations |

## Privacy

The app collects no data. It has no network access, analytics or third-party code.

## License

[MIT](LICENSE)
