

# 03 - Mendapatkan Web Client ID (Wajib untuk google\_sign\_in v7.x – Android)

Plugin `google_sign_in` versi 7.x di Android **wajib** menggunakan `serverClientId` (OAuth Client ID tipe **Web**) agar login tidak error (`clientConfigurationError`) dan supaya `idToken` bisa diambil dengan stabil.

---

## A. Ambil Web Client ID dari Google Cloud Console

1. Buka **Google Cloud Console** → menu **APIs & Services** → **Credentials**.
   Pastikan **Project** yang dipilih sama dengan project Firebase yang kamu pakai.

2. Cari di bagian **OAuth 2.0 Client IDs** item yang **Type = Web application**.
   Biasanya namanya **“Web client (auto created by Google Service)”**.

3. Jika belum ada, buat baru:

    * Klik **Create Credentials** → **OAuth client ID**.
    * Application type: **Web application**.
    * Klik **Create**.

4. Salin **Client ID** yang formatnya seperti ini:
   `1234567890-xxxxxxxxxxxxxxxxxxxxxxxxxxxx.apps.googleusercontent.com`

---

## B. Pasang di kode Flutter

Masukkan Web Client ID tersebut ke `serverClientId` saat inisialisasi plugin Google Sign-In, biasanya di `main()` sebelum `runApp()`.

Contoh:

* Panggil `GoogleSignIn.instance.initialize(serverClientId: 'WEB_CLIENT_ID')`
* Pastikan hanya dipanggil sekali saat aplikasi dimulai.

---

## C. Verifikasi

* Jalankan aplikasi dan tekan tombol **Sign in with Google**.
* Muncul account picker → pilih akun → login berhasil tanpa snackbar error `clientConfigurationError`.
* Di Firebase Console → Authentication → Users, user akan muncul.

---

## D. Catatan penting

* **Yang dipakai adalah Web Client ID**, bukan Android Client ID.
* `idToken` yang null biasanya karena `serverClientId` belum diisi atau salah.
* Pastikan project di Google Cloud Console sama dengan project Firebase.
* Jika ganti project atau buat baru, update juga `serverClientId`.

---
