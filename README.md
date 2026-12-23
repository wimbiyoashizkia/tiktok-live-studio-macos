# TikTok LIVE Studio for macOS — Project Foundation

Independent macOS implementation project targeting Apple Silicon (M2, 8 GB RAM).

## Current scope

This first scaffold contains:

- A Rust library compiled as a native Apple Silicon static library.
- A C ABI bridge header for Swift.
- A minimal SwiftUI desktop shell.
- A build script for the Rust core.

The interface is only a foundation. Streaming, capture, encoding, TikTok account integration, chat, gifts, effects, and other studio features are not implemented yet.

## Requirements

- macOS
- Xcode with Command Line Tools
- Rust toolchain (`rustup`)
- Apple Silicon Mac

## Build the Rust core

From the project root:

```bash
chmod +x scripts/build-rust.sh
./scripts/build-rust.sh
```

The static library will be copied to:

`macos/Libraries/libtiktok_live_studio_core.a`

## Create the macOS app target

Create a macOS App project in Xcode named `TikTokLiveStudio`, using SwiftUI.

Add these source files to the app target:

- `macos/App/TikTokLiveStudioApp.swift`
- `macos/App/ContentView.swift`

Then configure the target:

1. Set `Build Settings > Swift Compiler - General > Objective-C Bridging Header` to `macos/Bridge/TikTokLiveStudio-Bridging-Header.h`.
2. Add `macos/Libraries/libtiktok_live_studio_core.a` to `Link Binary With Libraries`.
3. Add `-L$(PROJECT_DIR)/macos/Libraries` to `Library Search Paths`.
4. Add `-ltiktok_live_studio_core` to `Other Linker Flags`.
5. Set `Architectures` to `arm64`.
6. Set the deployment target to a macOS version supported by the chosen Xcode and APIs.

The Rust library must be built before building the Xcode app.

## Important integration note

This scaffold intentionally uses a small C ABI instead of introducing a large bridge dependency at the start. The Rust/Swift boundary should remain narrow and typed as the project grows.

TikTok LIVE access must use supported, authorized integration methods. This project is independent and is not an official TikTok product.
