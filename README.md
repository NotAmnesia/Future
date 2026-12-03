# Future

**iOS IPA App** – Futuristic Start Screen

A native SwiftUI iOS app with a clean, dark, space-themed start screen.

## Project Structure

```
Future/
├── FutureApp.swift      # App entry point
└── ContentView.swift    # Main start screen
```

## How to build the IPA

1. Open **Xcode** on a Mac
2. Create a new **iOS App** project (SwiftUI + Swift)
3. Name it `Future`
4. Delete the default `ContentView.swift` and `*App.swift` that Xcode creates
5. Copy the two files from the `Future/` folder in this repo into your Xcode project
6. Set your **Team** and **Bundle Identifier** in Signing & Capabilities
7. Select a real device or Generic iOS Device
8. Product → Archive
9. In the Organizer window → Distribute App → Ad Hoc / Development / App Store

This will produce a signed `.ipa` file.

> Note: To install on a physical device you need an Apple Developer account (free or paid).

## Current Features

- Dark gradient background with stars
- Glowing "FUTURE" title
- "IPA APP" tagline
- Animated Enter button

## Next

Tell me what features or screens you want next and I’ll add them!