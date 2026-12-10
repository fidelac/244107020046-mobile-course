# Risk Register – Campus Notify

## 1. Skala Penilaian Risiko

Penilaian risiko menggunakan dua parameter, yaitu kemungkinan terjadinya ancaman (*Likelihood*) dan dampak yang ditimbulkan (*Impact*).

### Likelihood

| Nilai | Kategori | Keterangan |
|---|---|---|
| 1 | Low | Kemungkinan terjadi rendah |
| 2 | Medium | Memiliki kemungkinan terjadi |
| 3 | High | Kemungkinan terjadi tinggi |

### Impact

| Nilai | Kategori | Keterangan |
|---|---|---|
| 1 | Low | Dampak terbatas pada fungsi tertentu |
| 2 | Medium | Mengganggu beberapa fungsi atau data aplikasi |
| 3 | High | Berpotensi menyebabkan kebocoran data atau penyalahgunaan akses |

### Tingkat Risiko

Nilai risiko dihitung menggunakan rumus:

**Risk Score = Likelihood × Impact**

| Skor | Tingkat Risiko |
|---|---|
| 1–2 | Low |
| 3–4 | Medium |
| 6–9 | High |

## 2. Daftar Risiko

| ID | Risiko | Likelihood | Impact | Skor | Tingkat |
|---|---|---:|---:|---:|---|
| R-01 | Penyalahgunaan token autentikasi | 2 | 3 | 6 | High |
| R-02 | Penghapusan data penyimpanan yang tidak sesuai | 2 | 2 | 4 | Medium |
| R-03 | Manipulasi payload rute notifikasi | 2 | 2 | 4 | Medium |
| R-04 | Penyadapan komunikasi melalui HTTP | 2 | 3 | 6 | High |
| R-05 | Penyalahgunaan endpoint API | 2 | 3 | 6 | High |
| R-06 | Kebocoran informasi melalui log | 2 | 2 | 4 | Medium |
| R-07 | Penyalahgunaan konfigurasi Firebase | 2 | 3 | 6 | High |

Catatan: Penilaian di atas merupakan penilaian risiko awal berdasarkan potensi ancaman dan kondisi implementasi yang tersedia, bukan hasil eksploitasi atau pengujian penetrasi.

## 3. Rencana Mitigasi dan Status

| ID | Tindakan Mitigasi | Status |
|---|---|---|
| R-01 | Menggunakan secure storage untuk menyimpan token dan membatasi akses melalui TokenStore | Diterapkan pada sisi aplikasi |
| R-02 | Menghapus token berdasarkan key tertentu dan tidak menggunakan `deleteAll()` | Selesai |
| R-03 | Memvalidasi rute notifikasi menggunakan `routeFromMessage()` | Selesai |
| R-04 | Menonaktifkan cleartext traffic melalui Android Manifest | Selesai |
| R-05 | Menerapkan autentikasi dan otorisasi pada backend ketika API nyata tersedia | Belum diverifikasi |
| R-06 | Menghindari pencatatan token, password, dan informasi sensitif dalam log | Pemeriksaan terbatas |
| R-07 | Memeriksa Firebase Security Rules serta membatasi penggunaan API key | Belum diverifikasi |

## 4. Evaluasi Risiko Setelah Mitigasi

Beberapa risiko telah dikurangi melalui perbaikan pada sisi aplikasi. Namun, risiko yang berkaitan dengan backend, konfigurasi Firebase, dan pengujian perangkat belum dapat dinyatakan selesai karena belum diverifikasi secara langsung.

| ID | Risiko | Evaluasi |
|---|---|---|
| R-01 | Penyalahgunaan token | Penyimpanan token telah menggunakan secure storage, tetapi validasi token pada server belum diverifikasi |
| R-02 | Penghapusan data yang tidak sesuai | Risiko berkurang setelah fungsi clear() dibatasi pada key token |
| R-03 | Manipulasi payload notifikasi | Risiko berkurang setelah validasi rute diterapkan |
| R-04 | Penyadapan komunikasi HTTP | Cleartext traffic telah dinonaktifkan pada konfigurasi Android |
| R-05 | Penyalahgunaan endpoint API | Belum dapat dievaluasi karena backend masih berupa placeholder |
| R-06 | Kebocoran informasi melalui log | Pemeriksaan kode telah dilakukan, tetapi belum mencakup seluruh kemungkinan sumber log |
| R-07 | Penyalahgunaan konfigurasi Firebase | Belum dapat dievaluasi karena Firebase Security Rules belum diperiksa |

## 5. Kesimpulan

Risk register menunjukkan bahwa risiko keamanan Campus Notify berkaitan dengan pengelolaan token, data lokal, navigasi notifikasi, komunikasi jaringan, endpoint API, logging, dan konfigurasi Firebase.

Tiga perbaikan utama telah diterapkan pada aplikasi, yaitu pembatasan penghapusan token, validasi rute notifikasi, dan penonaktifan cleartext traffic.

Risiko yang membutuhkan pemeriksaan backend dan konfigurasi Firebase tetap dicatat sebagai pekerjaan lanjutan. Dengan demikian, status risiko tidak dinyatakan seluruhnya selesai hanya berdasarkan pengujian pada sisi aplikasi.
