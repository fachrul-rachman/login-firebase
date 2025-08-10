# 06 - Troubleshooting (Flutter + Firebase Google Sign-In v7.x, Android)

Dokumen ini merangkum masalah yang paling sering muncul, gejala yang terlihat, penyebab umum, dan langkah perbaikannya. Tidak ada potongan kode—hanya panduan praktis.

---

## 1) Error: `clientConfigurationError`
**Gejala**
- Snackbar/exception menyebut “clientConfigurationError”.
- Account picker tidak muncul, atau muncul lalu langsung gagal.

**Penyebab Umum**
- `serverClientId` (Web Client ID) belum diisi / salah project.
- Project di Google Cloud tidak sama dengan project di Firebase.

**Perbaikan**
- Ambil Web Client ID dari Google Cloud Console → Credentials → OAuth 2.0 Client IDs → Type “Web”.
- Pastikan project yang dipilih sama dengan project Firebase.
- Inisialisasi Google Sign-In sekali saat startup dengan Web Client ID tersebut.
- Uninstall app, jalankan ulang setelah mengubah konfigurasi.

---

## 2) Login sukses di debug, gagal di release
**Gejala**
- Debug berjalan baik, tetapi versi release gagal login / kembali ke layar login tanpa user.
- Di Firebase Console tab “Users”, user tidak bertambah saat memakai app release.

**Penyebab Umum**
- SHA-1 / SHA-256 keystore **release** belum ditambahkan di Firebase.
- `google-services.json` di build release tidak terupdate.

**Perbaikan**
- Tambahkan SHA-1 dan SHA-256 release di Firebase Project Settings → General → App Android.
- Unduh ulang `google-services.json` jika perlu dan pastikan berada di `android/app/`.
- Tunggu beberapa menit agar konfigurasi propagasi, lalu build ulang release.
- Uninstall app sebelum memasang build baru.

---

## 3) `idToken` tidak tersedia (null) saat autentikasi
**Gejala**
- Autentikasi Google berjalan, tetapi Firebase gagal karena token tidak ada.
- Terkadang hanya terjadi di beberapa perangkat.

**Penyebab Umum**
- Tidak menggunakan `serverClientId` (Web Client ID) saat inisialisasi di Android v7.x.
- Salah memilih Client ID (menggunakan Android Client ID, bukan Web).

**Perbaikan**
- Gunakan Web Client ID yang benar (lihat langkah “Mendapatkan Web Client ID”).
- Pastikan hanya ada satu proses inisialisasi dan dilakukan sebelum tombol login ditekan.

---

## 4) Tidak muncul Account Picker (tetap masuk akun lama / tidak ada UI)
**Gejala**
- Tombol login ditekan, tetapi tidak ada pilihan akun.
- Selalu masuk ke akun tertentu tanpa diminta memilih.

**Penyebab Umum**
- Sesi sebelumnya masih tersimpan (Credential Manager).
- Aplikasi Google Play Services/akun di perangkat “menempel”.

**Perbaikan**
- Lakukan sign-out dari aplikasi, lalu coba login lagi.
- Hapus data app (clear storage) atau uninstall → install ulang.
- Jika perlu, hapus akun Google dari perangkat sementara (pengujian).

---

## 5) Gagal login dengan pesan “DEVELOPER_ERROR” / “ERROR 10”
**Gejala**
- Pesan generik pengembang atau kode “10”.

**Penyebab Umum**
- Fingerprint SHA tidak cocok dengan yang ada di Firebase.
- Package name berbeda antara app dan yang terdaftar di Firebase.
- Support email di Authentication belum diisi.

**Perbaikan**
- Verifikasi package name di Firebase = `applicationId` aktual di Gradle.
- Tambahkan SHA-1 dan SHA-256 yang tepat (debug/release sesuai build yang dipakai).
- Pastikan Google Sign-in provider di Firebase “Enabled” dan Support email terisi.

---

## 6) “Network error”, stuck loading, atau waktu tunggu habis
**Gejala**
- Spinner terus berputar saat login.
- Kadang gagal di jaringan tertentu saja.

**Penyebab Umum**
- Koneksi perangkat diblokir (DNS/Firewall/Proxy).
- Google Play Services usang / WebView bermasalah.

**Perbaikan**
- Coba jaringan lain (Wi-Fi vs seluler), nonaktifkan VPN/Proxy.
- Update Google Play Services dan Android System WebView.
- Reboot perangkat lalu coba lagi.

---

## 7) “The caller is not authorized” atau user tidak tercatat di Firebase
**Gejala**
- Setelah memilih akun, user tidak muncul di Firebase Auth → Users.
- Pesan otorisasi di logcat.

**Penyebab Umum**
- Project Firebase yang digunakan di aplikasi berbeda dengan yang dikonfigurasi (mismatch).
- `google-services.json` bukan milik project yang sama.

**Perbaikan**
- Pastikan `google-services.json` milik project Firebase yang benar.
- Pastikan inisialisasi Firebase menggunakan konfigurasi yang sesuai (file opsi platform hasil FlutterFire).
- Jika memiliki beberapa project (dev/staging/prod), cek kembali mana yang aktif.

---

## 8) Crash atau exception lain setelah memilih akun (Android 14+)
**Gejala**
- Aplikasi crash segera setelah account picker.
- Hanya terjadi di perangkat Android baru.

**Penyebab Umum**
- Versi plugin lama / dependensi Android tidak kompatibel.
- Masalah kompatibilitas dengan Credential Manager.

**Perbaikan**
- Gunakan versi terbaru stabil dari plugin terkait (Google Sign-In, Firebase).
- Pastikan Android Gradle Plugin dan compile/target SDK sesuai rekomendasi terbaru.
- Bersihkan proyek, uninstall app, lalu pasang lagi.

---

## 9) Latensi tinggi saat login (lama)
**Gejala**
- Account picker cepat, tetapi menyelesaikan autentikasi memakan waktu lama.

**Penyebab Umum**
- Koneksi lambat, cold start, atau proses sinkronisasi Play Services.

**Perbaikan**
- Uji di jaringan berbeda.
- Lakukan satu kali login, lalu coba ulang (warm path kadang lebih cepat).
- Hindari memanggil inisialisasi berkali-kali; lakukan sekali saat startup.

---

## 10) Checklist “sanity” (sebelum bertanya/mengecek lebih jauh)
- Google provider **Enabled** di Firebase Auth, **Support email** terisi.
- `serverClientId` (Web Client ID) sudah diisi saat inisialisasi Google Sign-In.
- SHA-1 dan SHA-256 **debug** dan/atau **release** sudah ditambahkan sesuai build yang dipakai.
- `google-services.json` berada di `android/app/` dan berasal dari project Firebase yang benar.
- Package name di Firebase = `applicationId` di Gradle.
- App di-uninstall setelah perubahan konfigurasi penting, lalu install ulang.
- Versi plugin & Android toolchain cukup baru/kompatibel.

---

## 11) Mengumpulkan bukti saat melapor masalah
Saat masih gagal, sertakan hal berikut agar diagnosa cepat:
- Tangkapan layar snackbar/exception yang tampil.
- Pesan log penting dari `flutter run` atau `logcat` (potong secukupnya, bagian error).
- Informasi build: debug/release, device/Android versi, versi plugin.
- Konfirmasi bahwa Web Client ID yang dipakai berasal dari project yang sama dengan Firebase.

---
