# MIUI Camera for Xiaomi Mi 10

[繁體中文（台灣）](README.md) · English

A port of MIUI Camera for the Xiaomi Mi 10 running PixelOS 17.0. The ZIP includes the camera and the components required by its offline features.

## Compatibility

| Item | Version |
| --- | --- |
| Device | Xiaomi Mi 10, codename `umi` |
| ROM | `PixelOS_umi-17.0-20261211-2207` (Android 17, API 37) |
| Build number | `1797026855` |
| Root manager | Tested on-device only with Magisk. You can try KernelSU, KernelSU Next, APatch, or another module-capable root manager. Compatibility is unverified. The camera requires support for mounting the module's `system` and `vendor` files |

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

Module version 1.0. Authors LeiNuoHuang × GPT-6.2 Sol.

## License

You may use, copy, modify, share, redistribute, and commercially use this project's original module code, changes, and documentation. The only condition is to credit the original project in a reasonable manner when sharing or redistributing the original or a modified version. Third-party components and content are governed by their respective terms. [License terms](LICENSE.md)
