# KueKu Jambi

Aplikasi katalog dan pencatatan kue lokal Jambi berbasis **Flutter 3.x**, **SQLite (`sqflite`)**, dan **Provider** untuk membantu pencatatan data kue secara terstruktur, cepat, dan tersimpan permanen di perangkat.

## Identitas Mahasiswa
- **Nama:** Nayla Amrina Rosyada
- **NIM:** 701240008
- **Mata Kuliah:** Pemrograman Mobile
- **Kelas:** 5A Sistem Informasi
- **Dosen Pengampu:** Ahmad Nasukha, S.Hum., M.S.I

## Fitur Utama
- Katalog daftar kue Jambi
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
3. Jalankan `flutter analyze` pastikan sudah bersih.
- Status Analisis: `flutter analyze` bersih (`No issues found!`)
4. Jalankan `flutter test`.
5. Jalankan `flutter run` pada perangkat Android fisik.
- Status Perangkat: Berhasil di deploy dan diuji di HP android fisik (Realme 12)

## Luaran UAS
- **Repositori GitHub:** [uas-mobile-701240008-kueku-jambi](https://github.com/Nayla2426/uas-mobile-701240008-kueku-jambi)
- **APK Release (v1.0.0):** [KueKuJambi_701240008_v1.0.0.apk](https://github.com/Nayla2426/uas-mobile-701240008-kueku-jambi/releases/download/v1.0.0/KueKuJambi_701240008_v1.0.0.apk)
- **Laporan PDF:** `Laporan_UAS_701240008_KueKuJambi.pdf`
- **Video Penjelasan:** [UAS Pemrograman Mobile SI 5C - Kueku - Nayla Amrina Rosyada 701240008](https://youtu.be/mwG8on-7SAM?si=DA-M31NZcBNTed8)
- **Status Perangkat:** Berhasil di-*deploy* dan diuji di HP Android fisik (Realme 12)

## Diagram Alur & Konteks Sistem
- **Flowchart Alur Aplikasi Kueku**
![Flowchart Alur Aplikasi Kueku](docs/flowchart.jpg)
- **Diagram Aliran Data (DFD) Level 0**
![DFD Level 0 Sistem Kueku](docs/DFD.jpg)

## Catatan Pemakaian AI
Struktur penjelasan, dan bantuan pengecekan alur/Git menggunakan bantuan AI (Gemini). Sebagian besar kode, dan penjelasan aplikasi diperiksa serta dipahami sendiri.

