Sonic Generations — Android build preparation

This archive contains:
- android/: Android launcher project (ARM64 / Vulkan)
- port/: generated Sonic Generations PPC-to-C++ recompilation sources
- android_sdk.sh: fetches ReXGlue v0.10.0, applies Android patches, and fetches libadrenotools

Build on a Linux PC or WSL2 environment (not on the Galaxy S22 itself):
1. Install JDK 17, Git, Android SDK Command-line Tools, and set ANDROID_HOME.
2. Run: ./build_android_debug.sh
3. The debug APK should be created at:
   android/app/build/outputs/apk/debug/app-debug.apk

The launcher is configured for Xbox 360 Sonic Generations title ID 53450848.
After installing the APK, use its setup screen to import your own Sonic Generations
ISO, default.xex, or extracted game folder.

Important:
- This source archive does not contain the game disc image or default.xex.
- It does not include the ReXGlue SDK checkout or libadrenotools binaries; the
  build script downloads them and applies the included patches.
- An APK has NOT been built or tested by this preparation step.
