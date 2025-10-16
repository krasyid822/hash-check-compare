# Script untuk build Convert-PngToIco.ps1 ke EXE
# Menggunakan ps2exe module

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  PNG to ICO Converter - Build to EXE" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

# Cek apakah ps2exe sudah terinstall
Write-Host "Mengecek ps2exe module..." -ForegroundColor Yellow
$ps2exe = Get-Module -ListAvailable -Name ps2exe

if (-not $ps2exe) {
    Write-Host "ps2exe tidak ditemukan. Menginstall ps2exe..." -ForegroundColor Yellow
    try {
        Install-Module -Name ps2exe -Scope CurrentUser -Force -AllowClobber
        Write-Host "ps2exe berhasil diinstall!`n" -ForegroundColor Green
    } catch {
        Write-Host "ERROR: Gagal menginstall ps2exe - $($_.Exception.Message)" -ForegroundColor Red
        Write-Host "`nSilakan install manual dengan command:" -ForegroundColor Yellow
        Write-Host "Install-Module -Name ps2exe -Scope CurrentUser" -ForegroundColor White
        exit 1
    }
} else {
    Write-Host "ps2exe sudah terinstall.`n" -ForegroundColor Green
}

# Import module
Import-Module ps2exe

# Path files
$scriptPath = Join-Path $PSScriptRoot "Convert-PngToIco.ps1"
$exePath = Join-Path $PSScriptRoot "PngToIco-Converter.exe"
$iconPath = Join-Path $PSScriptRoot "icon.ico"

# Cek apakah script ada
if (-not (Test-Path $scriptPath)) {
    Write-Host "ERROR: Convert-PngToIco.ps1 tidak ditemukan!" -ForegroundColor Red
    exit 1
}


# Cek apakah icon ada
if (Test-Path $iconPath) {
    Write-Host "Icon found: $iconPath`n" -ForegroundColor Green
} else {
    Write-Host "WARNING: Icon tidak ditemukan, build tanpa icon.`n" -ForegroundColor Yellow
    $iconPath = $null
}

# Build ke EXE
Write-Host "Building EXE..." -ForegroundColor Yellow
Write-Host "Source : $scriptPath" -ForegroundColor White
Write-Host "Output : $exePath" -ForegroundColor White
if ($iconPath) {
    Write-Host "Icon   : $iconPath" -ForegroundColor White
}
Write-Host ""

try {
    ps2exe -inputFile $scriptPath `
           -outputFile $exePath `
           -iconFile $iconPath `
           -title "PNG to ICO Converter" `
           -description "Convert PNG images to ICO format" `
           -company "Custom Tool" `
           -product "PNG to ICO Converter" `
           -copyright "2025" `
           -version "1.0.0.0" `
           -noConsole:$false
    
    Write-Host "`n========================================" -ForegroundColor Green
    Write-Host "  Build BERHASIL!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "`nFile EXE tersimpan di:" -ForegroundColor White
    Write-Host "$exePath" -ForegroundColor Cyan
    Write-Host "`nAnda dapat menjalankan:" -ForegroundColor White
    Write-Host "  .\PngToIco-Converter.exe" -ForegroundColor Yellow
    Write-Host "atau double-click file EXE tersebut.`n" -ForegroundColor White
    
} catch {
    Write-Host "`nERROR: Gagal build EXE - $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
