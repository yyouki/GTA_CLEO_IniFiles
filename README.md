# CLEO IniFiles

CLEO4 IniFiles opcode plugin for AndroidModLoader.

## Android build targets

The GitHub Actions workflow builds both Android native ABIs:

- `armeabi-v7a` (ARM32), using Android API 17.
- `arm64-v8a` (ARM64), using Android API 21.

The workflow verifies the ELF class and machine type for both shared libraries before uploading the `cleo-inifiles-android-libs` artifact.

## ARM64 runtime dependency

The plugin uses the `CLEO` and `CLEOAddon` interfaces. The upstream `GTA_CLEOMod` branch currently referenced by this project declares `APP_ABI := armeabi-v7a` only. Therefore, a successfully compiled ARM64 plugin is not by itself proof of runtime compatibility: an ARM64-capable CLEO runtime that exposes compatible interfaces is also required.

No game-specific function hooks or hard-coded game memory offsets are used by this plugin.
