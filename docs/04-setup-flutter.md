# 04 - Setup Flutter Project

Tujuan langkah ini: menyiapkan proyek Flutter agar terhubung ke Firebase dan siap menggunakan Google Sign-In v7.x di Android — tanpa menampilkan potongan script/kode.

---

## 1) Prasyarat
- Flutter SDK terpasang dan bisa menjalankan proyek Android.
- Android Studio (atau minimal Android SDK & platform tools).
- Akun Firebase sudah dibuat dan app Android telah didaftarkan (lihat langkah 02).
- File `google-services.json` sudah berada di `android/app/`.

---

## 2) Tambahkan dependency yang dibutuhkan
- `firebase_core`
- `firebase_auth`
- `google_sign_in`

> Catatan: gunakan versi stabil terbaru yang kompatibel. Pastikan `google_sign_in` adalah v7.x.

---

## 3) Buat konfigurasi otomatis Firebase (flutterfire)
- Jalankan perintah konfigurasi untuk menghubungkan proyek Flutter dengan project Firebase yang sudah dibuat.
- Pilih project Firebase yang benar, target **Android**, dan pastikan opsi yang dihasilkan sesuai.
- Setelah sukses, pastikan file konfigurasi platform (`firebase_options.dart`) tersedia di folder `lib/`.

---

## 4) Konfigurasi Gradle Android
- Pastikan plugin **Google Services** sudah aktif di level **Project** dan **App**.
- Pastikan `minSdkVersion` memenuhi syarat paket Firebase/Google Sign-In modern.
- Sinkronkan project agar dependensi Android terunduh.

---

## 5) Inisialisasi Firebase di aplikasi
- Pada saat aplikasi start (sebelum widget pertama dijalankan), lakukan inisialisasi Firebase menggunakan opsi dari `firebase_options.dart`.
- Pastikan proses inisialisasi berjalan satu kali di awal aplikasi.

---

## 6) Inisialisasi Google Sign-In (WAJIB isi serverClientId)
- Inisialisasi Google Sign-In **sekali** saat startup.
- Isi `serverClientId` menggunakan **Web Client ID** yang diambil pada langkah 03.
- Inisialisasi dilakukan sebelum menampilkan UI login, agar tidak muncul `clientConfigurationError`.

---

## 7) Verifikasi integrasi
- Jalankan aplikasi di perangkat/emulator Android.
- Pastikan tidak ada error saat startup.
- Tekan tombol “Sign in with Google” di layar login (setelah dibuat pada langkah UI) dan pastikan Account Picker muncul.
- Setelah memilih akun, pastikan pengguna terautentikasi di Firebase (cek di Firebase Console → Authentication → Users).

---

## 8) Catatan untuk build Release
- Tambahkan **SHA-1 & SHA-256** dari keystore **release** ke Firebase (selain debug).
- Lakukan rebuild aplikasi rilis setelah menambahkan fingerprint (propagasi config bisa membutuhkan beberapa menit).
- Jika ganti package name atau project Firebase, ulangi proses konfigurasi.

---

## 9) Ringkasan yang harus “✅”
- Dependensi Flutter terkait Firebase & Google Sign-In terpasang.
- `google-services.json` berada di `android/app/`.
- `firebase_options.dart` ada di `lib/`.
- Plugin Google Services aktif di Gradle (Project & App).
- Firebase di-inisialisasi saat app start.
- Google Sign-In di-inisialisasi dengan **serverClientId (Web Client ID)**.
