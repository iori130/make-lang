# install.ps1 - MAKE 1.2.0 Installer
param(
    [string]$Version = "1.2.0"
)

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$ReleaseBaseUrl = "https://github.com"

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "  MAKE $Version Programming Language Installer" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

$InstallDir = Join-Path $env:USERPROFILE ".maker\bin"
$PkgDir = Join-Path $env:USERPROFILE ".maker\packages"

Write-Host "[1/4] Creating directories..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
New-Item -ItemType Directory -Force -Path $PkgDir | Out-Null

Write-Host "[2/4] Installing mk.exe and MAKE.exe..." -ForegroundColor Yellow
$OriginalProgress = $ProgressPreference
$ProgressPreference = 'SilentlyContinue'

try {
    foreach ($exe in @("mk.exe", "MAKE.exe")) {
        $DestPath = Join-Path $InstallDir $exe
        if (Test-Path ".\$exe") {
            Copy-Item ".\$exe" -Destination $DestPath -Force
            Write-Host "  -> Copied local $exe" -ForegroundColor Gray
        } else {
            Write-Host "  -> Downloading $exe (v$Version) from GitHub Releases..." -ForegroundColor Gray
            Invoke-WebRequest -Uri "$ReleaseBaseUrl/$exe" -OutFile $DestPath -UseBasicParsing
            Unblock-File -Path $DestPath -ErrorAction SilentlyContinue
        }
    }
} catch {
    Write-Host ""
    Write-Host "[ERROR] Failed to install binaries: $_" -ForegroundColor Red
    Write-Host "Please check your internet connection or verify that v$Version exists." -ForegroundColor Yellow
    exit 1
} finally {
    $ProgressPreference = $OriginalProgress
}

Write-Host "[3/4] Setting up PATH environment variable..." -ForegroundColor Yellow
$CurrentPath = [Environment]::GetEnvironmentVariable("Path", "User")
$PathList = if ($CurrentPath) { $CurrentPath -split ';' | Where-Object { $_ -ne "" } } else { @() }

if ($PathList -notcontains $InstallDir) {
    $NewPath = ($PathList + $InstallDir) -join ';'
    [Environment]::SetEnvironmentVariable("Path", $NewPath, "User")
    Write-Host "  -> Added $InstallDir to User PATH" -ForegroundColor Gray
} else {
    Write-Host "  -> Already in User PATH" -ForegroundColor Gray
}

if (($env:Path -split ';') -notcontains $InstallDir) {
    $env:Path += ";$InstallDir"
}

Write-Host "[4/4] Verifying installation..." -ForegroundColor Yellow
$MkPath = Join-Path $InstallDir "mk.exe"
if (Test-Path $MkPath) {
    & $MkPath --version
} else {
    Write-Host "[ERROR] mk.exe not found after installation." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "[OK] MAKE $Version installation complete!" -ForegroundColor Green
Write-Host "Tip 1: Run 'mk' without arguments to start interactive REPL mode." -ForegroundColor Cyan
Write-Host "Tip 2: Run 'mk install math' or 'mk install pen' to add official packages." -ForegroundColor Cyan
