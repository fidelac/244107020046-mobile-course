# Threat Model – Campus Notify

## 1. Gambaran Umum Sistem

Campus Notify merupakan aplikasi mobile berbasis Flutter yang menyediakan fitur autentikasi, informasi pengumuman, notifikasi, dan AI Assistant.

Aplikasi menggunakan Firebase untuk layanan pendukung seperti Firebase Cloud Messaging (FCM), Analytics, dan Crashlytics. Pengelolaan sesi autentikasi dilakukan melalui `AuthRepository` dan `TokenStore`.

Pada implementasi saat ini, autentikasi masih menggunakan mekanisme mock dan alamat API pada `ApiClient` masih berupa placeholder. Oleh karena itu, ancaman yang berkaitan dengan backend dan validasi token server dibahas sebagai potensi risiko, bukan sebagai kerentanan yang telah terbukti.

## 2. Aset yang Perlu Dilindungi

| No. | Aset | Lokasi/Komponen | Kepentingan |
|---|---|---|---|
| 1 | Access token | `TokenStore` | Menjaga sesi autentikasi pengguna |
| 2 | Refresh token | `TokenStore` | Memperbarui sesi autentikasi |
| 3 | Data autentikasi | `AuthRepository` dan `AuthProvider` | Mengelola proses login dan status sesi |
| 4 | Data pengumuman | Fitur pengumuman | Menjaga informasi yang ditampilkan kepada pengguna |
| 5 | Payload notifikasi | Firebase Messaging dan local notifications | Menjaga navigasi dari notifikasi tetap sesuai rute aplikasi |
| 6 | Konfigurasi Firebase | `firebase_options.dart` | Menghubungkan aplikasi dengan layanan Firebase |
| 7 | Data lokal aplikasi | SQLite dan secure storage | Menjaga data yang disimpan pada perangkat |

## 3. Komponen dan Titik Masuk Sistem

| Komponen | Fungsi | Potensi Titik Masuk |
|---|---|---|
| Login | Memproses autentikasi pengguna | Input email dan password |
| AuthProvider | Mengelola status autentikasi | Perubahan status sesi |
| AuthRepository | Menangani proses login dan refresh | Proses autentikasi |
| TokenStore | Menyimpan dan membaca token | Operasi penyimpanan token |
| ApiClient | Mengelola komunikasi HTTP | Request dan response API |
| Firebase Messaging | Menerima notifikasi | Payload FCM |
| Local Notifications | Menampilkan notifikasi lokal | Payload notifikasi |
| Route Parser | Memvalidasi rute dari notifikasi | Nilai route pada payload |
| SQLite | Menyimpan data lokal | Operasi baca dan tulis database |

## 4. Identifikasi Potensi Ancaman

| No. | Ancaman | Komponen Terdampak | Dampak Potensial |
|---|---|---|---|
| 1 | Penyalahgunaan token autentikasi | TokenStore | Sesi pengguna dapat disalahgunakan apabila token diperoleh pihak lain |
| 2 | Penghapusan data penyimpanan yang tidak sesuai | TokenStore | Data lain yang tersimpan dapat ikut terhapus |
| 3 | Manipulasi payload notifikasi | Firebase Messaging dan Route Parser | Pengguna dapat diarahkan ke rute yang tidak diharapkan |
| 4 | Penggunaan koneksi HTTP tanpa enkripsi | ApiClient dan konfigurasi Android | Data komunikasi berisiko disadap atau dimodifikasi |
| 5 | Penyalahgunaan endpoint API | ApiClient dan backend | Request tidak sah dapat memengaruhi data atau layanan |
| 6 | Kebocoran informasi melalui log | Logging dan Crashlytics | Informasi sensitif berpotensi terekspos apabila dicatat tanpa penyaringan |
| 7 | Penyalahgunaan konfigurasi Firebase | Firebase Configuration | Layanan Firebase berpotensi disalahgunakan jika aturan akses tidak dikonfigurasi dengan benar |

## 5. Mitigasi Keamanan

| No. | Ancaman | Mitigasi |
|---|---|---|
| 1 | Penyalahgunaan token | Menggunakan `flutter_secure_storage` untuk penyimpanan token dan membatasi akses token melalui `TokenStore` |
| 2 | Penghapusan data yang tidak sesuai | Menghapus token berdasarkan key tertentu, bukan menggunakan `deleteAll()` |
| 3 | Manipulasi payload notifikasi | Memvalidasi rute melalui `routeFromMessage()` sebelum navigasi |
| 4 | Koneksi HTTP tanpa enkripsi | Mengatur `android:usesCleartextTraffic="false"` dan menggunakan HTTPS untuk komunikasi jaringan |
| 5 | Penyalahgunaan endpoint API | Memerlukan autentikasi dan otorisasi pada backend ketika layanan API nyata diterapkan |
| 6 | Kebocoran informasi melalui log | Menghindari pencatatan token, password, dan informasi sensitif pada log |
| 7 | Penyalahgunaan Firebase | Memeriksa Firebase Security Rules dan membatasi penggunaan API key sesuai kebutuhan layanan |

## 6. Asumsi dan Batasan

Threat model ini disusun berdasarkan kode dan konfigurasi aplikasi yang tersedia dengan batasan berikut:

1. Proses autentikasi saat ini masih menggunakan mock pada `AuthRepository`.
2. Base URL pada `ApiClient` masih berupa placeholder `https://example-campus-api.test`.
3. Validasi token dan otorisasi pada backend belum dapat diverifikasi.
4. Firebase Security Rules belum diperiksa dalam proses ini.
5. Pengujian keamanan jaringan pada perangkat fisik belum dilakukan.
6. Ancaman yang diidentifikasi merupakan potensi risiko dan tidak seluruhnya merupakan kerentanan yang telah terbukti.

## 7. Kesimpulan

Threat modeling mengidentifikasi token autentikasi, data lokal, payload notifikasi, konfigurasi Firebase, dan komunikasi jaringan sebagai aset yang perlu diperhatikan dalam keamanan Campus Notify.

Potensi ancaman mencakup penyalahgunaan token, manipulasi rute notifikasi, penghapusan data yang tidak sesuai, koneksi tanpa enkripsi, dan penyalahgunaan layanan Firebase.

Beberapa mitigasi telah diterapkan pada sisi aplikasi, yaitu penyimpanan token yang lebih terkontrol, validasi rute notifikasi, dan penolakan cleartext traffic. Pemeriksaan backend dan konfigurasi Firebase masih menjadi bagian yang perlu diverifikasi lebih lanjut.
