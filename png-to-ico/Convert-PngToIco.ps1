<#
.SYNOPSIS
    Konverter PNG ke ICO dengan GUI file picker.

.DESCRIPTION
    Program ini mengkonversi file PNG ke format ICO (Icon).
    Mendukung berbagai ukuran icon (16x16, 32x32, 48x48, 64x64, 128x128, 256x256).

.PARAMETER InputFile
    (Opsional) Path ke file PNG yang akan dikonversi.
    Jika tidak diberikan, akan muncul dialog untuk memilih file.

.PARAMETER OutputFile
    (Opsional) Path output file ICO.
    Jika tidak diberikan, akan menggunakan nama yang sama dengan input file.

.PARAMETER IconSizes
    (Opsional) Array ukuran icon yang akan dibuat.
    Default: @(16, 32, 48, 256)

.EXAMPLE
    .\Convert-PngToIco.ps1
    Membuka dialog file picker untuk memilih file PNG.
    
.EXAMPLE
    .\Convert-PngToIco.ps1 -InputFile "logo.png"
    Konversi logo.png menjadi logo.ico
    
.EXAMPLE
    .\Convert-PngToIco.ps1 "logo.png" "myicon.ico"
    Konversi logo.png menjadi myicon.ico
#>

param(
    [Parameter(Mandatory=$false, Position=0)]
    [string]$InputFile,
    
    [Parameter(Mandatory=$false, Position=1)]
    [string]$OutputFile,
    
    [Parameter(Mandatory=$false)]
    [int[]]$IconSizes = @(16, 32, 48, 256)
)

# Warna untuk output
$ColorInfo = "Cyan"
$ColorSuccess = "Green"
$ColorWarning = "Yellow"
$ColorError = "Red"

Write-Host "`n========================================" -ForegroundColor $ColorInfo
Write-Host "     PNG to ICO Converter" -ForegroundColor $ColorInfo
Write-Host "========================================`n" -ForegroundColor $ColorInfo

# Fungsi untuk memilih file
function Select-InputFile {
    Add-Type -AssemblyName System.Windows.Forms
    $openFileDialog = New-Object System.Windows.Forms.OpenFileDialog
    $openFileDialog.Title = "Pilih File PNG untuk Dikonversi"
    $openFileDialog.Filter = "PNG Files (*.png)|*.png|All Files (*.*)|*.*"
    $openFileDialog.InitialDirectory = [Environment]::GetFolderPath('Desktop')
    
    $result = $openFileDialog.ShowDialog()
    
    if ($result -eq [System.Windows.Forms.DialogResult]::OK) {
        return $openFileDialog.FileName
    } else {
        Write-Host "Pembatalan oleh user." -ForegroundColor $ColorWarning
        Write-Host "Tekan tombol apapun untuk keluar..." -ForegroundColor $ColorWarning
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        exit 1
    }
}

# Jika InputFile tidak diberikan, buka dialog
if ([string]::IsNullOrWhiteSpace($InputFile)) {
    Write-Host "Membuka dialog untuk memilih file PNG..." -ForegroundColor $ColorInfo
    $InputFile = Select-InputFile
}

