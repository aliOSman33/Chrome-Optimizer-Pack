<#
.SYNOPSIS
    One-Click Chrome Optimizer & Lightweight Extension Pack for Windows
.DESCRIPTION
    Applies official Google Chrome enterprise policies to reduce RAM/CPU usage,
    clears bloated cache directories, and queues lightweight performance extensions.
.USAGE
    irm https://raw.githubusercontent.com/aliOSman33/Chrome-Optimizer-Pack/refs/heads/main/windows/optimize.ps1 | iex
#>

param (
    [switch]$Restore
)

$ErrorActionPreference = "SilentlyContinue"

# Ensure the script runs with Administrator rights (required for HKLM Registry access)
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "[!] Error: Please run PowerShell or CMD as Administrator!" -ForegroundColor Red
    exit 1
}

# Official Google Chrome Registry paths for policies and external extensions
$PolicyPath = "HKLM:\SOFTWARE\Policies\Google\Chrome"
$ExtBase64  = "HKLM:\SOFTWARE\WOW6432Node\Google\Chrome\Extensions"
$ExtBase32  = "HKLM:\SOFTWARE\Google\Chrome\Extensions"

# Chrome Web Store IDs for lightweight performance extensions
$ExtIds = @(
    "ddkjiahejlhfcafbddmgiahcphecmpfh", # uBlock Origin Lite (Blocks heavy ads & trackers with minimal RAM)
    "jhnleheckmknfcgijgkadoemagpecfol"  # Auto Tab Discard (Suspends inactive tabs to free up memory)
)

# Function to restore default settings
function Restore-ChromeDefaults {
    Write-Host "`n[*] Restoring default Google Chrome settings..." -ForegroundColor Yellow
    if (Test-Path $PolicyPath) { Remove-Item -Path $PolicyPath -Recurse -Force }
    foreach ($Id in $ExtIds) {
        if (Test-Path "$ExtBase64\$Id") { Remove-Item -Path "$ExtBase64\$Id" -Recurse -Force }
        if (Test-Path "$ExtBase32\$Id") { Remove-Item -Path "$ExtBase32\$Id" -Recurse -Force }
    }
    Write-Host "[+] All custom policies and extensions removed!" -ForegroundColor Green
    Write-Host "[i] Please restart Google Chrome to apply default settings." -ForegroundColor Cyan
}

# Support direct CLI -Restore flag if provided
if ($Restore) {
    Restore-ChromeDefaults
    exit 0
}

# Interactive Menu
Clear-Host
Write-Host "=================================================" -ForegroundColor DarkCyan
Write-Host "   Chrome Optimizer & Extension Pack (Windows)   " -ForegroundColor Cyan
Write-Host "=================================================" -ForegroundColor DarkCyan
Write-Host " [1] Optimize Chrome (Apply tweaks & extensions)" -ForegroundColor White
Write-Host " [2] Restore Defaults (Remove all changes)" -ForegroundColor White
Write-Host "=================================================" -ForegroundColor DarkCyan

$Mode = Read-Host "Select an option [1/2] (Default: 1)"

if ($Mode -eq "2") {
    Restore-ChromeDefaults
    exit 0
} elseif ($Mode -ne "" -and $Mode -ne "1") {
    Write-Host "[!] Invalid selection. Exiting..." -ForegroundColor Red
    exit 1
}

# Close running Chrome instances so cache files are not locked and policies apply cleanly
Write-Host "`n[*] Closing active Chrome processes..." -ForegroundColor Yellow
Stop-Process -Name "chrome" -Force
Start-Sleep -Seconds 2

# Clear accumulated temporary cache files (Bookmarks, History, Passwords, and Cookies remain untouched)
$CachePaths = @(
    "$env:LOCALAPPDATA\Google\Chrome\User Data\Default\Cache",
    "$env:LOCALAPPDATA\Google\Chrome\User Data\Default\Code Cache",
    "$env:LOCALAPPDATA\Google\Chrome\User Data\Default\GPUCache"
)

foreach ($Path in $CachePaths) {
    if (Test-Path $Path) {
        Remove-Item -Path "$Path\*" -Recurse -Force
    }
}
Write-Host "[+] Cleared old bloat cache files (User data & passwords are safe)." -ForegroundColor Green

# Create the Chrome Policy key if it does not already exist
if (-not (Test-Path $PolicyPath)) {
    New-Item -Path $PolicyPath -Force | Out-Null
}

# Official Google Chrome Enterprise Policies for better performance and privacy
$Policies = @{
    "BackgroundModeEnabled"           = 0 # Prevent Chrome from running background apps after closing
    "HardwareAccelerationModeEnabled" = 1 # Force GPU hardware acceleration for smoother page rendering
    "MetricsReportingEnabled"         = 0 # Disable background usage telemetry and crash reporting
    "NetworkPredictionOptions"        = 2 # Disable aggressive DNS/page prefetching to save CPU & bandwidth
    "HighEfficiencyModeEnabled"       = 1 # Force-enable Chrome's built-in Memory Saver mode
    "PromotionalTabsEnabled"          = 0 # Disable "What's New" promotional tabs after updates
}

foreach ($Key in $Policies.Keys) {
    Set-ItemProperty -Path $PolicyPath -Name $Key -Value $Policies[$Key] -Type DWord
}
Write-Host "[+] Applied official Chrome performance policies." -ForegroundColor Green

# Ask the user whether to queue the recommended performance extensions
Write-Host ""
$Choice = Read-Host "Install lightweight performance extensions (uBlock Origin Lite & Auto Tab Discard)? [Y/n]"

if ($Choice -eq "" -or $Choice -match "^[Yy]$") {
    # Official Chrome Web Store update endpoint
    $Domain    = -join ("clients2", ".", "google", ".", "com")
    $PathPart  = -join ("/service/", "update2/", "crx")
    $UpdateUrl = "https://" + $Domain + $PathPart
    
    # Register extensions for both 64-bit and 32-bit Chrome installations
    foreach ($Base in @($ExtBase64, $ExtBase32)) {
        foreach ($Id in $ExtIds) {
            $Target = "$Base\$Id"
            if (-not (Test-Path $Target)) { New-Item -Path $Target -Force | Out-Null }
            Set-ItemProperty -Path $Target -Name "update_url" -Value $UpdateUrl -Type String
        }
    }
    Write-Host "[+] Extensions queued! Open Chrome, wait 10s, and click 'Enable extension' in the top-right menu." -ForegroundColor Green
} else {
    Write-Host "[i] Skipped extension installation." -ForegroundColor Cyan
}

Write-Host "`n[DONE] Optimization complete! Launch Google Chrome now." -ForegroundColor Green
