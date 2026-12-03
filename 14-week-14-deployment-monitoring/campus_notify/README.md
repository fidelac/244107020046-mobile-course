
# Release Report - Campus Notify

## 1. Informasi Release Candidate

| Informasi | Detail |
|---|---|
| Nama Aplikasi | Campus Notify |
| Platform | Android |
| Version | 1.0.0 |
| Build Number | 2 |
| Version String | 1.0.0+2 |
| Branch | feat/week14-deployment-monitoring |
| Format Release | Android App Bundle (.aab) |
| Ukuran AAB | 49.6 MB |
| Firebase Project | campusnotify-ad735 |
| Status | Release Candidate |

File release:
`build/app/outputs/bundle/release/app-release.aab`

Commit Hash: Belum dicatat.

## 2. Perubahan pada Release Candidate

Perubahan dan konfigurasi yang dilakukan:

1. Menyiapkan konfigurasi release signing menggunakan upload keystore.
2. Menghubungkan aplikasi dengan Firebase menggunakan FlutterFire CLI.
3. Menambahkan Firebase Crashlytics untuk pencatatan error aplikasi.
4. Menambahkan Firebase Analytics untuk pencatatan event aplikasi.
5. Menambahkan konfigurasi penanganan error Flutter menggunakan `FlutterError.onError`.
6. Menambahkan penanganan error di luar Flutter menggunakan `PlatformDispatcher.instance.onError`.
7. Mendaftarkan Firebase Messaging background handler dengan konfigurasi Firebase yang sesuai.
8. Menambahkan event Analytics `js14_app_started` dengan parameter `screen_name: login`.

Event Analytics tersebut digunakan untuk mencatat aktivitas pembukaan aplikasi tanpa mengirimkan informasi pribadi pengguna.

## 3. Hasil Pemeriksaan dan Build

Pemeriksaan dilakukan secara lokal menggunakan Flutter.

| Pemeriksaan | Hasil |
|---|---|
| `flutter pub get` | PASS |
| `dart format lib/main.dart` | PASS |
| `dart format lib/messaging/push_service.dart` | PASS |
| `flutter analyze --fatal-infos` | PASS |
| `flutter test` | PASS |
| `flutter build appbundle --release` | PASS |
| Verifikasi AAB signing | PASS |

Hasil analisis:
`No issues found!`

Hasil unit testing:
Seluruh pengujian berhasil dilewati.

Hasil release build:
AAB berhasil dibuat dengan ukuran 49.6 MB.

### Signing Verification

Verifikasi dilakukan menggunakan perintah:

`keytool -printcert -jarfile build/app/outputs/bundle/release/app-release.aab`

Hasil:
- Signature Algorithm: SHA256withRSA
- Public Key: RSA 2048-bit
- SHA1: 30:20:92:5F:F4:D2:73:AA:65:F7:23:33:83:B7:AF:26:46:44:31:C9
- SHA256: 34:80:3B:FB:75:9B:00:93:DB:9E:63:EE:30:59:DC:DC:70:15:5B:F9:E1:8A:BC:8F:30:55:D5:EB:38:5D:1C:D9

Sertifikat AAB sesuai dengan upload keystore yang telah dibuat sebelumnya.

Catatan:
Build menampilkan peringatan terkait Kotlin Gradle Plugin dan deprecated API. Peringatan tersebut tidak menyebabkan kegagalan proses build.

## 4. Firebase Crashlytics dan Analytics

Firebase telah dikonfigurasi menggunakan project `campusnotify-ad735`.

Paket yang digunakan:
- firebase_core
- firebase_crashlytics
- firebase_analytics

Konfigurasi Crashlytics:
- Firebase Crashlytics telah ditambahkan ke dependencies.
- Gradle Crashlytics plugin telah dikonfigurasi.
- Flutter error handler telah diarahkan ke Firebase Crashlytics.
- Platform dispatcher error handler telah dikonfigurasi untuk mencatat error fatal.

Konfigurasi Analytics:
- Firebase Analytics telah ditambahkan.
- Event `js14_app_started` telah ditambahkan pada proses awal aplikasi.
- Parameter event yang dikirim adalah `screen_name` dengan nilai `login`.

### Hasil Verifikasi Telemetry

