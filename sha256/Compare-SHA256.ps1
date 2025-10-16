<#
.SYNOPSIS
    Menghitung SHA256 hash dari file dan membandingkannya dengan nilai di clipboard.

.DESCRIPTION
    Script ini akan menghitung SHA256 checksum dari file yang dipilih,
    kemudian membandingkannya dengan nilai hash yang ada di clipboard.
    Hasil perbandingan akan ditampilkan dengan indikasi MATCH atau MISMATCH.

.PARAMETER FilePath
    (Opsional) Path lengkap ke file yang akan dihitung SHA256 hash-nya.
    Jika tidak diberikan, akan muncul dialog untuk memilih file.

.PARAMETER ExpectedHash
    (Opsional) Hash SHA256 yang diharapkan untuk dibandingkan.
    Jika tidak diberikan, script akan meminta input secara interaktif.

.EXAMPLE
    .\Compare-SHA256.ps1
    Membuka dialog file picker dan meminta input hash.
    
.EXAMPLE
    .\Compare-SHA256.ps1 -FilePath "C:\Downloads\file.zip"
    Script akan meminta input hash secara interaktif.
    
.EXAMPLE
    .\Compare-SHA256.ps1 "C:\Downloads\file.zip" "a4b5c6d7e8f9..."
    Membandingkan dengan hash yang diberikan sebagai parameter.
#>

param(
    [Parameter(Mandatory=$false, Position=0)]
    [string]$FilePath,
    
    [Parameter(Mandatory=$false, Position=1)]
    [string]$ExpectedHash
)

# Fungsi untuk membersihkan dan normalisasi hash string
function Clean-HashString {
    param([string]$hash)
    
    # Hapus whitespace, newline, dan karakter non-alphanumeric kecuali hyphen
    $cleaned = $hash -replace '\s+', ''
    $cleaned = $cleaned -replace '[^a-fA-F0-9-]', ''
    $cleaned = $cleaned -replace '-', ''
    
    return $cleaned.ToUpper()
}

# Warna untuk output
$ColorMatch = "Green"
$ColorMismatch = "Red"
$ColorInfo = "Cyan"
$ColorWarning = "Yellow"

Write-Host "`n========================================" -ForegroundColor $ColorInfo
Write-Host "  SHA256 Hash Checker & Comparator" -ForegroundColor $ColorInfo
Write-Host "========================================`n" -ForegroundColor $ColorInfo

# Jika FilePath tidak diberikan, buka dialog untuk memilih file
if ([string]::IsNullOrWhiteSpace($FilePath)) {
    Write-Host "Membuka dialog untuk memilih file..." -ForegroundColor $ColorInfo
    
    Add-Type -AssemblyName System.Windows.Forms
    $openFileDialog = New-Object System.Windows.Forms.OpenFileDialog
    $openFileDialog.Title = "Pilih File untuk Cek SHA256"
    $openFileDialog.Filter = "All Files (*.*)|*.*"
    $openFileDialog.InitialDirectory = [Environment]::GetFolderPath('Desktop')
    
    $result = $openFileDialog.ShowDialog()
    
    if ($result -eq [System.Windows.Forms.DialogResult]::OK) {
        $FilePath = $openFileDialog.FileName
    } else {
        Write-Host "`nPembatalan oleh user." -ForegroundColor $ColorWarning
        Write-Host "Tekan tombol apapun untuk keluar..." -ForegroundColor $ColorWarning
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        exit 1
    }
}

# Cek apakah file exists
if (-not (Test-Path -Path $FilePath -PathType Leaf)) {
    Write-Host "ERROR: File tidak ditemukan: $FilePath" -ForegroundColor $ColorMismatch
    Write-Host "Tekan tombol apapun untuk keluar..." -ForegroundColor $ColorWarning
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

# Dapatkan informasi file
$fileInfo = Get-Item -Path $FilePath
Write-Host "File       : $($fileInfo.Name)" -ForegroundColor White
Write-Host "Path       : $($fileInfo.FullName)" -ForegroundColor White
Write-Host "Size       : $([math]::Round($fileInfo.Length / 1MB, 2)) MB`n" -ForegroundColor White

# Hitung SHA256 hash
Write-Host "Menghitung SHA256 hash..." -ForegroundColor $ColorInfo
try {
    $hash = Get-FileHash -Path $FilePath -Algorithm SHA256
    $calculatedHash = $hash.Hash
    Write-Host "Calculated : $calculatedHash" -ForegroundColor White
} catch {
    Write-Host "ERROR: Gagal menghitung hash - $($_.Exception.Message)" -ForegroundColor $ColorMismatch
    Write-Host "Tekan tombol apapun untuk keluar..." -ForegroundColor $ColorWarning
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

# Minta input hash untuk dibandingkan (jika tidak diberikan sebagai parameter)
if ([string]::IsNullOrWhiteSpace($ExpectedHash)) {
    Write-Host "`nPaste hash SHA256 yang ingin dibandingkan:" -ForegroundColor $ColorInfo
    $ExpectedHash = Read-Host
    
    if ([string]::IsNullOrWhiteSpace($ExpectedHash)) {
        Write-Host "ERROR: Hash tidak boleh kosong!" -ForegroundColor $ColorMismatch
        Write-Host "Tekan tombol apapun untuk keluar..." -ForegroundColor $ColorWarning
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        exit 1
    }
}

# Bersihkan hash
$clipboardHash = Clean-HashString -hash $ExpectedHash
$calculatedHashClean = Clean-HashString -hash $calculatedHash

Write-Host "Expected   : $clipboardHash" -ForegroundColor White

# Bandingkan hash
Write-Host "`n========================================" -ForegroundColor $ColorInfo
if ($calculatedHashClean -eq $clipboardHash) {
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
