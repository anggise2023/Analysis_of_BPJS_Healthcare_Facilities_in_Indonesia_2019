# Firebase Setup Guide untuk CanvasserGo

Panduan lengkap untuk mengkonfigurasi Firebase di aplikasi CanvasserGo.

## 📋 Langkah-langkah Setup

### 1. Buat Project Firebase

1. Buka [Firebase Console](https://console.firebase.google.com/)
2. Klik **"Add project"** atau **"Tambah project"**
3. Masukkan nama project: **CanvasserGo** (atau nama lain sesuai keinginan)
4. (Opsional) Aktifkan Google Analytics
5. Pilih akun Analytics atau buat baru
6. Klik **"Create project"**
7. Tunggu hingga project selesai dibuat

### 2. Setup Authentication

1. Di sidebar kiri, klik **"Authentication"**
2. Klik **"Get started"**
3. Pilih tab **"Sign-in method"**
4. Klik **"Email/Password"**
5. Toggle **"Enable"** untuk mengaktifkan
6. Klik **"Save"**

### 3. Setup Firestore Database

1. Di sidebar kiri, klik **"Firestore Database"**
2. Klik **"Create database"**
3. Pilih mode:
   - **Test mode** (untuk development) - Data dapat diakses selama 30 hari
   - **Production mode** (untuk production) - Perlu konfigurasi security rules
4. Pilih lokasi server (pilih yang terdekat dengan pengguna):
   - `asia-southeast1` (Singapore) - Untuk Indonesia
   - `asia-southeast2` (Jakarta) - Untuk Indonesia
5. Klik **"Enable"**

### 4. Setup Android App

#### A. Tambah Android App ke Firebase

1. Di Firebase Console, klik ikon **Android** (atau **"Add app"**)
2. Masukkan informasi:
   - **Android package name**: `com.example.canvasser_go`
   - **App nickname** (opsional): CanvasserGo
   - **Debug signing certificate SHA-1** (opsional, untuk development)
3. Klik **"Register app"**

#### B. Download google-services.json

1. Download file **google-services.json**
2. Letakkan file di folder: `android/app/google-services.json`

```
canvasser_go/
└── android/
    └── app/
        └── google-services.json  ← Letakkan di sini
```

#### C. Verifikasi Konfigurasi

File-file berikut sudah dikonfigurasi dalam project:

**android/build.gradle** - Sudah ada:
```gradle
classpath 'com.google.gms:google-services:4.4.0'
```

**android/app/build.gradle** - Sudah ada:
```gradle
apply plugin: 'com.google.gms.google-services'
dependencies {
    implementation 'com.google.firebase:firebase-bom:32.7.0'
}
```

### 5. Firestore Security Rules

Untuk production, update security rules di Firestore:

1. Buka **Firestore Database** > **Rules**
2. Ganti rules dengan:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Allow users to read/write only their own data
    match /users/{userId}/{document=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

3. Klik **"Publish"**

### 6. Buat User Test

Untuk testing aplikasi, buat user test:

1. Buka **Authentication** > **Users**
2. Klik **"Add user"**
3. Masukkan:
   - **Email**: test@canvassergo.com
   - **Password**: test123456
4. Klik **"Add user"**

## 🔧 Troubleshooting

### Error: google-services.json not found

**Solusi:**
- Pastikan file `google-services.json` ada di `android/app/`
- Jangan letakkan di folder lain
- Restart IDE dan rebuild project

### Error: Default FirebaseApp is not initialized

**Solusi:**
```bash
flutter clean
flutter pub get
flutter run
```

### Error: Multidex issue

**Solusi:** Sudah ditangani di `android/app/build.gradle`:
```gradle
defaultConfig {
    multiDexEnabled true
}
```

### Permission Denied di Firestore

**Solusi:**
- Pastikan user sudah login
- Cek security rules di Firestore
- Untuk development, gunakan test mode

## 📊 Struktur Database

Aplikasi akan membuat struktur database seperti ini:

```
Firestore Database
└── users/
    └── {userId}/
        ├── customers/
        │   └── {customerId}
        │       ├── name: "PT. ABC"
        │       ├── address: "Jl. Sudirman No. 123"
        │       ├── status: "Belum dikunjungi"
        │       └── createdAt: timestamp
        └── visits/
            └── {visitId}
                ├── customerId: "abc123"
                ├── customerName: "PT. ABC"
                ├── status: "Berminat"
                ├── notes: "Tertarik dengan produk X"
                ├── timestamp: timestamp
                ├── latitude: -6.200000
                └── longitude: 106.816666
```

## 🔐 Best Practices

### Development
- Gunakan **Test mode** untuk Firestore
- Buat user test untuk development
- Jangan commit `google-services.json` ke git (sudah ada di .gitignore)

### Production
- Gunakan **Production mode** dengan security rules yang ketat
- Aktifkan App Check untuk keamanan tambahan
- Monitor usage di Firebase Console
- Setup backup untuk Firestore
- Gunakan Environment Variables untuk sensitive data

## 📱 Testing

Setelah setup selesai:

1. Run aplikasi:
```bash
flutter run
```

2. Login dengan user test yang sudah dibuat

3. Test fitur:
   - Tambah pelanggan
   - Catat kunjungan
   - Lihat riwayat

4. Cek data di Firebase Console > Firestore Database

## 🚀 Deploy ke Production

Sebelum deploy:

1. ✅ Update Firestore security rules
2. ✅ Ganti test mode ke production mode
3. ✅ Setup proper authentication
4. ✅ Test semua fitur
5. ✅ Build release APK:
```bash
flutter build apk --release
```

## 📞 Support

Jika mengalami masalah:
- Cek [Firebase Documentation](https://firebase.google.com/docs)
- Cek [FlutterFire Documentation](https://firebase.flutter.dev/)
- Buat issue di repository

---

**Happy Coding! 🚀**
