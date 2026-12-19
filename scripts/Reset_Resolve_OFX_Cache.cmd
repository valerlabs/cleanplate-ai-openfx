@echo off
setlocal
echo ========================================================================
echo  CleanPlate AI - DaVinci Resolve OpenFX Cache Reset (OFXPluginCacheV2)
echo ========================================================================
echo.

tasklist /FI "IMAGENAME eq Resolve.exe" 2>nul | find /I "Resolve.exe" >nul
if %errorlevel% equ 0 (
  echo [ERROR] Please close DaVinci Resolve completely before resetting OFX cache.
  pause
  exit /b 1
)

set "CACHE=%APPDATA%\Blackmagic Design\DaVinci Resolve\Support\OFXPluginCacheV2.xml"
if exist "%CACHE%" (
  if exist "%CACHE%.old" del /F /Q "%CACHE%.old" >nul 2>&1
  ren "%CACHE%" "OFXPluginCacheV2.xml.old"
  echo [OK] Renamed OFXPluginCacheV2.xml to OFXPluginCacheV2.xml.old
  echo      DaVinci Resolve will rebuild its OpenFX plugin cache on next launch.
) else (
  echo [INFO] Cache file not found at:
  echo        %CACHE%
  echo        Resolve will scan OpenFX plugins automatically on next launch.
)
pause