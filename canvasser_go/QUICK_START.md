# 🚀 Quick Start Guide - CanvasserGo

Panduan cepat untuk menjalankan aplikasi CanvasserGo dalam 5 menit!

## ⚡ Setup Cepat

### 1. Install Dependencies (1 menit)

```bash
cd canvasser_go
flutter pub get
```

### 2. Setup Firebase (3 menit)

#### Buat Project Firebase:
1. Buka https://console.firebase.google.com/
2. Klik "Add project" → Beri nama "CanvasserGo"
3. Aktifkan **Authentication** (Email/Password)
4. Aktifkan **Firestore Database** (Test mode)

#### Download Config:
1. Tambah Android app dengan package: `com.example.canvasser_go`
2. Download `google-services.json`
3. Letakkan di: `android/app/google-services.json`

### 3. Buat User Test (30 detik)

Di Firebase Console → Authentication → Users:
- Email: `test@test.com`
- Password: `test123`

### 4. Run Aplikasi (30 detik)

```bash
flutter run
```

## 🎯 Test Aplikasi

1. **Login** dengan `test@test.com` / `test123`
2. **Tambah Pelanggan** → Isi nama & alamat
3. **Klik Pelanggan** → Isi form kunjungan
4. **Lihat Riwayat** → Cek hasil kunjungan

## 📱 Fitur Utama

| Fitur | Deskripsi |
|-------|-----------|
| 🔐 Login | Email/Password + Remember Me |
| 👥 Pelanggan | CRUD data pelanggan |
| 📝 Kunjungan | Form dengan GPS auto-capture |
| 📊 Riwayat | Lihat semua kunjungan |
| 📍 GPS | Lokasi otomatis tersimpan |

## 🎨 Navigasi

**Bottom Bar:**
- 👥 **Pelanggan** - Daftar pelanggan
- 📜 **Riwayat** - Riwayat kunjungan

**Menu Drawer:**
- Profil user
- Logout

## 🔧 Troubleshooting

### GPS tidak berfungsi?
- Aktifkan GPS di device
- Berikan permission lokasi
- Coba di luar ruangan

### Firebase error?
```bash
flutter clean
flutter pub get
flutter run
```

### Build error?
- Pastikan `google-services.json` ada
- Cek koneksi internet
- Restart IDE

## 📚 Dokumentasi Lengkap

- [README.md](README.md) - Dokumentasi lengkap
- [FIREBASE_SETUP.md](FIREBASE_SETUP.md) - Setup Firebase detail

## 🎉 Selesai!

Aplikasi siap digunakan! 

**Tips:**
- Centang "Ingat saya" agar tidak login ulang
- GPS butuh waktu 5-10 detik untuk lock
- Data tersimpan real-time di Firebase

---

**Happy Canvassing! 📱✨**
