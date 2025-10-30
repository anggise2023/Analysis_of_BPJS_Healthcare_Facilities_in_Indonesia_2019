# 🚀 START HERE - CanvasserGo

## 👋 Selamat Datang!

Terima kasih telah menggunakan **CanvasserGo** - Aplikasi mobile untuk tim sales lapangan mencatat hasil kunjungan pelanggan dengan GPS tracking otomatis.

---

## ⚡ Quick Start (5 Menit)

### Step 1: Setup Firebase
```bash
# Baca panduan ini
cat FIREBASE_SETUP.md
```

**Ringkas:**
1. Buat project di https://console.firebase.google.com/
2. Aktifkan Authentication (Email/Password)
3. Aktifkan Firestore Database (Test mode)
4. Download `google-services.json`
5. Letakkan di `android/app/google-services.json`

### Step 2: Install & Run
```bash
# Install dependencies
flutter pub get

# Run aplikasi
flutter run
```

### Step 3: Test
**Login dengan:**
- Email: `test@test.com`
- Password: `test123`

*(Buat user ini di Firebase Console → Authentication → Users)*

---

## 📚 Dokumentasi

### 🎯 Untuk Memulai
| File | Deskripsi | Waktu Baca |
|------|-----------|------------|
| **QUICK_START.md** | Panduan cepat 5 menit | 5 min |
| **FIREBASE_SETUP.md** | Setup Firebase detail | 10 min |
| **README.md** | Dokumentasi lengkap | 20 min |

### 👤 Untuk Pengguna
| File | Deskripsi | Waktu Baca |
|------|-----------|------------|
| **USER_GUIDE.md** | Panduan pengguna lengkap | 15 min |
| **VISUAL_GUIDE.md** | Mockup & design guide | 10 min |

### 👨‍💻 Untuk Developer
| File | Deskripsi | Waktu Baca |
|------|-----------|------------|
| **PROJECT_STRUCTURE.md** | Struktur kode | 15 min |
| **APP_SUMMARY.md** | Ringkasan aplikasi | 10 min |
| **CHANGELOG.md** | Version history | 5 min |

---

## 🎯 Fitur Utama

### ✅ Yang Sudah Ada
- ✅ Login dengan email & password
- ✅ Remember me (auto-login)
- ✅ Daftar pelanggan real-time
- ✅ Tambah pelanggan baru
- ✅ Form kunjungan lengkap
- ✅ Auto-capture GPS location
- ✅ Auto-capture timestamp
- ✅ Riwayat kunjungan
- ✅ Detail kunjungan
- ✅ Material Design 3
- ✅ Bottom navigation
- ✅ Responsive design

### 🔮 Coming Soon (v2.0)
- [ ] Offline mode
- [ ] Export data (Excel/PDF)
- [ ] Dashboard admin
- [ ] Foto produk
- [ ] Digital signature
- [ ] Push notifications
- [ ] Maps integration

---

## 📁 Struktur Project

```
canvasser_go/
├── lib/
│   ├── main.dart              # Entry point
│   ├── models/                # Data models
│   │   ├── customer.dart
│   │   └── visit.dart
│   ├── services/              # Business logic
│   │   ├── auth_service.dart
│   │   ├── database_service.dart
│   │   └── location_service.dart
│   └── screens/               # UI screens
│       ├── login_screen.dart
│       ├── home_screen.dart
│       ├── customer_list_screen.dart
│       ├── add_customer_screen.dart
│       ├── visit_form_screen.dart
│       └── visit_history_screen.dart
│
├── android/                   # Android config
│   └── app/
│       ├── build.gradle
│       └── google-services.json  ← Download from Firebase
│
├── README.md                  # Main docs
├── QUICK_START.md            # Quick guide
├── FIREBASE_SETUP.md         # Firebase guide
├── USER_GUIDE.md             # User manual
└── ... (more docs)
```

---

## 🛠️ Tech Stack

- **Framework:** Flutter 3.x
- **Language:** Dart
- **Backend:** Firebase (Firestore + Auth)
- **GPS:** Geolocator
- **Platform:** Android (iOS coming soon)

---

## 🎨 Screenshots

### Login Screen
```
┌─────────────────┐
│   📍           │
│ CanvasserGo    │
│                 │
│ 📧 Email       │
│ 🔒 Password    │
│ ☑ Ingat saya   │
│                 │
│   [MASUK]      │
└─────────────────┘
```

