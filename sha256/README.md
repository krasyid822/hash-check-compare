# SHA256 Hash Checker & Comparator

Program PowerShell untuk menghitung SHA256 hash dari file dan membandingkannya dengan nilai yang diharapkan.

**✨ Tersedia dalam format EXE!** Dapat dijalankan langsung dengan double-click.

## Fitur

- ✅ **File picker GUI** - Pilih file dengan Windows Explorer dialog
- ✅ Menghitung SHA256 checksum dari file
- ✅ Membandingkan dengan hash yang diinput
- ✅ Membersihkan dan normalisasi format hash secara otomatis
- ✅ Output berwarna (hijau untuk MATCH, merah untuk MISMATCH)
- ✅ Menampilkan informasi file (nama, path, ukuran)
- ✅ Validasi file existence
- ✅ Error handling yang baik
- ✅ Exit codes yang jelas (0=match, 1=error, 2=mismatch)
- ✅ **Versi EXE** - Double-click untuk menjalankan

## Download & Build

### Menggunakan EXE (Termudah) ⭐

1. Jalankan build script:
   ```powershell
   .\Build-EXE.ps1
   ```

2. File `SHA256-Checker.exe` akan dibuat di folder yang sama

3. **Double-click `SHA256-Checker.exe`** untuk menjalankan
   - Dialog akan muncul untuk memilih file
   - Paste hash SHA256 yang ingin dibandingkan
   - Lihat hasilnya (MATCH/MISMATCH)

### Menggunakan Script PowerShell

Jalankan langsung `Compare-SHA256.ps1`

## Cara Penggunaan

### Metode 1: File Picker GUI (EXE atau Script tanpa parameter)

```powershell
# Jalankan EXE
.\SHA256-Checker.exe

# Atau jalankan script
.\Compare-SHA256.ps1
```

Program akan:
1. Menampilkan **dialog Windows Explorer** untuk memilih file
2. Menghitung SHA256 hash
3. Meminta Anda untuk **paste hash** yang ingin dibandingkan
4. Menampilkan hasil perbandingan

### Metode 2: Command Line dengan Path File

```powershell
.\SHA256-Checker.exe "C:\Downloads\file.zip"

# Atau
.\Compare-SHA256.ps1 "C:\Downloads\file.zip"
```

### Metode 3: Command Line dengan Path & Hash

```powershell
.\SHA256-Checker.exe "C:\Downloads\file.zip" "a4b5c6d7e8f9..."

# Atau
.\Compare-SHA256.ps1 "C:\Downloads\file.zip" "a4b5c6d7e8f9..."
```

### Contoh Penggunaan

```powershell
# Contoh 1: GUI mode (paling mudah)
.\SHA256-Checker.exe
# Pilih file dari dialog → Paste hash → Lihat hasil

# Contoh 2: Path file diberikan
.\SHA256-Checker.exe "C:\Downloads\ubuntu-22.04.iso"
# Paste hash saat diminta

# Contoh 3: Path dan hash diberikan
.\SHA256-Checker.exe "D:\Downloads\software.zip" "E3B0C44298FC1C149AFBF4C8996FB92427AE41E4649B934CA495991B7852B855"
```

## Output

Script akan menampilkan:
- Nama file, path lengkap, dan ukuran file
- SHA256 hash yang dihitung
- SHA256 hash yang diinput
- Hasil perbandingan (MATCH/MISMATCH)
- Pause di akhir (untuk versi EXE)

### Output MATCH (Hash Cocok) ✅
```
========================================
  SHA256 Hash Checker & Comparator
========================================

File       : ubuntu-22.04.iso
Path       : C:\Downloads\ubuntu-22.04.iso
Size       : 3750.45 MB

Menghitung SHA256 hash...
Calculated : A4ACF473378280B0F87C8444BB2DD9C07B4C79F6...

Paste hash SHA256 yang ingin dibandingkan:
Expected   : A4ACF473378280B0F87C8444BB2DD9C07B4C79F6...

========================================
  ✓ MATCH - Hash cocok!
  File integrity terverifikasi.
========================================

Tekan tombol apapun untuk keluar...
```

### Output MISMATCH (Hash Tidak Cocok) ❌
```
========================================
  ✗ MISMATCH - Hash tidak cocok!
  File mungkin corrupt atau dimodifikasi.
========================================
```

## Exit Codes

- `0` - Hash cocok (MATCH)
- `1` - Error (file tidak ditemukan, hash kosong, dll)
- `2` - Hash tidak cocok (MISMATCH)

## Catatan

- Script secara otomatis membersihkan whitespace dan format dari hash
- Hash akan dinormalisasi ke uppercase untuk perbandingan
- Format hash yang didukung: dengan atau tanpa spasi, dengan atau tanpa dash
- **Versi EXE** akan pause di akhir sehingga Anda bisa melihat hasilnya

## Requirements

### Untuk Script (.ps1)
- Windows PowerShell 5.1 atau lebih tinggi
- PowerShell Core 7+ (juga didukung)

### Untuk Build EXE
- Module `ps2exe` (akan diinstall otomatis oleh `Build-EXE.ps1`)

### Untuk Menjalankan EXE
- Windows 10/11 (tidak perlu PowerShell, EXE standalone)

## Build Manual

Jika ingin build manual:

```powershell
# Install ps2exe
Install-Module -Name ps2exe -Scope CurrentUser

# Build
Invoke-ps2exe -inputFile "Compare-SHA256.ps1" -outputFile "SHA256-Checker.exe" -title "SHA256 Hash Checker"
```

## Tips

1. Saat download file dari website, biasanya ada hash SHA256 yang disediakan
2. **Cara termudah**: Double-click `SHA256-Checker.exe`, pilih file, paste hash
3. Copy hash dari website/dokumentasi sebelum paste ke program
4. Script ini berguna untuk memverifikasi integritas file yang didownload
5. Gunakan untuk memverifikasi ISO files, installer, archives, dll

## Troubleshooting

**Problem**: "Hash tidak boleh kosong"
- **Solution**: Pastikan Anda paste hash SHA256 saat diminta oleh script

**Problem**: "File tidak ditemukan"
- **Solution**: Periksa path file Anda, gunakan path lengkap atau pastikan path relatif benar

**Problem**: Execution Policy Error (Script .ps1)
- **Solution**: Jalankan PowerShell sebagai Administrator dan eksekusi:
  ```powershell
  Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
  ```

**Problem**: EXE tidak berjalan / Windows SmartScreen warning
- **Solution**: Klik "More info" → "Run anyway". Ini normal untuk EXE yang dibuild sendiri.

## File Structure

```
sha256/
├── Compare-SHA256.ps1    # Script PowerShell utama
├── Build-EXE.ps1         # Script untuk build ke EXE
├── SHA256-Checker.exe    # Executable (setelah build)
├── SHA256-Checker.exe.config  # Config file EXE
├── README.md             # Dokumentasi ini
└── test-file.txt         # File test
```

## License

Free to use and modify.
