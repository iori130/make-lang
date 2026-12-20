# install.ps1 - MAKE 1.0.0 Installer
$ErrorActionPreference = "Stop"
$Version = "1.0.0"
$ReleaseBaseUrl = "https://github.com" + "/iori130/make-lang/releases/download/v$Version"

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "  MAKE $Version Programming Language Installer" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

$InstallDir = "$env:USERPROFILE\.maker\bin"
$PkgDir = "$env:USERPROFILE\.maker\packages"

Write-Host "[1/4] Creating directories..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
New-Item -ItemType Directory -Force -Path $PkgDir | Out-Null

Write-Host "[2/4] Installing mk.exe and MAKE.exe..." -ForegroundColor Yellow
foreach ($exe in @("mk.exe", "MAKE.exe")) {
    if (Test-Path ".\$exe") {
        Copy-Item ".\$exe" -Destination "$InstallDir\$exe" -Force
        Write-Host "  -> Copied local $exe" -ForegroundColor Gray
    } else {
        Write-Host "  -> Downloading $exe from GitHub Releases..." -ForegroundColor Gray
        Invoke-WebRequest -Uri "$ReleaseBaseUrl/$exe" -OutFile "$InstallDir\$exe"
    }
}

Write-Host "[3/4] Setting up PATH environment variable..." -ForegroundColor Yellow
$CurrentPath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($CurrentPath -notlike "*$InstallDir*") {
    $NewPath = if ($CurrentPath) { "$CurrentPath;$InstallDir" } else { $InstallDir }
    [Environment]::SetEnvironmentVariable("Path", $NewPath, "User")
}
if ($env:Path -notlike "*$InstallDir*") {
    $env:Path += ";$InstallDir"
}

Write-Host "[4/4] Verifying installation..." -ForegroundColor Yellow
& "$InstallDir\mk.exe" --version

Write-Host ""
Write-Host "[OK] MAKE $Version installation complete!" -ForegroundColor Green
Write-Host "Tip: Run 'mk install pen' or 'MAKE install timer' to add packages." -ForegroundColor Cyan
