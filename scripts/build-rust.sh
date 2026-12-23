#!/bin/bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT_DIR"

rustup target add aarch64-apple-darwin
cargo build --release --target aarch64-apple-darwin

mkdir -p macos/Libraries
cp target/aarch64-apple-darwin/release/libtiktok_live_studio_core.a macos/Libraries/

printf "Rust core built for Apple Silicon.\n"
printf "Next: add macos/Libraries/libtiktok_live_studio_core.a to the Xcode target.\n"
