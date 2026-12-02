# Product: Black Screen - Wipe Mode

An iPhone app for physically cleaning the screen. It shows a full black screen and ignores every touch, so you can wipe the display without tapping anything.

## Why

The owner looked for an iPhone app that only shows a black screen and blocks touches for cleaning, and couldn't find a suitable one.

## Core behavior

- Full-screen pure black (#000000). On OLED iPhones, black pixels are off, so smudges are easy to see.
- Every touch is ignored. Taps, swipes and multi-finger gestures do nothing.
- Exit gesture: hold two fingers still for 3 seconds (movement tolerance 20 pt). A moving cloth fails the stillness check. A success haptic plays on exit. The constants live in `ExitGesture` in `BlackScreen/WipeView.swift`.
- On launch, a faint hint explains the exit gesture and fades out after 4 seconds.
- After exiting, a "Wipe mode off" screen offers "Wipe Again" and points to Guided Access. iOS apps can't quit themselves.
- Hide the status bar and the home indicator, defer system edge gestures, and keep the screen awake while the app is active.
- Localized into English (source), Japanese, Simplified Chinese, Traditional Chinese, Korean, Spanish, French and German. The home screen name stays "Black Screen" in every language.

## Platform limits

- An iOS app can only ignore touches inside its own window. It can't block the swipe-up Home gesture, Control Center, Notification Center or the hardware buttons. Deferring system gestures only makes edge swipes need a second swipe.
- iOS Guided Access (Settings > Accessibility > Guided Access) can lock the whole system. The app points users to it for full lockout.

## Scope

Keep the app minimal. Don't add features beyond the core behavior without asking the owner.
