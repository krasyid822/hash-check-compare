# Sample PNG Files for Testing

Untuk testing PNG to ICO converter, Anda bisa:

## 1. Gunakan PNG Yang Ada

Ambil file PNG apapun yang Anda punya:
- Logo aplikasi
- Icon dari internet
- Screenshot yang di-crop
- Gambar apapun

## 2. Buat PNG Sederhana

Gunakan Paint atau image editor lain:
1. Buat canvas 512x512 atau 256x256
2. Gambar sesuatu (atau isi warna solid)
3. Save as PNG
4. Test dengan converter

## 3. Download Sample Icons

Situs untuk download icon gratis:
- flaticon.com
- icons8.com
- iconmonstr.com
- feathericons.com

## 4. Buat dengan PowerShell (Simple)

Tidak ada sample PNG di folder ini karena ukuran file.
Anda bisa dengan mudah mendapatkan PNG dari internet atau membuat sendiri.

## Testing Commands

```powershell
# Test dengan file apapun
.\PngToIco-Converter.exe "path\to\your\image.png"

# Test batch convert
Get-ChildItem C:\path\to\pngs\*.png | ForEach-Object {
    .\Convert-PngToIco.ps1 $_.FullName
}
```

## Recommended PNG Specs

- Format: PNG (24-bit or 32-bit with alpha)
- Size: Square (width = height)
- Resolution: Minimum 256x256, recommended 512x512 or higher
- Transparency: Optional (akan dipertahankan)

## Example Test Cases

1. **Small PNG (128x128)** - Test upscaling
2. **Large PNG (1024x1024)** - Test downscaling
3. **PNG with transparency** - Test alpha channel
4. **Non-square PNG** - Test distortion handling
5. **Very large PNG (2048x2048)** - Test memory handling
