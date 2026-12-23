# KueKu Jambi

Aplikasi katalog dan pencatatan kue lokal Jambi berbasis **Flutter 3.x**, **SQLite (`sqflite`)**, dan **Provider** untuk membantu pencatatan data kue secara terstruktur, cepat, dan tersimpan permanen di perangkat.

## Identitas Mahasiswa
- **Nama:** Nayla Amrina Rosyada
- **NIM:** 701240008
- **Mata Kuliah:** Pemrograman Mobile (SIF65005)
- **Kelas:** SI 5
- **Dosen Pengampu:** Ahmad Nasukha, S.Hum., M.S.I

## Fitur Utama
- Katalog daftar kue khas/lokal Jambi
- Form tambah dan ubah data kue dengan validasi input
- Halaman detail kue dan ringkasan pesanan
- CRUD lengkap dengan dialog konfirmasi sebelum hapus
- Penyimpanan data lokal permanen menggunakan SQLite (`sqflite` + `path`)
- Manajemen state lintas halaman menggunakan `provider`
- Penanganan kondisi *loading*, data kosong (*empty*), dan *error*

## Teknologi & Paket
- Flutter 3.x & Dart 3.x (null safety, Material 3)
- `sqflite` & `path` (penyimpanan lokal SQLite)
- `provider` (state management)

## Screenshot Aplikasi
1. Katalog Kue  
   ![Katalog Kue](screenshots/01_katalog_kue.png)
2. Form Tambah Kue  
   ![Form Tambah/Ubah Kue](screenshots/02_form_tambah_kue.png)
3. Detail Kue  
   ![Detail Kue](screenshots/03_detail_kue.png)
4. Ringkasan Pesanan  
   ![Ringkasan Pesanan](screenshots/04_ringkasan_pesanan.png)
5. Konfirmasi Hapus 
   ![Konfirmasi Hapus](screenshots/05_hapus_data.png)

## Cara Menjalankan Proyek
1. Pastikan Flutter SDK sudah terpasang.
2. Jalankan `flutter pub get`.
3. Jalankan `flutter analyze` (pastikan tanpa error).
4. Jalankan `flutter test`.
5. Jalankan `flutter run` pada perangkat Android fisik atau emulator.

## Luaran UAS
- **APK Release (GitHub Releases `v1.0.0`):** `KueKuJambi_701240008_v1.0.0.apk` *(lengkapi tautan rilis setelah diunggah)*
- **Laporan PDF:** `Laporan_UAS_701240008_KueKuJambi.pdf`
- **Video Penjelasan:** *(lengkapi tautan YouTube unlisted / Google Drive setelah diunggah)*

## Catatan Pemakaian AI
Sebagian dokumentasi, struktur penjelasan, dan bantuan pengecekan alur/Git menggunakan bantuan AI (Gemini). Seluruh kode, pengujian, dan penjelasan aplikasi diperiksa serta dipahami sendiri.

