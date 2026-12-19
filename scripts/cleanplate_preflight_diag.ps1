# CleanPlate AI v1.2.1 — Zero-Dependency Win64 Preflight Diagnostic
$ErrorActionPreference = 'SilentlyContinue'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$report = [ordered]@{
  product = "CleanPlate AI v1.2.1 (Native C++17 Standalone OpenFX)"
  timestamp_utc = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")
  pass_all = $true
  checks = [ordered]@{}
}

# 1. Windows 64-bit OS
$is64 = [Environment]::Is64BitOperatingSystem
$report.checks.win64_os = @{ ok = $is64; detail = [System.Environment]::OSVersion.VersionString }
if (-not $is64) { $report.pass_all = $false }

# 2. Installed OFX Binary
$ofx = "C:\Program Files\Common Files\OFX\Plugins\CleanPlateAI.ofx.bundle\Contents\Win64\CleanPlateAI.ofx"
$ofxOk = Test-Path $ofx
$report.checks.ofx_plugin = @{ ok = $ofxOk; bytes = $(if ($ofxOk) { (Get-Item $ofx).Length } else { 0 }) }
if (-not $ofxOk) { $report.pass_all = $false }

# 3. Standalone Sidecar Binary (No Python / No CUDA / No specific GPU required)
$sc = "C:\ProgramData\ValerLabs\CleanPlateAI\bin\CleanPlateSidecar.exe"
$scOk = Test-Path $sc
$report.checks.sidecar_exe = @{ ok = $scOk; bytes = $(if ($scOk) { (Get-Item $sc).Length } else { 0 }) }
if (-not $scOk) { $report.pass_all = $false }

# 4. Offline YuNet Model Pair
$m1 = "C:\ProgramData\ValerLabs\CleanPlateAI\models\face_detection_yunet_2023mar.ncnn.param"
$m2 = "C:\ProgramData\ValerLabs\CleanPlateAI\models\face_detection_yunet_2023mar.ncnn.bin"
$mOk = (Test-Path $m1) -and (Test-Path $m2)
$report.checks.offline_models = @{ ok = $mOk }
if (-not $mOk) { $report.pass_all = $false }

# 5. DaVinci Resolve Installation (informational)
$resExe = "C:\Program Files\Blackmagic Design\DaVinci Resolve\Resolve.exe"
$report.checks.davinci_resolve_detected = @{ ok = (Test-Path $resExe); path = $resExe }

$report | ConvertTo-Json -Depth 4
if (-not $report.pass_all) { exit 2 }
exit 0