Firebase Console berhasil diakses setelah mengaktifkan Multi-Factor Authentication (2SV).

Halaman Crashlytics untuk aplikasi Android berhasil dibuka. Namun, pengiriman error uji dan event Analytics belum dapat diverifikasi melalui dashboard karena pengujian menggunakan perangkat Android atau emulator belum dilakukan.

Dengan demikian, integrasi kode telah dikonfigurasi, tetapi penerimaan telemetry oleh Firebase belum dinyatakan berhasil.

## 5. Distribusi Internal

Release candidate telah berhasil dibuat dalam format Android App Bundle.

Namun, distribusi melalui Google Play Console Internal Testing maupun Firebase App Distribution belum dilakukan.

Pengujian instalasi oleh tester juga belum dilaksanakan karena keterbatasan perangkat pengujian.

Bukti yang tersedia:
- AAB release berhasil dibuat.
- Signature AAB berhasil diverifikasi.
- Konfigurasi Firebase berhasil dibuat.
- Firebase Console berhasil diakses.

Status distribusi: Belum dilakukan.

## 6. Temuan dan Dampak

### Temuan

1. Seluruh pemeriksaan kode berhasil tanpa error analisis.
2. Seluruh unit test berhasil dilewati.
3. Release AAB berhasil dibangun.
4. Upload signing berhasil diverifikasi.
5. Integrasi Firebase Crashlytics dan Analytics telah ditambahkan.
6. Belum tersedia data crash dan event Analytics yang terverifikasi pada dashboard.
7. Belum dilakukan pengujian aplikasi pada perangkat Android secara langsung.

### Dampak

Aplikasi telah memiliki kandidat release yang dapat digunakan untuk tahap pengujian berikutnya. Namun, kualitas aplikasi pada kondisi penggunaan perangkat nyata dan keberhasilan pengiriman telemetry belum dapat dipastikan.

## 7. Keputusan Release

Keputusan: HOLD - Belum memperluas distribusi beta.

Alasan:
- Pengujian pada perangkat Android belum dilakukan.
- Pengiriman laporan error ke Crashlytics belum diverifikasi.
- Event Analytics belum diverifikasi melalui dashboard.
- Belum ada bukti instalasi dan pengujian dari tester.

Keputusan ini diambil untuk menghindari perluasan distribusi sebelum fungsi utama aplikasi dan monitoring dapat diverifikasi.

## 8. Langkah Berikutnya

1. Menjalankan aplikasi pada perangkat Android yang tersedia.
2. Memastikan event Analytics muncul pada Firebase.
3. Mengirim satu error non-fatal buatan untuk menguji Crashlytics.
4. Memeriksa versi aplikasi, informasi perangkat, dan stack trace pada dashboard.
5. Melakukan pengujian alur utama aplikasi.
6. Menyiapkan distribusi internal setelah pengujian berhasil.
7. Mencatat laporan bug berdasarkan versi aplikasi, perangkat, langkah reproduksi, hasil yang diharapkan, dan hasil aktual.

## 9. Penggunaan AI

ChatGPT digunakan sebagai asisten dalam proses:
- Membantu konfigurasi Firebase dan FlutterFire.
- Membantu integrasi Crashlytics dan Analytics.
- Membantu penyesuaian konfigurasi Gradle.
- Membantu memberikan perintah untuk pemeriksaan dan build release.

Saran AI diverifikasi melalui:
- `flutter analyze --fatal-infos`
- `flutter test`
- `flutter build appbundle --release`
- Verifikasi signature menggunakan `keytool`.

Tidak ada log yang mengandung kredensial, token, email, atau data pribadi pengguna yang diberikan untuk analisis AI.

## 10. Kesimpulan

Proses persiapan release candidate Campus Notify berhasil dilakukan. Aplikasi telah berhasil melewati pemeriksaan analisis kode, unit testing, release build, dan verifikasi signing.

Firebase Crashlytics dan Analytics telah diintegrasikan pada kode aplikasi. Akan tetapi, pengujian telemetry dan distribusi internal masih memerlukan perangkat Android untuk memperoleh bukti pengujian secara langsung.

Oleh karena itu, release candidate dinyatakan siap untuk tahap pengujian perangkat dan verifikasi monitoring berikutnya, tetapi belum direkomendasikan untuk perluasan distribusi beta.

