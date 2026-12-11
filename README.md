# Auto Flow
Skrip PowerShell kecil untuk mengirim banyak prompt ke **Google Flow** atau web lain secara otomatis: **salin → tempel → Enter**, satu prompt per baris, dengan jeda yang bisa diatur.

## Struktur folder
```
AutoFlow/
├── AutoFlow.ps1
├── Prompt.txt
└── README.md
```

## Format Prompt.txt
Satu prompt per baris, tanpa baris kosong di antaranya:
```
Prompt: <isi prompt> | Negative Prompt: <isi negative prompt>
```

Aturan penting:
- Format `Prompt.txt` harus seperti di atas!, atau edit `AutoFlow.ps1` untuk menyesuaikan formatmu sendiri.
- Setiap prompt harus berada dalam **satu baris**. Jika terpecah ke dua baris, akan dikirim sebagai dua prompt terpisah.
- Baris kosong akan dilewati otomatis.
- Simpan file dengan encoding **UTF-8**.

## Cara penggunaan
1. Taruh `AutoFlow.ps1` dan `Prompt.txt` dalam satu folder.
2. Buka **CMD**, lalu masuk ke folder tersebut:
   ```
   cd C:\AutoFlow
   ```
3. Jalankan:
   ```
   powershell -ExecutionPolicy Bypass -File AutoFlow.ps1
   ```
4. Dalam hitungan mundur 5 detik, **klik kotak prompt di Google Flow**.
5. Setelah itu biarkan berjalan. Jangan klik atau mengetik di jendela lain.

### Melanjutkan dari prompt tertentu
Misalnya mulai dari prompt nomor 12:
```
powershell -ExecutionPolicy Bypass -File AutoFlow.ps1 -Start 12
```

### Mengubah jeda antar prompt
Buka `AutoFlow.ps1`, lalu ubah nilai pada bagian pengaturan:
```powershell
$delay = 7    # detik
```

### Menghentikan skrip
Tutup jendela CMD, atau pindah ke CMD dengan Alt+Tab lalu tekan `Ctrl+C`.
