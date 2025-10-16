# 🔐 SHA256 Hash Checker - Quick Start Guide

## ⚡ Cara Tercepat (Recommended)

### Double-Click EXE
1. **Double-click** `SHA256-Checker.exe`
2. Dialog Windows Explorer akan muncul
3. **Pilih file** yang ingin dicek
4. **Paste hash SHA256** yang ingin dibandingkan
5. Lihat hasilnya: ✅ MATCH atau ❌ MISMATCH

---

## 📋 Contoh Praktis

### Skenario: Download ISO Ubuntu

1. **Download file ISO** dari website Ubuntu
2. Website menampilkan SHA256 hash: 
   ```
   a4b5c6d7e8f9...
   ```
3. **Copy hash tersebut** (Ctrl+C)
4. **Jalankan SHA256-Checker.exe**
5. **Pilih file ISO** yang sudah didownload
6. **Paste hash** (Ctrl+V) dan Enter
7. Program akan menampilkan:
   - ✅ **MATCH** = File OK, aman digunakan
   - ❌ **MISMATCH** = File corrupt/berbeda, download ulang!

---

## 🎯 Cara Penggunaan

### Metode 1: GUI Mode (Paling Mudah)
```powershell
.\SHA256-Checker.exe
```
- Dialog file picker akan muncul
- Pilih file → Paste hash → Lihat hasil

### Metode 2: Dengan Path File
```powershell
.\SHA256-Checker.exe "C:\Downloads\file.zip"
```
- Langsung ke file tersebut
- Paste hash saat diminta

### Metode 3: Path + Hash Sekaligus
```powershell
.\SHA256-Checker.exe "C:\Downloads\file.zip" "a4b5c6d7..."
```
- Otomatis langsung compare, tanpa input tambahan

---

## 🔨 Build EXE Sendiri

Jika Anda ingin build EXE dari source:

```powershell
# Jalankan build script
.\Build-EXE.ps1

# Atau manual:
ps2exe -inputFile "Compare-SHA256.ps1" -outputFile "SHA256-Checker.exe"
```

---

## ❓ FAQ

**Q: Kenapa perlu cek SHA256 hash?**
- Untuk memastikan file tidak corrupt saat download
- Verifikasi file tidak dimodifikasi oleh malware
- Memastikan integritas file installer/ISO

**Q: Dimana mendapatkan hash yang benar?**
- Biasanya di website resmi tempat download
- Di file README atau documentation
- Di halaman download official

**Q: Hash saya ada spasi/dash, apakah masalah?**
- Tidak! Program otomatis membersihkan format
- Format apapun akan diterima

**Q: File test untuk coba-coba?**
- Gunakan `test-file.txt` di folder ini
- Hash-nya: `B4657ED52D18A0545560C6CC69E0201973A7288AE2D43EE70EAB9CC13DB48CB5`

---

## 📂 File dalam Package

- `SHA256-Checker.exe` - Program utama (double-click untuk jalankan)
- `Compare-SHA256.ps1` - Source code PowerShell
- `Build-EXE.ps1` - Script untuk build EXE
- `README.md` - Dokumentasi lengkap
- `QUICK-START.md` - Panduan ini
- `test-file.txt` - File untuk testing

---

## 💡 Tips

✅ **DO:**
- Copy hash sebelum jalankan program
- Gunakan hash dari sumber terpercaya
- Double-check jika MISMATCH

❌ **DON'T:**
- Jangan gunakan file dengan MISMATCH
- Jangan abaikan warning MISMATCH
- Jangan download dari sumber tidak jelas

---

## 🆘 Troubleshooting

**Windows SmartScreen Warning**
→ Klik "More info" → "Run anyway"
   (Normal untuk EXE self-compiled)

**Dialog tidak muncul**
→ Cek apakah ada window dialog di belakang

**Hash tidak cocok padahal benar**
→ Pastikan file yang dipilih sudah complete download

---

**Butuh bantuan?** Lihat `README.md` untuk dokumentasi lengkap.
