# PNG to ICO Converter

Program PowerShell untuk mengkonversi file PNG ke format ICO (Icon).

**✨ Tersedia dalam format EXE!** Double-click untuk menjalankan dengan GUI.

## Fitur

- ✅ **File picker GUI** - Pilih file PNG dengan Windows Explorer dialog
- ✅ Konversi PNG ke ICO dengan berbagai ukuran
- ✅ Multi-size icon support (16x16, 32x32, 48x48, 256x256)
- ✅ High-quality image resampling
- ✅ Output berwarna untuk kemudahan membaca
- ✅ Auto-generate nama output file
- ✅ Validasi file dan error handling
- ✅ **Versi EXE** - Double-click untuk menjalankan

## Download & Build

### Menggunakan EXE (Termudah) ⭐

1. Jalankan build script:
   ```powershell
   .\Build-EXE.ps1
   ```

2. File `PngToIco-Converter.exe` akan dibuat

3. **Double-click `PngToIco-Converter.exe`** untuk menjalankan
   - Dialog akan muncul untuk memilih file PNG
   - File ICO akan dibuat otomatis

### Menggunakan Script PowerShell

Jalankan langsung `Convert-PngToIco.ps1`

## Cara Penggunaan

### Metode 1: GUI Mode (Paling Mudah)

```powershell
# Jalankan EXE
.\PngToIco-Converter.exe

# Atau jalankan script
.\Convert-PngToIco.ps1
```

Program akan:
1. Menampilkan **dialog Windows Explorer** untuk memilih file PNG
2. Mengkonversi PNG ke ICO dengan berbagai ukuran
3. Menyimpan file ICO di lokasi yang sama dengan file PNG

### Metode 2: Command Line dengan Path File

```powershell
.\PngToIco-Converter.exe "logo.png"

# Atau
.\Convert-PngToIco.ps1 "logo.png"
```

Output: `logo.ico` (di folder yang sama)

### Metode 3: Command Line dengan Custom Output

```powershell
.\PngToIco-Converter.exe "logo.png" "myicon.ico"

# Atau
.\Convert-PngToIco.ps1 "logo.png" "myicon.ico"
```

### Metode 4: Custom Icon Sizes

```powershell
.\Convert-PngToIco.ps1 "logo.png" -IconSizes 16,32,48,64,128,256
```

## Contoh Penggunaan

```powershell
# Contoh 1: GUI mode (termudah)
.\PngToIco-Converter.exe
# Pilih file PNG dari dialog

# Contoh 2: Convert logo.png ke logo.ico
.\PngToIco-Converter.exe "logo.png"

# Contoh 3: Convert dengan nama output custom
.\PngToIco-Converter.exe "myimage.png" "customicon.ico"

# Contoh 4: Batch convert (script)
Get-ChildItem *.png | ForEach-Object {
    .\Convert-PngToIco.ps1 $_.FullName
}
```

## Output

Program akan menampilkan:
- Informasi file input (nama, path, ukuran)
- Progress konversi untuk setiap ukuran icon
- Lokasi file ICO output
- Ukuran file ICO yang dihasilkan

### Output Example

```
========================================
     PNG to ICO Converter
========================================

Membuka dialog untuk memilih file PNG...
Input File  : logo.png
Path        : C:\Downloads\logo.png
Size        : 45.67 KB
Output File : C:\Downloads\logo.ico
Icon Sizes  : 16x, 32x, 48x, 256x

Loading image library...
Loading PNG image...
Image loaded: 512x512 pixels

Converting to ICO...
  Processing 16x16...
  Processing 32x32...
  Processing 48x48...
  Processing 256x256...

========================================
  ✓ KONVERSI BERHASIL!
========================================

File ICO tersimpan di:
C:\Downloads\logo.ico

Ukuran file: 78.34 KB
Icon sizes : 16x, 32x, 48x, 256x

Tekan tombol apapun untuk keluar...
```

## Icon Sizes

Default sizes yang digunakan:
- **16x16** - Small icons (taskbar, file explorer small view)
- **32x32** - Medium icons (file explorer medium view)
- **48x48** - Large icons (file explorer large view)
- **256x256** - Extra large icons (Windows Vista+)

Anda bisa customize dengan parameter `-IconSizes`:
```powershell
-IconSizes 16,24,32,48,64,128,256
```

## Requirements

### Untuk Script (.ps1)
- Windows PowerShell 5.1 atau lebih tinggi
- .NET Framework (biasanya sudah ada di Windows)
- PowerShell Core 7+ (juga didukung)

### Untuk Build EXE
- Module `ps2exe` (akan diinstall otomatis oleh `Build-EXE.ps1`)

### Untuk Menjalankan EXE
- Windows 10/11 (tidak perlu PowerShell, EXE standalone)

## Tips

1. **Gunakan PNG dengan resolusi tinggi** untuk hasil terbaik
   - Minimal 256x256 pixels
   - Recommended: 512x512 atau lebih

2. **PNG dengan transparency** akan dipertahankan di ICO

3. **Batch processing** - Konversi banyak file sekaligus:
   ```powershell
   Get-ChildItem *.png | ForEach-Object {
       .\Convert-PngToIco.ps1 $_.FullName
   }
   ```

4. **Gunakan untuk**:
   - Membuat icon aplikasi
   - Custom folder icons
   - Favicon untuk website
   - Windows shortcut icons

## Use Cases

### Membuat Icon Aplikasi
```powershell
.\PngToIco-Converter.exe "app-logo.png" "app.ico"
# Gunakan app.ico di Visual Studio atau project Anda
```

### Favicon Website
```powershell
.\Convert-PngToIco.ps1 "logo.png" "favicon.ico" -IconSizes 16,32,48
```

### Custom Folder Icon
```powershell
.\PngToIco-Converter.exe "folder-icon.png"
# Set as folder icon di Windows Explorer
```

## Troubleshooting

**Problem**: "File tidak ditemukan"
- **Solution**: Pastikan path file PNG benar dan file exists

**Problem**: "Gagal load image"
- **Solution**: Pastikan file adalah PNG yang valid, coba buka dengan image editor

**Problem**: Hasil ICO blur/pixelated
- **Solution**: Gunakan PNG source dengan resolusi lebih tinggi (minimal 256x256)

**Problem**: Execution Policy Error (Script .ps1)
- **Solution**: 
  ```powershell
  Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
  ```

**Problem**: EXE tidak berjalan / Windows SmartScreen warning
- **Solution**: Klik "More info" → "Run anyway" (normal untuk self-compiled EXE)

## Build Manual

Jika ingin build manual:

```powershell
# Install ps2exe
Install-Module -Name ps2exe -Scope CurrentUser

# Build
ps2exe -inputFile "Convert-PngToIco.ps1" -outputFile "PngToIco-Converter.exe"
```

## File Structure

```
png-to-ico/
├── Convert-PngToIco.ps1       # Script PowerShell utama
├── Build-EXE.ps1              # Script untuk build ke EXE
├── PngToIco-Converter.exe     # Executable (setelah build)
└── README.md                  # Dokumentasi ini
```

## Technical Details

- Format output: ICO (Icon)
- Compression: PNG compression inside ICO
- Color depth: 32-bit RGBA (dengan alpha channel)
- Image resampling: High-quality bicubic interpolation

## License

Free to use and modify.

## Changelog

### Version 1.0.0
- Initial release
- Multi-size icon support
- GUI file picker
- Command line support
- EXE build support
