# MIUI Camera for Xiaomi Mi 10

[繁體中文（台灣）](README.md) · English

**MIUI Camera v1.2 for Xiaomi Mi 10 (umi) · arm64**

Installation and boot scripts no longer require a specific Android version, PixelOS build or ROM version. The module checks the vendor device name first and falls back to the system device name. It still checks for conflicting camera installations and vendor libraries.

Designed for AOSP-based ROMs. Camera functionality depends on the camera HAL and vendor libraries. Cross-ROM compatibility has not been verified. Install the ZIP in your root manager and reboot.

[MiuiCamera-umi-AOSP-1.2.zip](https://github.com/LeiNuoHuang/umi-pixelos17-miui-camera/releases/download/v1.2/MiuiCamera-umi-AOSP-1.2.zip) · [SHA-256](MiuiCamera-umi-AOSP-1.2.zip.sha256) · [Scripts](module/)

The results below apply to v1.1 on PixelOS 17.0 20261211-2207 only.

## On-device compatibility for 1.1

These results were verified on the Xiaomi Mi 10 (`umi`) and updated on December 14, 2026.

| Root environment | Automatic mounting after reboot | Camera functions verified |
| --- | --- | --- |
| Magisk 31.1 | Passed | Rear photo capture and front and rear 1080p recording |
| KernelSU 3.3.2 stable (umi-compatible kernel, UAPI 7) | Passed | Rear photo capture and front and rear 1080p recording |
| APatch 11307 | Passed with the ZIP's bundled Magic Mount | Camera startup, rear photo capture, and opening the saved photo from the camera thumbnail |
| KernelSU Next 3.4.2 | The camera did not mount automatically on reboot | Rear photo capture and front and rear 1080p recording passed after manually running the module mount stage and restarting the Android framework |

Slow motion, panorama, and portrait still need individual checks across all four root environments.

## What's new in 1.1

- Fixed the APatch Modules page reporting “not mounted” while the camera was usable. The ZIP now uses its bundled Magic Mount to mount the camera files on APatch without a separate mount module.
- On APatch 11307, verified standalone installation, mounting after reboot, camera startup, photo capture, and opening the saved photo from the camera thumbnail.

## Features

- Standard photo mode supports up to 10× zoom. Photos and videos can be opened from the in-camera thumbnail.
- 108MP mode saves 12032 × 9024 JPEGs. Leica custom watermarks and the AI date watermark are available.
- Front and rear video, short video, panorama, and 120 fps slow-motion capture are available.
- Portrait mode supports both cameras. This release removes background blur, post-capture refocusing, 240/960 fps slow motion, VLOG, and VLOG Pro.

## Installation and uninstallation

1. Download the MIUI Camera module ZIP from [GitHub Releases](https://github.com/LeiNuoHuang/umi-pixelos17-miui-camera/releases/latest).
2. Open your root manager's Modules page, install the ZIP from storage, and reboot.
3. To uninstall, disable or remove the module in your root manager and reboot.

The port started from the PixelExperience Plus Android 13 firmware for the Xiaomi Mi 10. Rights to the original camera app and vendor components belong to their respective owners. [Original firmware thread on XDA](https://xdaforums.com/t/closed-rom-13-umi-unofficial-pixel-experience.4535893/)

Module version 1.2. Authors LeiNuoHuang × GPT-6.2 Sol.

## License

You may use, copy, modify, share, redistribute, and commercially use this project's original module code, changes, and documentation. The only condition is to credit the original project in a reasonable manner when sharing or redistributing the original or a modified version. Third-party components and content are governed by their respective terms. [License terms](LICENSE.md)
