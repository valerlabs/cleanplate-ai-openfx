# Security, Offline Zero-Telemetry Verification & Audit Guide

CleanPlate AI v1.2.2 is designed for NDA-bound commercial edits, newsroom footage, and air-gapped Windows workstations. It contains **no network socket client**, **no cloud upload code**, **no Python runtime**, and **no telemetry SDK**.

## 1. Verify Official Binary Checksums (SHA-256)

Run in Windows PowerShell before executing any installer or bundle:

```powershell
Get-FileHash .\CleanPlateAI_Setup_v1.2.2_Win64.exe -Algorithm SHA256
# Expected: 25f69e2744d631d5ea028899a6d81d4bcedb1f8d0a0e8c8b0f75f31c58c55ff0

Get-FileHash .\CleanPlateAI_v1.2.2_Win64_Portable_OFX.zip -Algorithm SHA256
# Expected: 1546df41bb25ec50259fbbe259f0b068c07aae147b1972f71929aca23f9357f3
```

## 2. Independent Zero-Network Verification (Wireshark / Windows Firewall)

1. Disconnect Ethernet / Wi-Fi (or create an outbound Windows Defender Firewall block rule for `Resolve.exe` and `CleanPlateSidecar.exe`).
2. Start a Wireshark capture on your active interface, filtering for DNS or outbound TCP/UDP traffic.
3. Open DaVinci Resolve Free or Studio (Windows 10/11 64-bit), drop **CleanPlate AI** onto a Color page node, and scrub or render a 4K clip with multiple faces.
4. Observed result: **`0 bytes`** transmitted externally; all multi-face tracking, manual ZNCC plate/screen masks, and 32-bit float linear optics run 100% locally on CPU AVX2 + native OpenFX 1.4.

## 3. Portable Auditable Deployment (No Admin Installer Required)

IT security teams that prefer inspecting every script before deployment can audit the plain-text helper scripts in `./scripts/`:
- `scripts/Install_Portable_OFX.cmd` — copies `CleanPlateAI.ofx.bundle` into `C:\Program Files\Common Files\OFX\Plugins\`
- `scripts/Reset_Resolve_OFX_Cache.cmd` — clears DaVinci Resolve OFX plugin scan cache if Resolve skips newly added bundles
- `scripts/cleanplate_preflight_diag.ps1` — checks OS architecture, AVX2 support, and OFX plugin directory permissions

## 4. Note on SmartScreen (Early Independent Release)

As an independent studio release, the v1.2.2 `.exe` installer does not yet carry an EV code-signing certificate; Windows SmartScreen may show a first-run warning. Verify the SHA-256 hash above or deploy the auditable Portable ZIP directly into the standard OpenFX plugins directory.
