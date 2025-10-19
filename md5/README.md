# MD5 Hash Checker & Comparator

Script PowerShell untuk menghitung MD5 dari file dan membandingkannya dengan nilai yang diinput.

## Fitur

- GUI file picker jika path tidak diberikan
- Input hash interaktif atau lewat parameter
- Normalisasi hash otomatis
- Output berwarna dan pause di akhir
- Exit codes: 0=match, 1=error, 2=mismatch

## Cara Penggunaan

1. Jalankan script:

```powershell
.\Compare-MD5.ps1
```

2. Pilih file lewat dialog atau berikan path sebagai argument
3. Paste hash MD5 saat diminta (atau berikan sebagai parameter kedua)

## Build EXE

Jalankan `Build-EXE.ps1` untuk membuat `MD5-Checker.exe` (opsional, membutuhkan `ps2exe`).

## QUICK START

```powershell
# GUI mode
.\Compare-MD5.ps1

# Command line with path
.\Compare-MD5.ps1 "C:\path\to\file"

# Command line with path & hash
.\Compare-MD5.ps1 "C:\path\to\file" "d41d8cd98f00b204e9800998ecf8427e"
```