### Customer List
```
┌─────────────────┐
│ Daftar Pelanggan│
├─────────────────┤
│ 🟠 PT. ABC     │
│ 🟢 Toko XYZ    │
│ 🔵 CV. DEF     │
│                 │
│          [+]   │
└─────────────────┘
```

### Visit Form
```
┌─────────────────┐
│ Form Kunjungan  │
├─────────────────┤
│ Pelanggan: ABC  │
│ Status: ▼       │
│ Catatan: ...    │
│ 🟢 GPS: OK     │
│                 │
│ [SIMPAN]       │
└─────────────────┘
```

---

## ✅ Checklist Setup

### Before Starting
- [ ] Flutter SDK installed (3.0+)
- [ ] Android Studio / VS Code installed
- [ ] Android device / emulator ready
- [ ] Firebase account created

### Setup Steps
- [ ] Clone/download project
- [ ] Run `flutter pub get`
- [ ] Create Firebase project
- [ ] Enable Authentication
- [ ] Enable Firestore
- [ ] Download `google-services.json`
- [ ] Place in `android/app/`
- [ ] Create test user
- [ ] Run `flutter run`
- [ ] Test login
- [ ] Test features

### Verification
- [ ] App builds successfully
- [ ] Login works
- [ ] Can add customer
- [ ] Can record visit
- [ ] GPS works
- [ ] History shows data

---

## 🆘 Troubleshooting

### Common Issues

**1. Build Error**
```bash
flutter clean
flutter pub get
flutter run
```

**2. Firebase Error**
- Check `google-services.json` exists
- Verify Firebase project setup
- Check internet connection

**3. GPS Not Working**
- Enable GPS on device
- Grant location permission
- Try outdoor for better signal

**4. Login Failed**
- Check user exists in Firebase
- Verify email/password
- Check internet connection

---

## 📞 Need Help?

### Quick Links
- 📖 [README.md](README.md) - Full documentation
- ⚡ [QUICK_START.md](QUICK_START.md) - 5-minute guide
- 🔥 [FIREBASE_SETUP.md](FIREBASE_SETUP.md) - Firebase help
- 👤 [USER_GUIDE.md](USER_GUIDE.md) - User manual

### Support
1. Check documentation
2. Read FAQ in USER_GUIDE.md
3. Check error messages
4. Verify Firebase setup
5. Contact admin if needed

---

## 🎯 Next Steps

### For Users
1. Read **USER_GUIDE.md**
2. Learn the features
3. Start using the app

### For Developers
1. Read **PROJECT_STRUCTURE.md**
2. Understand the code
3. Start customizing

### For Admins
1. Setup Firebase properly
2. Configure security rules
3. Create user accounts
4. Monitor usage

---

## 🎉 Ready to Go!

Aplikasi **CanvasserGo** siap digunakan!

### Quick Command
```bash
flutter pub get && flutter run
```

### First Login
```
Email: test@test.com
Password: test123
```

---

## 📊 Project Info

- **Version:** 1.0.0
- **Created:** 2025-10-30
- **Platform:** Android (iOS coming)
- **License:** MIT
- **Status:** ✅ Production Ready

---

## 🌟 Features Highlight

| Feature | Status | Description |
|---------|--------|-------------|
| 🔐 Login | ✅ | Email/password + remember me |
| 👥 Customers | ✅ | CRUD pelanggan |
| 📝 Visits | ✅ | Form kunjungan + GPS |
| 📊 History | ✅ | Riwayat lengkap |
| 🎨 UI/UX | ✅ | Material Design 3 |
| 📱 Mobile | ✅ | Android ready |
| 📚 Docs | ✅ | Comprehensive |

---

## 💡 Tips

### For Best Experience
- ✅ Charge battery full
- ✅ Enable GPS
- ✅ Check internet
- ✅ Use "Remember me"

### For Development
- ✅ Read PROJECT_STRUCTURE.md
- ✅ Follow code conventions
- ✅ Test before commit
- ✅ Update documentation

---

## 🚀 Let's Start!

**Pilih panduan Anda:**

### 🏃 Saya ingin cepat mulai
→ Baca **QUICK_START.md**

### 📖 Saya ingin detail lengkap
→ Baca **README.md**

### 🔥 Saya perlu setup Firebase
→ Baca **FIREBASE_SETUP.md**

### 👤 Saya pengguna aplikasi
→ Baca **USER_GUIDE.md**

### 👨‍💻 Saya developer
→ Baca **PROJECT_STRUCTURE.md**

---

**Happy Canvassing! 🎊**

*CanvasserGo - Making field sales easier, one visit at a time*
