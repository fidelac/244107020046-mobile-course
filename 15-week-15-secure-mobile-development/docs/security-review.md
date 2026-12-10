# Security Review

## 1. Validasi Rute Notifikasi

### Temuan
Data rute dari Firebase Cloud Messaging (FCM) dan notifikasi lokal perlu divalidasi sebelum digunakan untuk navigasi aplikasi. Rute yang tidak tervalidasi berpotensi mengarahkan pengguna ke halaman yang tidak diharapkan.

### Risiko
Payload notifikasi yang berisi rute tidak dikenal atau URL eksternal dapat menyebabkan navigasi yang tidak sesuai dengan alur aplikasi.

### Perbaikan
Menambahkan fungsi `routeFromMessage()` pada `lib/messaging/route_parser.dart` untuk:
- Memastikan nilai rute berupa String.
- Membatasi panjang rute maksimal 128 karakter.
- Menolak rute kosong.
- Menolak URL yang memiliki scheme, authority, query, atau fragment.
- Mengizinkan hanya rute `/`, `/ai-assistant`, dan `/pengumuman/:id` dengan format ID yang ditentukan.
- Mengarahkan rute yang tidak valid ke halaman utama (`/`).

Validasi diterapkan pada penanganan notifikasi FCM dan notifikasi lokal di `push_service.dart`.

### Bukti Verifikasi
- Pengujian rute yang diizinkan dan ditolak berhasil.
- `flutter test test/auth_push_test.dart`: 5 pengujian lulus.
- `flutter analyze --fatal-infos`: No issues found.
- `flutter test`: 27 pengujian lulus.

### Status
Diperbaiki dan diverifikasi melalui unit test serta analisis statis.

---

## 2. Pembatasan Penghapusan Data Token

### Temuan
Fungsi `clear()` pada `TokenStore` sebelumnya menggunakan `deleteAll()`, sehingga berpotensi menghapus seluruh data yang tersimpan melalui penyimpanan yang sama, bukan hanya token autentikasi.

### Risiko
Penghapusan seluruh data dapat memengaruhi data lain yang disimpan oleh komponen aplikasi menggunakan penyimpanan tersebut.

### Perbaikan
Mengubah fungsi `clear()` pada `lib/data/token_store.dart` agar hanya menghapus dua key milik `TokenStore`, yaitu:
- `access_token`
- `refresh_token`

Implementasi setelah perbaikan:

```dart
Future<void> clear() async {
  await _storage.delete(key: _accessKey);
  await _storage.delete(key: _refreshKey);
}
```

### Bukti Verifikasi
Membuat pengujian pada `test/token_store_test.dart` menggunakan penyimpanan in-memory untuk memeriksa:
- Penyimpanan access token dan refresh token.
- Pembacaan access token dan refresh token.
- Penghapusan token tanpa menghapus data lain.

Hasil pengujian: 3/3 pengujian lulus.

### Status
Diperbaiki dan diverifikasi melalui unit test menggunakan `TestFlutterSecureStoragePlatform`.

---

## 3. Pembatasan Cleartext Traffic

### Temuan
Android Manifest sebelumnya belum menyatakan secara eksplisit kebijakan penolakan koneksi cleartext traffic.

Hasil pemeriksaan manifest sebelum perbaikan menunjukkan:
- `targetSdkVersion` bernilai 36.
- Atribut `android:usesCleartextTraffic` belum ditemukan.

### Risiko
Koneksi HTTP biasa tidak memiliki enkripsi seperti HTTPS sehingga data yang dikirimkan melalui koneksi tersebut berisiko disadap atau dimodifikasi.

### Perbaikan
Menambahkan atribut `android:usesCleartextTraffic="false"` pada elemen `<application>` di `android/app/src/main/AndroidManifest.xml`.

### Bukti Verifikasi
Menjalankan:

```powershell
flutter build apk --release
```

Hasil:
- APK release berhasil dibangun.
- Ukuran APK: 49,6 MB.

Kemudian memeriksa merged manifest. Hasil menunjukkan:
- `android:targetSdkVersion="36"`
- `android:usesCleartextTraffic="false"`

### Status
Diperbaiki dan diverifikasi melalui pemeriksaan merged manifest pada release build.

---

## 4. Ringkasan Hasil Hardening

| No. | Area | Perbaikan | Status |
|---|---|---|---|
| 1 | Notification Routing | Validasi rute notifikasi sebelum navigasi | Selesai |
| 2 | Secure Storage | Membatasi penghapusan hanya pada key token | Selesai |
| 3 | Network Security | Menolak cleartext traffic melalui Android Manifest | Selesai |

## 5. Hasil Regression Testing

| Pemeriksaan | Hasil |
|---|---|
| `flutter analyze --fatal-infos` | No issues found |
| `flutter test test/auth_push_test.dart` | 5 test lulus |
| `flutter test test/token_store_test.dart` | 3 test lulus |
| `flutter test` | 27 test lulus |
| `flutter build apk --release` | Berhasil |
| Pemeriksaan merged manifest | Cleartext traffic dinonaktifkan |

Catatan: Build release menampilkan peringatan kompatibilitas Kotlin Gradle Plugin (KGP) dari beberapa plugin Firebase. Peringatan tersebut tidak menggagalkan proses build.

## 6. Keterbatasan Pemeriksaan

Pemeriksaan ini terbatas pada kode, konfigurasi, unit test, dan hasil build yang tersedia. Pengujian backend, validasi token oleh server, pengujian jaringan pada perangkat fisik, dan pemeriksaan Firebase Security Rules belum dinyatakan selesai.

## 7. Kesimpulan

Security review pada aplikasi Campus Notify menghasilkan tiga perbaikan pada validasi rute notifikasi, pengelolaan penyimpanan token, dan konfigurasi keamanan jaringan Android.

Setiap perbaikan telah diverifikasi melalui pengujian kode atau pemeriksaan hasil build. Regression testing juga berhasil dilakukan dengan 27 pengujian lulus dan APK release berhasil dibangun.

Meskipun demikian, pemeriksaan ini belum mencakup seluruh aspek keamanan backend dan pengujian pada perangkat fisik.
