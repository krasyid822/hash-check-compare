<#
.SYNOPSIS
    Menghitung MD5 hash dari file dan membandingkannya dengan nilai yang diinput.

.DESCRIPTION
    Script ini akan menghitung MD5 checksum dari file yang dipilih,
    kemudian membandingkannya dengan nilai hash yang diinputkan.
    Hasil perbandingan akan ditampilkan dengan indikasi MATCH atau MISMATCH.

.PARAMETER FilePath
    (Opsional) Path lengkap ke file yang akan dihitung MD5 hash-nya.
    Jika tidak diberikan, akan muncul dialog untuk memilih file.

.PARAMETER ExpectedHash
    (Opsional) Hash MD5 yang diharapkan untuk dibandingkan.
    Jika tidak diberikan, script akan meminta input secara interaktif.

.EXAMPLE
    .\Compare-MD5.ps1
    Membuka dialog file picker dan meminta input hash.

.EXAMPLE
    .\Compare-MD5.ps1 "C:\path\to\file" "d41d8cd98f00b204e9800998ecf8427e"
    Membandingkan langsung tanpa input interaktif.
#>

param(
    [Parameter(Mandatory=$false, Position=0)]
    [string]$FilePath,
    
    [Parameter(Mandatory=$false, Position=1)]
    [string]$ExpectedHash
)

function Clean-HashString {
    param([string]$hash)
    $cleaned = $hash -replace '\s+', ''
    $cleaned = $cleaned -replace '[^a-fA-F0-9]', ''
    return $cleaned.ToLower()
}

$ColorMatch = "Green"
$ColorMismatch = "Red"
$ColorInfo = "Cyan"
$ColorWarning = "Yellow"

Write-Host "`n========================================" -ForegroundColor $ColorInfo
Write-Host "  MD5 Hash Checker & Comparator" -ForegroundColor $ColorInfo
Write-Host "========================================`n" -ForegroundColor $ColorInfo

# Jika FilePath tidak diberikan, buka dialog untuk memilih file
if ([string]::IsNullOrWhiteSpace($FilePath)) {
    Write-Host "Membuka dialog untuk memilih file..." -ForegroundColor $ColorInfo
    Add-Type -AssemblyName System.Windows.Forms
    $ofd = New-Object System.Windows.Forms.OpenFileDialog
    $ofd.Title = "Pilih File untuk Cek MD5"
    $ofd.Filter = "All Files (*.*)|*.*"
    $ofd.InitialDirectory = [Environment]::GetFolderPath('Desktop')
    $res = $ofd.ShowDialog()
    if ($res -eq [System.Windows.Forms.DialogResult]::OK) {
        $FilePath = $ofd.FileName
    } else {
        Write-Host "Pembatalan oleh user." -ForegroundColor $ColorWarning
        Write-Host "Tekan tombol apapun untuk keluar..." -ForegroundColor $ColorWarning
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        exit 1
    }
}

if (-not (Test-Path -Path $FilePath -PathType Leaf)) {
    Write-Host "ERROR: File tidak ditemukan: $FilePath" -ForegroundColor $ColorMismatch
    Write-Host "Tekan tombol apapun untuk keluar..." -ForegroundColor $ColorWarning
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

$fileInfo = Get-Item -Path $FilePath
Write-Host "File       : $($fileInfo.Name)" -ForegroundColor White
Write-Host "Path       : $($fileInfo.FullName)" -ForegroundColor White
Write-Host "Size       : $([math]::Round($fileInfo.Length / 1MB, 2)) MB`n" -ForegroundColor White

# Hitung MD5
Write-Host "Menghitung MD5 hash..." -ForegroundColor $ColorInfo
try {
    $hashObj = Get-FileHash -Path $FilePath -Algorithm MD5
    $calculatedHash = $hashObj.Hash
    Write-Host "Calculated : $calculatedHash" -ForegroundColor White
} catch {
    Write-Host "ERROR: Gagal menghitung hash - $($_.Exception.Message)" -ForegroundColor $ColorMismatch
    Write-Host "Tekan tombol apapun untuk keluar..." -ForegroundColor $ColorWarning
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

# Minta input hash jika tidak diberikan
if ([string]::IsNullOrWhiteSpace($ExpectedHash)) {
    Write-Host "`nPaste hash MD5 yang ingin dibandingkan:" -ForegroundColor $ColorInfo
    $ExpectedHash = Read-Host
    if ([string]::IsNullOrWhiteSpace($ExpectedHash)) {
        Write-Host "ERROR: Hash tidak boleh kosong!" -ForegroundColor $ColorMismatch
        Write-Host "Tekan tombol apapun untuk keluar..." -ForegroundColor $ColorWarning
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        exit 1
    }
}

$expectedClean = Clean-HashString -hash $ExpectedHash
$calculatedClean = Clean-HashString -hash $calculatedHash

Write-Host "Expected   : $expectedClean" -ForegroundColor White

Write-Host "`n========================================" -ForegroundColor $ColorInfo
if ($calculatedClean -eq $expectedClean) {
    Write-Host "  ✓ MATCH - Hash cocok!" -ForegroundColor $ColorMatch
    Write-Host "  File integrity terverifikasi." -ForegroundColor $ColorMatch
    $exitCode = 0
} else {
    Write-Host "  ✗ MISMATCH - Hash tidak cocok!" -ForegroundColor $ColorMismatch
    Write-Host "  File mungkin corrupt atau dimodifikasi." -ForegroundColor $ColorMismatch
    $exitCode = 2
}
Write-Host "========================================`n" -ForegroundColor $ColorInfo

Write-Host "Tekan tombol apapun untuk keluar..." -ForegroundColor $ColorInfo
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

exit $exitCode
