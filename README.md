# Future

**iOS App** – Futuristic Start Screen

A native SwiftUI iOS app with a dark space-themed start screen.

## Project Structure

```
Future.xcodeproj/
Future/
├── FutureApp.swift
├── ContentView.swift
└── Assets.xcassets/
codemagic.yaml
```

## Build with Codemagic

1. Go to [codemagic.io](https://codemagic.io)
2. Connect this repository
3. Start a build using the `ios-workflow`

The build is configured to produce an **unsigned** `.ipa` that you can later sign with tools like Sideloadly, AltStore, or TrollStore.

> Note: Automated builds without proper signing certificates often fail or produce unsigned IPAs. You may still need to sign it yourself.

## Current Features

- Dark gradient background with stars
- Glowing **FUTURE** title
- "IPA APP" tagline
- Animated Enter button

## Bundle Identifier

`com.notamnesia.future`

You can change this later if needed.
