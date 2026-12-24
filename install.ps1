# install.ps1 - MAKE 1.3.0 Programming Language Installer
param(
    [string]$Version = "latest",
    [string]$Repo = "iori130/make-lang",
    [switch]$NoAssociate
)

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "  MAKE Programming Language Installer" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# 1. 最新バージョンの自動解決（失敗時は 1.3.0 にフォールバック）
if ($Version -eq "latest") {
    try {
        Write-Host "[0/4] Checking latest version from GitHub..." -ForegroundColor Gray
        $LatestRelease = Invoke-RestMethod -Uri "https://github.com" -Headers @{ "User-Agent" = "MAKE-Installer" } -TimeoutSec 10
        $Version = $LatestRelease.tag_name -replace '^v', ''
        Write-Host "  -> Latest version: v$Version" -ForegroundColor Green
    } catch {
        $Version = "1.3.0"
        Write-Host "  -> Using default version: v$Version" -ForegroundColor Yellow
    }
}

$ReleaseBaseUrl = "https://github.com"
$InstallDir = Join-Path $env:USERPROFILE ".maker\bin"
$PkgDir = Join-Path $env:USERPROFILE ".maker\packages"

Write-Host "[1/4] Creating directories..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
New-Item -ItemType Directory -Force -Path $PkgDir | Out-Null

# 実行中のプロセスがあれば上書きエラーを防ぐため終了
$Running = Get-Process -Name "mk", "MAKE" -ErrorAction SilentlyContinue
if ($Running) {
    Write-Host "  -> Stopping running MAKE processes for update..." -ForegroundColor Yellow
    $Running | Stop-Process -Force
    Start-Sleep -Milliseconds 300
}

Write-Host "[2/4] Installing mk.exe and MAKE.exe (v$Version)..." -ForegroundColor Yellow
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

Write-Host "[3/4] Setting up PATH & file associations..." -ForegroundColor Yellow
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

# 管理者権限不要の .mk ファイル関連付け（ダブルクリック実行＆右クリック編集）
if (-not $NoAssociate) {
    $MkPath = Join-Path $InstallDir "mk.exe"
    $IdlePath = Join-Path $InstallDir "MAKE.exe"

    New-Item -Path "HKCU:\Software\Classes\.mk" -Force | Out-Null
    Set-ItemProperty -Path "HKCU:\Software\Classes\.mk" -Name "(Default)" -Value "MAKE.ScriptFile"

    New-Item -Path "HKCU:\Software\Classes\MAKE.ScriptFile" -Force | Out-Null
    Set-ItemProperty -Path "HKCU:\Software\Classes\MAKE.ScriptFile" -Name "(Default)" -Value "MAKE プログラムソースコード"

    New-Item -Path "HKCU:\Software\Classes\MAKE.ScriptFile\DefaultIcon" -Force | Out-Null
    Set-ItemProperty -Path "HKCU:\Software\Classes\MAKE.ScriptFile\DefaultIcon" -Name "(Default)" -Value "$IdlePath,0"

    New-Item -Path "HKCU:\Software\Classes\MAKE.ScriptFile\shell\open" -Force | Out-Null
    Set-ItemProperty -Path "HKCU:\Software\Classes\MAKE.ScriptFile\shell\open" -Name "(Default)" -Value "MAKE で実行(&R)"
    New-Item -Path "HKCU:\Software\Classes\MAKE.ScriptFile\shell\open\command" -Force | Out-Null
    Set-ItemProperty -Path "HKCU:\Software\Classes\MAKE.ScriptFile\shell\open\command" -Name "(Default)" -Value "`"$MkPath`" `"%1`""

    New-Item -Path "HKCU:\Software\Classes\MAKE.ScriptFile\shell\edit" -Force | Out-Null
    Set-ItemProperty -Path "HKCU:\Software\Classes\MAKE.ScriptFile\shell\edit" -Name "(Default)" -Value "MAKE IDLE で編集(&E)"
    New-Item -Path "HKCU:\Software\Classes\MAKE.ScriptFile\shell\edit\command" -Force | Out-Null
    Set-ItemProperty -Path "HKCU:\Software\Classes\MAKE.ScriptFile\shell\edit\command" -Name "(Default)" -Value "`"$IdlePath`" `"%1`""

    Write-Host "  -> Associated .mk files with MAKE" -ForegroundColor Gray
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
Write-Host "Tip 2: Run 'MAKE' to launch the GUI editor (MAKE IDLE)." -ForegroundColor Cyan
Write-Host "Tip 3: Run 'mk install ai' or 'mk install random' to add official packages." -ForegroundColor Cyan
