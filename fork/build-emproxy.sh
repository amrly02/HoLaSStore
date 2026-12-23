#!/bin/bash
# Tests the patched tunnel server and builds EMProxy.xcframework for iOS devices.
# Usage: fork/build-emproxy.sh <output directory>
set -euo pipefail

EM_PROXY_COMMIT=6e117e140ca7cff4ff106bdefa18147552a0e592 # v0.9.3
FORK_DIR="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$1"
OUTPUT="$(cd "$1" && pwd)/EMProxy.xcframework"
WORK="$(mktemp -d)"

git clone --quiet https://github.com/SideStore/em_proxy.git "$WORK"
cd "$WORK"
git checkout --quiet "$EM_PROXY_COMMIT"
git apply "$FORK_DIR/patches/em_proxy-rebind.patch"

cargo test --locked --test test_rebind

rustup target add aarch64-apple-ios
BINDGEN_EXTRA_CLANG_ARGS="--sysroot=$(xcrun --sdk iphoneos --show-sdk-path)" \
    IPHONEOS_DEPLOYMENT_TARGET=15.0 \
    cargo build --locked --release --target aarch64-apple-ios

rm -rf "$OUTPUT"
xcodebuild -create-xcframework \
    -library target/aarch64-apple-ios/release/libem_proxy.a -headers include \
    -output "$OUTPUT"
