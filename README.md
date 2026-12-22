# 小米 10 MIUI 相機

繁體中文（台灣） · [English](README.en.md)

**小米 10（umi）MIUI 相機 v1.2 正式版 · arm64**

安裝與開機腳本已移除 Android 版本、PixelOS 建置編號及 ROM 版本限制。模組優先讀取 vendor 裝置代號，必要時改讀系統裝置代號，並保留相機套件與 vendor 函式庫衝突檢查。

本模組適用於 AOSP 系 ROM，實際功能取決於相機 HAL 和 vendor 函式庫。尚未完成跨 ROM 實機驗證。請在 Root 管理器安裝 ZIP 後重新啟動。

[MiuiCamera-umi-AOSP-1.2.zip](https://github.com/LeiNuoHuang/umi-pixelos17-miui-camera/releases/download/v1.2/MiuiCamera-umi-AOSP-1.2.zip) · [SHA-256](MiuiCamera-umi-AOSP-1.2.zip.sha256) · [Scripts](module/)

以下實測紀錄僅適用於 PixelOS 17.0 20261211-2207 上的 v1.1。

## 1.1 實機相容性

以下結果在小米 10（`umi`）上驗證，更新於 2026-12-14。

| Root 環境 | 重開後自動掛載 | 已驗證的相機功能 |
| --- | --- | --- |
| Magisk 31.1 | 通過 | 後鏡頭拍照、前後鏡頭 1080p 錄影 |
| KernelSU 3.3.2 正式版（umi 相容核心，UAPI 7） | 通過 | 後鏡頭拍照、前後鏡頭 1080p 錄影 |
| APatch 11307 | 通過，使用 ZIP 內建的 Magic Mount | 啟動相機、後鏡頭拍照、從相機縮圖開啟照片 |
| KernelSU Next 3.4.2 | 重開後相機未自動掛載 | 手動執行模組掛載並重啟 Android 框架後，後鏡頭拍照、前後鏡頭 1080p 錄影通過 |

慢動作、全景和人像尚未在四個 Root 環境逐項驗證。

## 1.1 更新內容

- 修正 APatch 模組頁面在相機已能使用時仍顯示「未掛載」的問題。相機檔案改由 ZIP 內建的 Magic Mount 掛載，無需另外安裝掛載模組。
- 已在 APatch 11307 確認單獨安裝、重開機後掛載、啟動相機、拍照，以及從相機縮圖開啟照片。

## 功能

- 一般拍照支援最高 10× 變焦，照片及影片可從相機內的縮圖開啟。
- 108MP 模式可輸出 12032 × 9024 JPEG，另有徠卡訂製浮水印與 AI 日期浮水印。
- 支援前後鏡頭錄影、短影片、全景及 120 fps 慢動作錄製。
- 人像模式可用前後鏡頭拍照。此版本已移除背景虛化、拍後調焦、240／960 fps 慢動作、VLOG 和 VLOG Pro。

## 安裝與移除

1. 從 [GitHub Releases](https://github.com/LeiNuoHuang/umi-pixelos17-miui-camera/releases/latest) 下載 MIUI 相機模組 ZIP。
2. 在 Root 管理器的模組頁面選擇從本機安裝 ZIP，完成後重新啟動。
3. 如需移除，在 Root 管理器停用或移除模組，然後重新啟動。

移植起點為小米 10 的 PixelExperience Plus Android 13 韌體包。相機與原廠元件的權利屬於各自權利人。[原韌體的 XDA 討論串](https://xdaforums.com/t/closed-rom-13-umi-unofficial-pixel-experience.4535893/)

模組版本 1.2。作者 LeiNuoHuang × GPT-6.2 Sol。

## 授權

本專案自行製作的模組程式、修改與文件，皆可自由使用、重製、修改、分享、再散布及商業使用。唯一條件是在分享或再散布原版或修改版時，以合理方式標明原專案出處。 第三方元件及內容依其各自的授權條款使用。 [授權條款](LICENSE.md)
