# CanvasserGo

Aplikasi mobile untuk membantu tim sales lapangan mencatat hasil kunjungan pelanggan dengan fitur GPS tracking otomatis.

## 📱 Fitur Utama

- ✅ **Login dengan Email & Password** - Autentikasi aman dengan Firebase Auth
- ✅ **Remember Me** - Tidak perlu login ulang setiap hari
- ✅ **Daftar Pelanggan** - Kelola data pelanggan dengan mudah
- ✅ **Form Kunjungan** - Catat hasil kunjungan dengan cepat
- ✅ **GPS Auto-Capture** - Lokasi tersimpan otomatis saat kunjungan
- ✅ **Riwayat Kunjungan** - Lihat semua kunjungan yang telah dilakukan
- ✅ **Status Tracking** - Pantau status setiap pelanggan
- ✅ **Bottom Navigation** - Navigasi mudah antar halaman

## 🎨 Desain

- Warna cerah dan kontras untuk penggunaan outdoor
- Tombol besar dengan spacing lebar
- Material Design 3
- Responsive untuk berbagai ukuran layar
- Bottom navigation bar untuk akses cepat

## 🛠️ Teknologi

- **Framework**: Flutter 3.x
- **Backend**: Firebase (Firestore, Authentication)
- **GPS**: Geolocator
- **State Management**: StatefulWidget
- **Storage**: SharedPreferences

## 📋 Prasyarat

Sebelum memulai, pastikan Anda telah menginstal:

- Flutter SDK (3.0.0 atau lebih baru)
- Dart SDK
- Android Studio / Xcode (untuk emulator)
- Firebase CLI (opsional, untuk konfigurasi otomatis)

## 🚀 Instalasi

### 1. Clone atau Download Project

```bash
cd canvasser_go
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Setup Firebase

#### A. Buat Project Firebase

1. Buka [Firebase Console](https://console.firebase.google.com/)
2. Klik "Add project" atau "Tambah project"
3. Beri nama project (contoh: "CanvasserGo")
4. Ikuti wizard setup hingga selesai

#### B. Aktifkan Firebase Authentication

1. Di Firebase Console, buka **Authentication**
2. Klik tab **Sign-in method**
3. Aktifkan **Email/Password**
4. Klik **Save**

#### C. Buat Firestore Database

1. Di Firebase Console, buka **Firestore Database**
2. Klik **Create database**
3. Pilih **Start in test mode** (untuk development)
4. Pilih lokasi server (pilih yang terdekat)
5. Klik **Enable**

#### D. Setup Firebase untuk Android

1. Di Firebase Console, klik ikon Android
2. Masukkan package name: `com.example.canvasser_go`
3. Download file `google-services.json`
4. Letakkan file tersebut di: `android/app/google-services.json`

5. Edit file `android/build.gradle`:

```gradle
buildscript {
    dependencies {
        // Add this line
        classpath 'com.google.gms:google-services:4.3.15'
    }
}
```

6. Edit file `android/app/build.gradle`:

```gradle
// Add at the bottom of the file
apply plugin: 'com.google.gms.google-services'

android {
    defaultConfig {
        applicationId "com.example.canvasser_go"
        minSdkVersion 21  // Important: minimum SDK 21
        targetSdkVersion 33
    }
}
```

#### E. Setup Firebase untuk iOS (Opsional)

1. Di Firebase Console, klik ikon iOS
2. Masukkan bundle ID: `com.example.canvasserGo`
3. Download file `GoogleService-Info.plist`
4. Buka Xcode, drag file tersebut ke folder `Runner`

### 4. Konfigurasi Permissions

File `AndroidManifest.xml` sudah dikonfigurasi dengan permissions:
- `ACCESS_FINE_LOCATION` - GPS akurat
- `ACCESS_COARSE_LOCATION` - GPS kasar
- `INTERNET` - Koneksi Firebase

### 5. Buat User Test (Opsional)

Untuk testing, buat user di Firebase Console:

1. Buka **Authentication** > **Users**
2. Klik **Add user**
3. Masukkan email dan password
4. Klik **Add user**

Atau gunakan fitur sign up di aplikasi (jika diaktifkan).

## ▶️ Menjalankan Aplikasi

### Development Mode

```bash
# Jalankan di emulator/device
flutter run

# Atau pilih device spesifik
flutter devices
flutter run -d <device_id>
```

### Build APK (Release)

```bash
# Build APK
flutter build apk --release

