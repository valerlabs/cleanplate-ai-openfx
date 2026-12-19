@echo off
setlocal
echo ========================================================================
echo  CleanPlate AI v1.2.1 - Auditable Portable OFX Installer (Win64)
echo  100%% Offline Pure C++ - Zero Registry Keys - Zero Cloud Telemetry
echo ========================================================================
echo.

net session >nul 2>&1
if %errorlevel% neq 0 (
  echo [ERROR] Administrator rights are required to copy into:
  echo         C:\Program Files\Common Files\OFX\Plugins
  echo         Right-click Install_Portable_OFX.cmd and choose "Run as administrator".
  pause
  exit /b 1
)

tasklist /FI "IMAGENAME eq Resolve.exe" 2>nul | find /I "Resolve.exe" >nul
if %errorlevel% equ 0 (
  echo [ERROR] DaVinci Resolve is currently running.
  echo         Please close Resolve completely first, then run this script again.
  pause
  exit /b 1
)

set "SRC=%~dp0"
set "OFX_DST=C:\Program Files\Common Files\OFX\Plugins\CleanPlateAI.ofx.bundle"
set "DATA_DST=C:\ProgramData\ValerLabs\CleanPlateAI"

echo [1/3] Clearing Mark-of-the-Web (Zone.Identifier) on extracted files...
powershell -NoProfile -Command "Get-ChildItem -LiteralPath '%SRC%' -Recurse -File | Unblock-File -ErrorAction SilentlyContinue"

echo [2/3] Copying CleanPlateAI.ofx.bundle to %OFX_DST% ...
if not exist "%OFX_DST%\Contents\Win64" mkdir "%OFX_DST%\Contents\Win64"
copy /Y "%SRC%CleanPlateAI.ofx.bundle\Contents\Win64\CleanPlateAI.ofx" "%OFX_DST%\Contents\Win64\CleanPlateAI.ofx" >nul

echo [3/3] Copying offline C++ sidecar & YuNet model to %DATA_DST% ...
xcopy /E /I /Y "%SRC%ValerLabs_Data\*" "%DATA_DST%\" >nul

echo.
echo [OK] CleanPlate AI v1.2.1 installed cleanly!
echo      Launch DaVinci Resolve -> OpenFX -> ResolveFX / Valer Labs -> CleanPlate AI.
echo      If Resolve does not list the plugin, run Reset_Resolve_OFX_Cache.cmd.
pause