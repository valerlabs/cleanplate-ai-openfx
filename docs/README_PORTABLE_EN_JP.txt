CleanPlate AI v1.2.2 — Portable Auditable OpenFX Package (Windows 10/11 64-bit)
================================================================================

[ENGLISH]
Why this Portable ZIP exists:
For air-gapped suites and editors who prefer inspecting every file before running
an .exe installer. Every binary inside matches CleanPlateAI_Setup_v1.2.2_Win64_Demo.exe
byte-for-byte with zero Python/CUDA runtime dependencies and zero network sockets.

Install steps (30 seconds):
1. Right-click this ZIP -> Properties -> check "Unblock" (if shown) -> Apply -> Extract All.
2. Close DaVinci Resolve completely.
3. Inspect Install_Portable_OFX.cmd in Notepad if you wish, then right-click -> "Run as administrator".
4. Launch DaVinci Resolve (Free or Studio 18-21) -> Color page -> OpenFX -> CleanPlate AI.
5. If CleanPlate AI does not appear in Resolve's OpenFX list, close Resolve and double-click
   Reset_Resolve_OFX_Cache.cmd (safely renames OFXPluginCacheV2.xml to .old so Resolve rescans).

Windows 11 Smart App Control (SAC) notice:
On fresh Windows 11 installs with Smart App Control in Enforcement mode, Windows blocks
all unsigned .exe and .ofx binaries at the OS kernel level. Please check Windows Security ->
App & browser control -> Smart App Control. Do NOT disable your antivirus.

--------------------------------------------------------------------------------

[日本語]
ポータブルZIP版について：
.exe インストーラーを実行せず、中身のファイルとコピー先をご自身で確認したい現場・
完全オフライン環境向けの配布パッケージです。同梱バイナリは公式インストーラー版
（CleanPlateAI_Setup_v1.2.2_Win64_Demo.exe）と完全同一です（Python/CUDA不要・通信ゼロ）。

導入手順（30秒）：
1. ZIPファイルを右クリック → プロパティ →「許可する(Unblock)」にチェック → すべて展開。
2. DaVinci Resolve を完全に終了します。
3. Install_Portable_OFX.cmd をメモ帳で中身確認のうえ、右クリック →「管理者として実行」。
4. DaVinci Resolve（無料版 / Studio 18–21）を起動 → カラーページ → OpenFX → CleanPlate AI。
5. 一覧に表示されない場合は、Resolve を終了して Reset_Resolve_OFX_Cache.cmd を実行してください
   （OFXPluginCacheV2.xml を .old に退避し、次回起動時にプラグイン一覧を安全に再スキャンします）。

Windows 11 Smart App Control（SAC）に関するご注意：
新規インストール済みの Windows 11 で Smart App Control が「強制(オン)」になっている場合、
未署名の .exe / .ofx バイナリはOS仕様によりブロックされます。ウイルス対策ソフトを無効化
せず、Windowsセキュリティ内の Smart App Control 設定をご確認ください。

Support / Licensing: support@valerlabs.com | https://cleanplate.valerlabs.com
Visual 3-Minute QuickStart Guide (EN/JP): https://cleanplate.valerlabs.com/guide
