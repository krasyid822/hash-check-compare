# 🖼️ PNG to ICO Converter - Quick Start Guide

## ⚡ Cara Tercepat (Recommended)

### Double-Click EXE
1. **Double-click** `PngToIco-Converter.exe`
2. Dialog Windows Explorer akan muncul
3. **Pilih file PNG** yang ingin dikonversi
4. File ICO akan dibuat otomatis di folder yang sama!

---

## 📋 Contoh Praktis

### Skenario 1: Membuat Icon Aplikasi

1. Punya logo aplikasi `app-logo.png` (512x512)
2. **Double-click** `PngToIco-Converter.exe`
3. **Pilih** `app-logo.png`
4. Selesai! File `app-logo.ico` siap digunakan
5. Gunakan di Visual Studio, Electron, atau project apapun

### Skenario 2: Batch Convert Banyak File

```powershell
# Konversi semua PNG di folder
Get-ChildItem *.png | ForEach-Object {
    .\Convert-PngToIco.ps1 $_.FullName
}
```

### Skenario 3: Custom Folder Icon

1. Buat/download gambar untuk folder icon
2. Convert ke ICO dengan tool ini
3. Right-click folder → Properties → Customize
4. Change Icon → Browse → Pilih ICO yang dibuat

---

## 🎯 Cara Penggunaan

### Metode 1: GUI Mode (Paling Mudah)
```powershell
.\PngToIco-Converter.exe
```
→ Dialog picker muncul → Pilih PNG → Done!

### Metode 2: Drag & Drop Path
```powershell
.\PngToIco-Converter.exe "C:\Downloads\logo.png"
```
→ Langsung convert, output: `logo.ico`

### Metode 3: Custom Output Name
```powershell
.\PngToIco-Converter.exe "logo.png" "myicon.ico"
```
→ Output dengan nama custom

### Metode 4: Custom Sizes (Script)
```powershell
.\Convert-PngToIco.ps1 "logo.png" -IconSizes 16,32,48,64,128,256
```
→ Tambahkan lebih banyak ukuran icon

---

## 📐 Icon Sizes

Program otomatis membuat 4 ukuran:
- **16x16** - Taskbar, small view
- **32x32** - Medium view, desktop icons
- **48x48** - Large view
- **256x256** - Extra large, Windows Vista+

Ini sudah cukup untuk semua kebutuhan!

---

## 💡 Tips Penting

✅ **DO:**
- Gunakan PNG resolusi tinggi (min 256x256, rec 512x512+)
- PNG dengan transparent background akan dipertahankan
- Pastikan gambar square (width = height) untuk hasil terbaik

❌ **DON'T:**
- Jangan gunakan PNG resolusi rendah (akan blur)
- Jangan gunakan gambar non-square (akan terdistorsi)

---

## 🎨 Use Cases

### 1. Icon Aplikasi Desktop
```powershell
.\PngToIco-Converter.exe "app-logo.png" "app.ico"
```
Gunakan di:
- Visual Studio projects
- Electron apps
- .NET WinForms/WPF
- PyInstaller
- Inno Setup installer

### 2. Favicon Website
```powershell
.\Convert-PngToIco.ps1 "logo.png" "favicon.ico" -IconSizes 16,32,48
```
Upload ke root website Anda

### 3. Custom Folder Icons
Convert → Set as folder icon di Windows

### 4. Shortcut Icons
Custom icon untuk desktop shortcuts

---

## 📊 Hasil Output

```
Input  : logo.png (512x512, 45 KB)
Output : logo.ico (78 KB)

Contains:
├─ 16x16 icon
├─ 32x32 icon
├─ 48x48 icon
└─ 256x256 icon
```

---

## ❓ FAQ

**Q: Ukuran file ICO lebih besar dari PNG, kenapa?**
- ICO berisi multiple sizes (4 gambar dalam 1 file)
- Normal jika 2-3x lebih besar

**Q: Bisa konversi JPG/BMP?**
- Script cek ekstensi tapi akan tetap mencoba
- Best practice: convert ke PNG dulu

**Q: Hasil blur/pixelated?**
- Gunakan PNG source resolusi lebih tinggi
- Minimal 256x256, recommended 512x512+

**Q: Bisa custom ukuran icon?**
- Ya! Gunakan parameter `-IconSizes`:
  ```powershell
  .\Convert-PngToIco.ps1 "file.png" -IconSizes 16,24,32,48,64,128,256
  ```

**Q: Transparency dipertahankan?**
- Ya! ICO akan mempertahankan alpha channel

---

## 🆘 Troubleshooting

**Dialog tidak muncul**
→ Cek window di belakang, atau coba run dari PowerShell

**Error "Gagal load image"**
→ Pastikan file PNG valid, coba buka di Paint/Photoshop

**EXE tidak jalan**
→ Windows SmartScreen: "More info" → "Run anyway"

**Hasil tidak bagus**
→ Gunakan source image resolusi lebih tinggi

---

## 🔧 Advanced Usage

### Batch Convert Semua PNG di Folder
```powershell
Get-ChildItem *.png | ForEach-Object {
    .\Convert-PngToIco.ps1 $_.FullName
    Write-Host "Converted: $($_.Name)" -ForegroundColor Green
}
```

### Convert dengan Custom Sizes untuk Setiap File
```powershell
$files = @("logo.png", "icon.png", "banner.png")
foreach ($file in $files) {
    .\Convert-PngToIco.ps1 $file -IconSizes 16,32,48,64,128,256
}
```

### Script Integration
```powershell
# Dalam build script Anda
$iconCreated = & .\Convert-PngToIco.ps1 "logo.png" "app.ico"
if ($LASTEXITCODE -eq 0) {
    Write-Host "Icon created successfully!"
}
```

---

## 📂 File dalam Package

- `PngToIco-Converter.exe` - Program utama (double-click)
- `Convert-PngToIco.ps1` - Source code PowerShell
- `Build-EXE.ps1` - Script untuk build EXE
- `README.md` - Dokumentasi lengkap
- `QUICK-START.md` - Panduan ini

---

## 🚀 Quick Commands

```powershell
# GUI mode
.\PngToIco-Converter.exe

# Quick convert
.\PngToIco-Converter.exe "logo.png"

# Custom output
.\PngToIco-Converter.exe "logo.png" "myicon.ico"

# Batch all PNG
Get-ChildItem *.png | ForEach { .\Convert-PngToIco.ps1 $_.FullName }
```

---

**Butuh bantuan?** Lihat `README.md` untuk dokumentasi lengkap.

**Enjoy!** 🎉
