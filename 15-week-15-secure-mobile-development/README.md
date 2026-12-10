# Week 15 – Secure Mobile Development

## 1. Informasi Praktikum

| Keterangan | Detail |
|---|---|
| Mata Kuliah | Mobile Programming |
| Topik | Secure Mobile Development |
| Aplikasi | Campus Notify |
| Framework | Flutter |
| Bahasa Pemrograman | Dart |
| Platform | Android |

## 2. Tujuan

Praktikum ini bertujuan untuk melakukan pemeriksaan keamanan pada aplikasi mobile, mengidentifikasi potensi ancaman, menerapkan perbaikan keamanan, dan melakukan pengujian ulang setelah perbaikan.

## 3. Ruang Lingkup

Pemeriksaan keamanan dilakukan pada beberapa bagian aplikasi Campus Notify:

1. Pengelolaan token autentikasi.
2. Penyimpanan data menggunakan secure storage.
3. Validasi rute dari notifikasi FCM dan notifikasi lokal.
4. Konfigurasi keamanan jaringan Android.
5. Pemeriksaan kode dan pengujian aplikasi.

## 4. Implementasi Perbaikan Keamanan

Terdapat tiga perbaikan utama yang diterapkan.

### 4.1 Validasi Rute Notifikasi

Menambahkan fungsi `routeFromMessage()` pada `lib/messaging/route_parser.dart` untuk memvalidasi rute dari payload notifikasi sebelum digunakan dalam navigasi.

Rute yang diizinkan:
- `/`
- `/ai-assistant`
- `/pengumuman/:id`

Rute yang tidak dikenal dan URL eksternal ditolak.

### 4.2 Pembatasan Penghapusan Token

Mengubah fungsi `clear()` pada `lib/data/token_store.dart` agar hanya menghapus:
- `access_token`
- `refresh_token`

Penggunaan `deleteAll()` dihindari agar data lain pada secure storage tidak ikut terhapus.

### 4.3 Pembatasan Cleartext Traffic

Menambahkan konfigurasi `android:usesCleartextTraffic="false"` pada Android Manifest untuk menolak komunikasi HTTP tanpa enkripsi.

## 5. Pengujian

Pengujian dilakukan menggunakan perintah berikut:

```powershell
flutter analyze --fatal-infos
flutter test test/auth_push_test.dart
flutter test test/token_store_test.dart
flutter test
flutter build apk --release
```

### Hasil Pengujian

| Pengujian | Hasil |
|---|---|
| Flutter Analyze | No issues found |
| Auth dan Push Test | 5 test lulus |
| TokenStore Test | 3 test lulus |
| Seluruh Unit Test | 27 test lulus |
| Release APK Build | Berhasil |
| Pemeriksaan Merged Manifest | Cleartext traffic dinonaktifkan |

Hasil build menghasilkan APK release dengan ukuran sekitar 49,6 MB.

Catatan: Build menampilkan peringatan kompatibilitas Kotlin Gradle Plugin (KGP) dari beberapa plugin Firebase, tetapi proses build tetap berhasil.

## 6. Dokumentasi Keamanan

Dokumentasi pendukung praktikum:

| Dokumen | Keterangan |
|---|---|
| `docs/threat-model.md` | Identifikasi aset, komponen, dan potensi ancaman |
| `docs/security-review.md` | Temuan, perbaikan, dan bukti verifikasi keamanan |
| `docs/risk-register.md` | Penilaian risiko dan rencana mitigasi |

## 7. Keterbatasan

Pemeriksaan dilakukan berdasarkan kode, konfigurasi, unit test, dan hasil build yang tersedia.

Beberapa aspek yang belum diverifikasi:
- Keamanan backend dan validasi token pada server.
- Otorisasi akses pada endpoint API nyata.
- Firebase Security Rules.
- Pengujian komunikasi jaringan pada perangkat fisik.
- Pengujian penetrasi aplikasi.

Autentikasi pada implementasi saat ini masih menggunakan mock dan base URL API masih berupa placeholder.

## 8. Kesimpulan

Praktikum Secure Mobile Development menghasilkan tiga perbaikan keamanan pada aplikasi Campus Notify, yaitu validasi rute notifikasi, pembatasan penghapusan data token, dan penonaktifan cleartext traffic.

Seluruh 27 pengujian berhasil dijalankan, analisis kode tidak menemukan masalah, dan APK release berhasil dibangun. Dokumentasi threat model, security review, dan risk register juga disiapkan sebagai bagian dari hasil pemeriksaan keamanan aplikasi.