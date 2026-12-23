#!/bin/bash
# Tests the patched tunnel server, and on a Mac can build EMProxy.xcframework for iOS devices.
# Usage: fork/build-emproxy.sh [output directory]   (without a directory it only runs the test)
set -euo pipefail

EM_PROXY_COMMIT=6e117e140ca7cff4ff106bdefa18147552a0e592 # v0.9.3
FORK_DIR="$(cd "$(dirname "$0")" && pwd)"
OUTPUT=""
if [ $# -gt 0 ]; then
    mkdir -p "$1"
    OUTPUT="$(cd "$1" && pwd)/EMProxy.xcframework"
fi
WORK="$(mktemp -d)"

git clone --quiet https://github.com/SideStore/em_proxy.git "$WORK"
cd "$WORK"
git checkout --quiet "$EM_PROXY_COMMIT"
git apply "$FORK_DIR/patches/em_proxy-rebind.patch"

cargo test --locked --test test_rebind

if [ -z "$OUTPUT" ]; then
    exit 0
fi

rustup target add aarch64-apple-ios
BINDGEN_EXTRA_CLANG_ARGS="--sysroot=$(xcrun --sdk iphoneos --show-sdk-path)" \
    IPHONEOS_DEPLOYMENT_TARGET=15.0 \
    cargo build --locked --release --target aarch64-apple-ios

rm -rf "$OUTPUT"
xcodebuild -create-xcframework \
    -library target/aarch64-apple-ios/release/libem_proxy.a -headers include \
    -output "$OUTPUT"
