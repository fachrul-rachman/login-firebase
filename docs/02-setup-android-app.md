# 02 - Setup Android App di Firebase

Pada langkah ini kita akan mendaftarkan aplikasi Android ke Firebase, menambahkan SHA key, dan mengunduh `google-services.json` untuk integrasi ke Flutter.

---

## 1. Tambahkan aplikasi Android ke Firebase
1. Buka [Firebase Console](https://console.firebase.google.com/) dan pilih project yang sudah dibuat pada langkah sebelumnya.
2. Masuk ke **Project settings** (ikon roda gigi di kiri atas) → tab **General**.
3. Klik tombol **Add app** → pilih ikon Android.
4. Isi form:
    - **Android package name**  
      Wajib sama dengan `applicationId` di file `android/app/build.gradle`.  
      Contoh:
      ```gradle
      defaultConfig {
          applicationId "com.example.googlelogin"
      }
      ```
    - **App nickname** → opsional, bebas.
    - **Debug signing certificate SHA-1** → nanti kita tambahkan di langkah berikut.
5. Klik **Register app**.

---

## 2. Mendapatkan SHA-1 dan SHA-256
Firebase memerlukan **SHA-1** dan **SHA-256** untuk verifikasi Google Sign-In.

1. Buka terminal di root folder project Flutter.
2. Masuk ke folder `android`:
   ```bash
   cd android
   ```
3. Jalankan perintah:

   ```bash
   ./gradlew signingReport
   ```

   > Di Windows:
   > ```bash
   > gradlew signingReport
   > ```
4. Lihat output di terminal, cari bagian:
   ```
   Variant: debug
   Config: debug
   Store: ...
   SHA1:  12:34:56:78:...
   SHA-256:  AB:CD:EF:...
   ```
5. **Salin SHA1 dan SHA-256** tersebut.

> ⚠️ **Catatan:**
> * SHA untuk **debug** hanya berlaku saat development.
> * Jika nanti membuat **release keystore**, ulangi langkah ini untuk release dan tambahkan fingerprint-nya juga di Firebase.

---

## 3. Menambahkan SHA ke Firebase

1. Kembali ke **Firebase Console** → **Project settings** → **General**.
2. Di bagian **Your apps**, pilih aplikasi Android yang sudah dibuat.
3. Scroll ke **SHA certificate fingerprints**.
4. Klik **Add fingerprint**.
5. Masukkan **SHA-1** → klik **Save**.
6. Ulangi untuk **SHA-256** → klik **Save**.

---

## 4. Mengunduh `google-services.json`

1. Masih di halaman app Android di Firebase, klik tombol **Download google-services.json**.
2. Simpan file tersebut di folder:
   ```
   android/app/google-services.json
   ```

---

## 5. Aktifkan Google Services di Gradle

Agar Firebase dapat membaca konfigurasi, aktifkan plugin Google Services:

### a) File `android/build.gradle` (Project-level)
Pastikan ada baris ini di `dependencies`:
```gradle
classpath 'com.google.gms:google-services:4.4.0'
```

### b) File `android/app/build.gradle` (App-level)
Tambahkan di **baris paling bawah** file:
```gradle
apply plugin: 'com.google.gms.google-services'
```

---

## 6. Verifikasi

* Pastikan `google-services.json` ada di `android/app/`.
* Pastikan **SHA-1** dan **SHA-256** sudah tersimpan di Firebase Console.
* Lanjut ke [03-web-client-id.md](03-web-client-id.md) untuk mengambil Web Client ID.
