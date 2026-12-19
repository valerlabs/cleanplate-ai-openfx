# CleanPlate AI — Offline Optical Privacy & Auto Face Tracking OpenFX for DaVinci Resolve

> **Official Public Distribution, Checksums, Audit Scripts & Optical Benchmarks Repository**
> (Closed-source native C++17 OpenFX 1.4 binary distributed via GitHub Releases & [cleanplate.valerlabs.com](https://cleanplate.valerlabs.com/). This repository contains **zero proprietary source code**; it hosts verifiable release binaries, SHA-256 checksums, plain-text installation/diagnostic scripts, and offline security audit instructions.)

[![Platform](https://img.shields.io/badge/Platform-Windows%2010%2F11%2064--bit-0E0F11)](#system-requirements)
[![Host](https://img.shields.io/badge/Host-DaVinci%20Resolve%20Free%20%26%20Studio-D4653B)](#key-features)
[![Offline](https://img.shields.io/badge/Network-100%25%20Offline%20(0%20KB%2Fs)-1E3A4C)](./SECURITY_AUDIT.md)
[![Version](https://img.shields.io/badge/Release-v1.2.2-brightgreen)](https://cleanplate.valerlabs.com/)

**English** | **[日本語ガイド (Japanese)](#日本語概要)**

---

## Why CleanPlate AI?

Editors blurring passersby, interview subjects, or license plates in DaVinci Resolve usually hit three walls:
1. **DaVinci Resolve Free has no Magic Mask**, forcing tedious manual Power Window tracking and clip splitting whenever a person exits/re-enters frame.
2. **Magic Mask crashes or VRAM lockups** on Resolve Studio after point updates or on heavy 4K timelines.
3. **Cloud auto-blur tools violate client NDAs** and charge recurring per-minute subscriptions.

CleanPlate AI moves privacy masking into a single **6.05 MB pure C++17 OpenFX 1.4 node** — zero Python, zero Conda, zero 3 GB CUDA toolkit, zero cloud upload.

## Key Features (v1.2.2)

- **Works in DaVinci Resolve Free & Studio**: Drop 1 native OpenFX node on the Color page.
- **Automatic Multi-Face Tracking + Temporal Hold**: Bridges brief occlusions, profile turns, and crowd crossings to prevent single-frame privacy leaks.
- **Manual Mask + Local ZNCC Tracking**: Mask license plates, badges, signage, and screens in the same node.
- **32-bit Float Linear Optical Privacy (5 Presets)**: Eliminates muddy 8-bit sRGB dark-hair halos with YCbCr edge protection and sensor grain matching.
- **100% Offline & Air-Gap Safe (`0 KB/s`)**: Independently verifiable via Wireshark ([SECURITY_AUDIT.md](./SECURITY_AUDIT.md)).
- **Unlimited Free 4K Watermarked Demo**: No signup, no time limit. One-time perpetual commercial license (`$59` / `¥9,800` Early Bird, zero subscription, 14-day unconditional refund).

## Optical Comparison: 32-bit Linear vs Standard 8-bit Gamma Blur

| CleanPlate AI (32-bit Float Linear Optical Bokeh) | Standard 8-bit Gamma Gaussian Blur (Dark-Hair Halo) |
| :---: | :---: |
| ![CleanPlate 32-bit Linear](./assets/privacy_bokeh_crop.webp) | ![Legacy 8-bit Halo](./assets/privacy_legacy_crop.webp) |

## Download Free 4K Demo (v1.2.2 — Windows 10/11 64-bit Only)

> **Platform note:** v1.2.2 is currently **Windows 10/11 (64-bit, AVX2 CPU) only**. macOS Apple Silicon support is on our roadmap.

| Package | Size | Official Mirror | SHA-256 |
| :--- | :---: | :--- | :--- |
| Windows Installer (`.exe`) | `6.05 MB` | [Download .exe](https://cleanplate.valerlabs.com/api/dl?file=exe&pos=gh_readme) (also attached in GitHub Releases) | `25f69e2744d631d5ea028899a6d81d4bcedb1f8d0a0e8c8b0f75f31c58c55ff0` |
| Portable Auditable OFX (`.zip`) | `8.85 MB` | [Download .zip](https://cleanplate.valerlabs.com/api/dl?file=zip&pos=gh_readme) (also attached in GitHub Releases) | `1546df41bb25ec50259fbbe259f0b068c07aae147b1972f71929aca23f9357f3` |

### Install via Scoop (Windows)

```powershell
scoop bucket add valerlabs https://github.com/valerlabs/scoop-bucket
scoop install valerlabs/cleanplate-ai
```

See [`CHECKSUMS.sha256`](./CHECKSUMS.sha256) and [`SECURITY_AUDIT.md`](./SECURITY_AUDIT.md) for verification instructions, and [`scripts/`](./scripts/) for auditable install/cache-reset scripts.

## Press & Resources

- Official Site: [cleanplate.valerlabs.com](https://cleanplate.valerlabs.com/)
- Magic Mask Crash Fix & Offline Alternative Guide: [cleanplate.valerlabs.com/magic-mask-crash-face-blur](https://cleanplate.valerlabs.com/magic-mask-crash-face-blur)
- Offline Face Blur Comparison: [cleanplate.valerlabs.com/compare-offline-face-blur](https://cleanplate.valerlabs.com/compare-offline-face-blur)
- Featured in **PRONEWS Japan [APP SPOT]** & **Impress Watch Mado no Mori (窓の杜)**
- Support & 14-Day Corporate Evaluation Keys: `support@valerlabs.com`

---

## 日本語概要

**CleanPlate AI v1.2.2** は、DaVinci Resolve 無料版 / Studio 両対応の **6.05 MB 純粋 C++ OpenFX 1.4 プラグイン（Windows 10/11 64-bit 専用）** です。

- **完全オフライン（外部通信 0 KB/s）**：Python / CUDA 不要。未公開映像・街ロケ・モトブログ車載映像の通行人顔ぼかしを 1 ノードで完結。
- **32-bit リニア光学ぼかし 5 種**：黒髪まわりの不自然な黒滲み（ハロー）を抑え、カメラ粒子を再合成。
- **ナンバープレート・画面対応**：同一ノード内の手動マスク＋ZNCC ローカル追従で処理可能。
- **登録不要・期限なしの 4K 無料 DEMO 版**：[インストーラー (.exe, 6.05 MB)](https://cleanplate.valerlabs.com/api/dl?file=exe&pos=gh_jp) / [監査用ポータブル ZIP (8.85 MB)](https://cleanplate.valerlabs.com/api/dl?file=zip&pos=gh_jp)。製品版は早割 `¥9,800` 買い切り（月額課金なし・14 日間無条件返金保証）。
- 日本語公式サイト：[cleanplate.valerlabs.com/?lang=ja](https://cleanplate.valerlabs.com/?lang=ja) ｜ 技術記事：[zenn.dev/valerlabs](https://zenn.dev/valerlabs)
