# Script untuk build Compare-MD5.ps1 ke EXE (ps2exe)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  MD5 Checker - Build to EXE" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Cek ps2exe
$ps2exe = Get-Module -ListAvailable -Name ps2exe
if (-not $ps2exe) {
    Write-Host "ps2exe tidak ditemukan. Menginstall ps2exe..." -ForegroundColor Yellow
    Install-Module -Name ps2exe -Scope CurrentUser -Force -AllowClobber
}

Import-Module ps2exe -ErrorAction SilentlyContinue

$scriptPath = Join-Path $PSScriptRoot "Compare-MD5.ps1"
$exePath = Join-Path $PSScriptRoot "MD5-Checker.exe"
$iconPath = Join-Path $PSScriptRoot "icon.ico"

if (-not (Test-Path $scriptPath)) {
    Write-Host "ERROR: Compare-MD5.ps1 tidak ditemukan!" -ForegroundColor Red
    exit 1
}

if (Test-Path $iconPath) {
    Write-Host "Icon found: $iconPath`n" -ForegroundColor Green
} else {
    $iconPath = $null
}

Write-Host "Building EXE..." -ForegroundColor Yellow
Write-Host "Source : $scriptPath" -ForegroundColor White
Write-Host "Output : $exePath`n" -ForegroundColor White

try {
    if ($iconPath) {
        ps2exe -inputFile $scriptPath -outputFile $exePath -iconFile $iconPath -noConsole:$false
    } else {
        ps2exe -inputFile $scriptPath -outputFile $exePath -noConsole:$false
    }
    Write-Host "Build BERHASIL! Output: $exePath" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Gagal build - $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
