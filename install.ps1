# INIXA Code Windows Installer (PowerShell)
# Usage: iwr -useb https://raw.githubusercontent.com/keerthan4531-a11y/inixa-inixa-code-releases/main/install.ps1 | iex

$ErrorActionPreference = "Stop"

$DownloadUrl = if ($env:INIXA_DOWNLOAD_URL) {
    $env:INIXA_DOWNLOAD_URL
} else {
    "https://github.com/keerthan4531-a11y/inixa-inixa-code-releases/releases/latest/download/inixa-windows-x64.exe"
}

$InstallDir = if ($env:INIXA_INSTALL_DIR) {
    $env:INIXA_INSTALL_DIR
} else {
    Join-Path $env:USERPROFILE ".inixa\bin"
}
$ExePath = Join-Path $InstallDir "inixa.exe"

Write-Host ""
Write-Host "  INIXA CODE Installer" -ForegroundColor Cyan
Write-Host "  58 Zero-Auth Models | Auto IP Rotation | `$0.00 Forever" -ForegroundColor Magenta
Write-Host ""

if (-not (Test-Path $InstallDir)) {
    New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
}

Write-Host "Downloading inixa.exe..." -ForegroundColor Yellow
Invoke-WebRequest -Uri $DownloadUrl -OutFile $ExePath -UseBasicParsing

# Add to User PATH if not already present
$UserPath = [Environment]::GetEnvironmentVariable("Path", "User")
if ($UserPath -notlike "*$InstallDir*") {
    $NewPath = if ($UserPath) { "$UserPath;$InstallDir" } else { $InstallDir }
    [Environment]::SetEnvironmentVariable("Path", $NewPath, "User")
    $env:Path = "$env:Path;$InstallDir"
    Write-Host "Added $InstallDir to your User PATH." -ForegroundColor Green
}

Write-Host ""
Write-Host "Installed successfully to: $ExePath" -ForegroundColor Green
Write-Host "Open a NEW terminal and run:  inixa" -ForegroundColor Cyan
Write-Host ""
