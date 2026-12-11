# Auto Flow

Skrip PowerShell kecil untuk mengirim banyak prompt ke **Google Flow** secara otomatis: **salin → tempel → Enter**, satu prompt per baris, dengan jeda yang bisa diatur.

Dibuat untuk alur kerja microstock berbasis aset gambar AI, supaya tidak perlu lagi copy-paste puluhan kali dari Gemini ke Flow.

## Fungsi

- Membaca daftar prompt dari file `Prompt.txt` (satu prompt per baris).
- Untuk setiap baris: menyalin ke clipboard, menempel ke kotak prompt Flow, lalu menekan Enter.
- Memberi jeda antar prompt (default 7 detik).
- Mengirim **seluruh isi baris apa adanya**, termasuk awalan `Prompt:` dan bagian `| Negative Prompt: ...`.
- Bisa dilanjutkan dari nomor prompt tertentu.
- Tanpa instalasi tambahan: hanya memakai PowerShell bawaan Windows.

## Kebutuhan

- Windows 10 / 11
- Google Chrome dengan halaman Google Flow terbuka
- Tidak perlu memasang program apa pun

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
Prompt: <isi prompt> | Negative Prompt: <isi negative prompt>
```

Aturan penting:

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

## Alur kerja yang disarankan

1. Buat daftar prompt di Gemini dalam format di atas.
2. Salin sekali, tempel ke `Prompt.txt`, lalu simpan.
3. Jalankan `AutoFlow.ps1`.
4. Pantau progres lewat tulisan `Terkirim X dari Y` di CMD.

## Catatan dan batasan

- Skrip mengirim tombol keyboard ke jendela yang sedang aktif, jadi **kotak prompt Flow harus tetap aktif** sepanjang proses.
- Progres tidak tersimpan otomatis. Catat nomor terakhir yang terkirim, lalu gunakan `-Start`.
- Jika tampilan Flow berubah (misalnya Enter tidak lagi langsung generate), skrip perlu disesuaikan.
- Uji dulu dengan beberapa prompt sebelum menjalankan puluhan sekaligus.
- Otomatisasi dapat bertentangan dengan ketentuan layanan Google. Gunakan dengan jeda yang wajar dan atas tanggung jawab sendiri.

## Lisensi

Bebas dipakai untuk keperluan pribadi. Tambahkan file `LICENSE` jika ingin menentukan lisensi tertentu.
