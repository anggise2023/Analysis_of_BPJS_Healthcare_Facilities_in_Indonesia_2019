# Changelog

All notable changes to CanvasserGo will be documented in this file.

## [1.0.0] - 2025-10-30

### ✨ Features

#### Authentication
- Login dengan email dan password
- Fitur "Remember Me" untuk auto-login
- Logout dengan konfirmasi
- Firebase Authentication integration

#### Customer Management
- Daftar pelanggan dengan status
- Tambah pelanggan baru
- View detail pelanggan
- Status tracking (Belum dikunjungi, Sudah dikunjungi, Berminat, Tidak berminat)

#### Visit Recording
- Form kunjungan dengan validasi
- Auto-capture GPS location
- Auto-capture timestamp
- Pilihan status kunjungan (Berminat, Tidak berminat, Perlu follow-up)
- Catatan kunjungan
- Real-time location status indicator

#### Visit History
- Daftar riwayat kunjungan
- Detail kunjungan lengkap (GPS, waktu, catatan)
- Filter berdasarkan tanggal
- Bottom sheet untuk detail view

#### UI/UX
- Material Design 3
- Bottom navigation bar
- Drawer menu
- Warna cerah dan kontras
- Tombol besar dengan spacing lebar
- Responsive design
- Loading indicators
- Error handling dengan SnackBar
- Empty state illustrations

#### Technical
- Firebase Firestore untuk database
- Geolocator untuk GPS tracking
- SharedPreferences untuk local storage
- Stream-based real-time updates
- Proper error handling
- Clean architecture (Models, Services, Screens)

### 📱 Supported Platforms
- Android (minSdk 21)
- iOS (coming soon)

### 🔧 Dependencies
- flutter: SDK
- firebase_core: ^2.24.2
- firebase_auth: ^4.16.0
- cloud_firestore: ^4.14.0
- geolocator: ^11.0.0
- permission_handler: ^11.1.0
- shared_preferences: ^2.2.2
- intl: ^0.19.0

### 📚 Documentation
- README.md - Dokumentasi lengkap
- FIREBASE_SETUP.md - Panduan setup Firebase
- QUICK_START.md - Panduan cepat
- Inline code documentation

### 🔐 Security
- User data isolation (per-user collections)
- Firebase security rules ready
- Password validation (min 6 characters)
- Email validation

---

## [Upcoming] - Future Releases

### Planned Features
- [ ] Offline mode dengan SQLite
- [ ] Auto-sync saat online
- [ ] Dashboard admin
- [ ] Export data (Excel/PDF)
- [ ] Foto produk saat kunjungan
- [ ] Digital signature pelanggan
- [ ] Push notifications
- [ ] Maps integration
- [ ] Search & filter pelanggan
- [ ] Statistik kunjungan
- [ ] Multi-language support
- [ ] Dark mode
- [ ] iOS support

---

**Format:** [Version] - Date
**Types:** ✨ Features | 🐛 Bug Fixes | 🔧 Technical | 📚 Documentation | 🔐 Security