# Validasi file input
if (-not (Test-Path -Path $InputFile -PathType Leaf)) {
    Write-Host "ERROR: File tidak ditemukan: $InputFile" -ForegroundColor $ColorError
    Write-Host "Tekan tombol apapun untuk keluar..." -ForegroundColor $ColorWarning
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

# Validasi ekstensi PNG
$inputExt = [System.IO.Path]::GetExtension($InputFile).ToLower()
if ($inputExt -ne ".png") {
    Write-Host "WARNING: File bukan PNG ($inputExt). Akan tetap mencoba konversi..." -ForegroundColor $ColorWarning
}

# Tentukan output file
if ([string]::IsNullOrWhiteSpace($OutputFile)) {
    $inputFileName = [System.IO.Path]::GetFileNameWithoutExtension($InputFile)
    $inputDir = [System.IO.Path]::GetDirectoryName($InputFile)
    $OutputFile = Join-Path $inputDir "$inputFileName.ico"
}

# Tampilkan informasi
$inputFileInfo = Get-Item -Path $InputFile
Write-Host "Input File  : $($inputFileInfo.Name)" -ForegroundColor White
Write-Host "Path        : $($inputFileInfo.FullName)" -ForegroundColor White
Write-Host "Size        : $([math]::Round($inputFileInfo.Length / 1KB, 2)) KB" -ForegroundColor White
Write-Host "Output File : $OutputFile" -ForegroundColor White
Write-Host "Icon Sizes  : $($IconSizes -join 'x, ')x`n" -ForegroundColor White

# Load System.Drawing assembly
Write-Host "Loading image library..." -ForegroundColor $ColorInfo
Add-Type -AssemblyName System.Drawing

# Load gambar
Write-Host "Loading PNG image..." -ForegroundColor $ColorInfo
try {
    $image = [System.Drawing.Image]::FromFile($InputFile)
    Write-Host "Image loaded: $($image.Width)x$($image.Height) pixels`n" -ForegroundColor $ColorSuccess
} catch {
    Write-Host "ERROR: Gagal load image - $($_.Exception.Message)" -ForegroundColor $ColorError
    Write-Host "Tekan tombol apapun untuk keluar..." -ForegroundColor $ColorWarning
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

# Konversi ke ICO
Write-Host "Converting to ICO..." -ForegroundColor $ColorInfo

try {
    # Buat MemoryStream untuk menampung data ICO
    $memoryStream = New-Object System.IO.MemoryStream
    $binaryWriter = New-Object System.IO.BinaryWriter($memoryStream)
    
    # ICO Header
    $binaryWriter.Write([UInt16]0)  # Reserved
    $binaryWriter.Write([UInt16]1)  # Type (1 = ICO)
    $binaryWriter.Write([UInt16]$IconSizes.Count)  # Number of images
    
    # Simpan posisi untuk nanti menulis offset
    $imageDataOffset = 6 + ($IconSizes.Count * 16)
    $imageDataList = @()
    
    # Proses setiap ukuran icon
    foreach ($size in $IconSizes) {
        Write-Host "  Processing ${size}x${size}..." -ForegroundColor $ColorInfo
        
        # Resize image
        $bitmap = New-Object System.Drawing.Bitmap($size, $size)
        $graphics = [System.Drawing.Graphics]::FromImage($bitmap)
        $graphics.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $graphics.DrawImage($image, 0, 0, $size, $size)
        $graphics.Dispose()
        
        # Simpan ke PNG di memory
        $pngStream = New-Object System.IO.MemoryStream
        $bitmap.Save($pngStream, [System.Drawing.Imaging.ImageFormat]::Png)
        $pngData = $pngStream.ToArray()
        $pngStream.Dispose()
        $bitmap.Dispose()
        
        # Simpan data untuk nanti
        $imageDataList += @{
            Size = $size
            Data = $pngData
        }
    }
    
    # Tulis Icon Directory Entries
    foreach ($imageData in $imageDataList) {
        $size = $imageData.Size
        $data = $imageData.Data
        
        # Width dan Height (0 = 256 pixels)
        $sizeValue = if ($size -eq 256) { 0 } else { $size }
        
        $binaryWriter.Write([byte]$sizeValue)  # Width (0 = 256)
        $binaryWriter.Write([byte]$sizeValue)  # Height (0 = 256)
        $binaryWriter.Write([byte]0)   # Color palette
        $binaryWriter.Write([byte]0)   # Reserved
        $binaryWriter.Write([UInt16]1) # Color planes
        $binaryWriter.Write([UInt16]32) # Bits per pixel
        $binaryWriter.Write([UInt32]$data.Length) # Image data size
        $binaryWriter.Write([UInt32]$imageDataOffset) # Image data offset
        
        $imageDataOffset += $data.Length
    }
    
    # Tulis Image Data
    foreach ($imageData in $imageDataList) {
        $binaryWriter.Write($imageData.Data)
    }
    
    # Simpan ke file
    $binaryWriter.Flush()
    $icoBytes = $memoryStream.ToArray()
    [System.IO.File]::WriteAllBytes($OutputFile, $icoBytes)
    
    # Cleanup
    $binaryWriter.Close()
    $memoryStream.Close()
    $image.Dispose()
    
    Write-Host "`n========================================" -ForegroundColor $ColorSuccess
    Write-Host "  ✓ KONVERSI BERHASIL!" -ForegroundColor $ColorSuccess
    Write-Host "========================================" -ForegroundColor $ColorSuccess
    Write-Host "`nFile ICO tersimpan di:" -ForegroundColor White
    Write-Host "$OutputFile" -ForegroundColor $ColorInfo
    
    $outputFileInfo = Get-Item -Path $OutputFile
    Write-Host "`nUkuran file: $([math]::Round($outputFileInfo.Length / 1KB, 2)) KB" -ForegroundColor White
    Write-Host "Icon sizes : $($IconSizes -join 'x, ')x`n" -ForegroundColor White
    
    $exitCode = 0
    
} catch {
    Write-Host "`nERROR: Gagal konversi - $($_.Exception.Message)" -ForegroundColor $ColorError
    Write-Host "$($_.Exception.StackTrace)" -ForegroundColor $ColorError
    $exitCode = 1
}

Write-Host "Tekan tombol apapun untuk keluar..." -ForegroundColor $ColorInfo
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

exit $exitCode
