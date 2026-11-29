#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
ANDROID_DIR="$ROOT/android"

if [[ -z "${ANDROID_HOME:-${ANDROID_SDK_ROOT:-}}" ]]; then
  echo "ERROR: Set ANDROID_HOME or ANDROID_SDK_ROOT to an installed Android SDK." >&2
  exit 1
fi
SDK="${ANDROID_HOME:-$ANDROID_SDK_ROOT}"
export ANDROID_HOME="$SDK"
export ANDROID_SDK_ROOT="$SDK"

if ! command -v sdkmanager >/dev/null 2>&1; then
  if [[ -x "$SDK/cmdline-tools/latest/bin/sdkmanager" ]]; then
    export PATH="$SDK/cmdline-tools/latest/bin:$PATH"
  else
    echo "ERROR: sdkmanager not found. Install Android SDK Command-line Tools." >&2
    exit 1
  fi
fi

yes | sdkmanager --licenses >/dev/null || true
sdkmanager \
  "platform-tools" \
  "platforms;android-35" \
  "build-tools;35.0.0" \
  "ndk;27.2.12479018" \
  "cmake;3.31.1"

# Fetches ReXGlue v0.10.0, applies the Android patches, and fetches libadrenotools.
bash "$ROOT/android_sdk.sh" "$ANDROID_DIR/sdk/rexglue-sdk"

cd "$ANDROID_DIR"
./gradlew --no-daemon assembleDebug \
  -PrexName=sonicgenerations \
  -PrexTitle="Sonic Generations" \
  -PrexTitleId=53450848 \
  -PrexPortDir="$ROOT/port" \
  -PrexSdkDir="$ANDROID_DIR/sdk/rexglue-sdk"

APK="$ANDROID_DIR/app/build/outputs/apk/debug/app-debug.apk"
if [[ -f "$APK" ]]; then
  echo
  echo "SUCCESS: $APK"
else
  echo "Build command finished, but expected APK was not found." >&2
  exit 2
fi