# APK akan tersimpan di: build/app/outputs/flutter-apk/app-release.apk
```

### Build App Bundle (untuk Play Store)

```bash
flutter build appbundle --release
```

## 📱 Cara Menggunakan Aplikasi

### 1. Login
- Buka aplikasi
- Masukkan email dan password
- Centang "Ingat saya" jika tidak ingin login ulang
- Tap tombol **MASUK**

### 2. Tambah Pelanggan
- Di halaman **Daftar Pelanggan**, tap tombol **+ Tambah Pelanggan**
- Isi nama dan alamat pelanggan
- Tap **SIMPAN**

### 3. Catat Kunjungan
- Tap nama pelanggan dari daftar
- Pilih status kunjungan (Berminat / Tidak berminat / Perlu follow-up)
- Tulis catatan kunjungan
- Tunggu GPS mendapatkan lokasi (otomatis)
- Tap **SIMPAN KUNJUNGAN**

### 4. Lihat Riwayat
- Tap tab **Riwayat** di bottom navigation
- Tap kartu kunjungan untuk melihat detail lengkap

### 5. Logout
- Buka menu drawer (tap ikon ☰ di kiri atas)
- Tap **Keluar**

## 📁 Struktur Project

```
canvasser_go/
├── lib/
│   ├── main.dart                 # Entry point aplikasi
│   ├── models/                   # Data models
│   │   ├── customer.dart         # Model Customer
│   │   └── visit.dart            # Model Visit
│   ├── screens/                  # UI Screens
│   │   ├── login_screen.dart     # Halaman Login
│   │   ├── home_screen.dart      # Home dengan Bottom Nav
│   │   ├── customer_list_screen.dart    # Daftar Pelanggan
│   │   ├── add_customer_screen.dart     # Tambah Pelanggan
│   │   ├── visit_form_screen.dart       # Form Kunjungan
│   │   └── visit_history_screen.dart    # Riwayat Kunjungan
│   └── services/                 # Business Logic
│       ├── auth_service.dart     # Authentication
│       ├── database_service.dart # Firestore CRUD
│       └── location_service.dart # GPS Service
├── android/                      # Android configuration
├── ios/                          # iOS configuration
└── pubspec.yaml                  # Dependencies
```

## 🔧 Troubleshooting

### GPS Tidak Berfungsi

1. Pastikan GPS device aktif
2. Berikan permission lokasi ke aplikasi
3. Coba di luar ruangan untuk sinyal GPS lebih baik
4. Restart aplikasi

### Firebase Connection Error

1. Pastikan file `google-services.json` sudah ada
2. Cek koneksi internet
3. Pastikan Firebase project sudah dikonfigurasi dengan benar
4. Rebuild aplikasi: `flutter clean && flutter pub get && flutter run`

### Build Error

```bash
# Clean project
flutter clean

# Get dependencies
flutter pub get

# Rebuild
flutter run
```

## 🔐 Keamanan

- Password minimal 6 karakter
- Data tersimpan per user (isolated)
- Firebase Security Rules perlu dikonfigurasi untuk production

### Contoh Firestore Security Rules (Production)

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{userId}/{document=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## 📊 Database Structure

### Firestore Collections

```
users/
  └── {userId}/
      ├── customers/
      │   └── {customerId}
      │       ├── name: string
      │       ├── address: string
      │       ├── status: string
      │       └── createdAt: timestamp
      └── visits/
          └── {visitId}
              ├── customerId: string
              ├── customerName: string
              ├── status: string
              ├── notes: string
              ├── timestamp: timestamp
              ├── latitude: number
              └── longitude: number
```

## 🚀 Pengembangan Selanjutnya

Fitur yang bisa ditambahkan:

- [ ] Offline mode dengan local database (SQLite)
- [ ] Sinkronisasi otomatis saat online
- [ ] Dashboard admin untuk melihat performa tim
- [ ] Export data ke Excel/PDF
- [ ] Foto produk saat kunjungan
- [ ] Signature pelanggan
- [ ] Push notification untuk reminder
- [ ] Maps integration untuk navigasi
- [ ] Filter dan search pelanggan
- [ ] Statistik kunjungan harian/bulanan

## 📄 Lisensi

Project ini dibuat untuk keperluan pembelajaran dan development.

## 👨‍💻 Support

Jika ada pertanyaan atau issue, silakan buat issue di repository ini.

---

**CanvasserGo** - Aplikasi Kunjungan Sales Lapangan
