# 📁 Project Structure - CanvasserGo

Dokumentasi lengkap struktur project dan penjelasan setiap file.

## 🌳 Directory Tree

```
canvasser_go/
├── android/                          # Android native configuration
│   ├── app/
│   │   ├── src/
│   │   │   └── main/
│   │   │       ├── kotlin/
│   │   │       │   └── com/example/canvasser_go/
│   │   │       │       └── MainActivity.kt
│   │   │       └── AndroidManifest.xml
│   │   ├── build.gradle              # App-level Gradle config
│   │   └── google-services.json      # Firebase config (download from Firebase Console)
│   ├── build.gradle                  # Project-level Gradle config
│   ├── settings.gradle               # Gradle settings
│   └── gradle.properties             # Gradle properties
│
├── lib/                              # Main application code
│   ├── main.dart                     # Entry point & app configuration
│   │
│   ├── models/                       # Data models
│   │   ├── customer.dart             # Customer model with Firestore mapping
│   │   └── visit.dart                # Visit model with Firestore mapping
│   │
│   ├── services/                     # Business logic & external services
│   │   ├── auth_service.dart         # Firebase Authentication
│   │   ├── database_service.dart     # Firestore CRUD operations
│   │   └── location_service.dart     # GPS & location services
│   │
│   └── screens/                      # UI screens
│       ├── login_screen.dart         # Login page with remember me
│       ├── home_screen.dart          # Home with bottom navigation
│       ├── customer_list_screen.dart # Customer list & management
│       ├── add_customer_screen.dart  # Add new customer form
│       ├── visit_form_screen.dart    # Visit recording form
│       └── visit_history_screen.dart # Visit history & details
│
├── pubspec.yaml                      # Flutter dependencies & configuration
├── analysis_options.yaml             # Dart linter rules
├── .gitignore                        # Git ignore rules
│
├── README.md                         # Main documentation
├── FIREBASE_SETUP.md                 # Firebase setup guide
├── QUICK_START.md                    # Quick start guide
├── CHANGELOG.md                      # Version history
├── LICENSE                           # MIT License
└── PROJECT_STRUCTURE.md              # This file
```

## 📄 File Descriptions

### Core Application Files

#### `lib/main.dart`
**Purpose:** Entry point aplikasi
- Initialize Firebase
- Setup Indonesian locale
- Configure Material theme
- Handle authentication state
- Route ke Login atau Home screen

**Key Components:**
- `CanvasserGoApp` - Root widget
- `AuthWrapper` - Authentication state handler

---

### 📊 Models (`lib/models/`)

#### `customer.dart`
**Purpose:** Model data pelanggan

**Properties:**
- `id` - Unique identifier
- `name` - Nama pelanggan
- `address` - Alamat lengkap
- `status` - Status kunjungan
- `createdAt` - Timestamp pembuatan

**Methods:**
- `toMap()` - Convert ke Map untuk Firestore
- `fromFirestore()` - Create dari Firestore document
- `copyWith()` - Create copy dengan perubahan

#### `visit.dart`
**Purpose:** Model data kunjungan

**Properties:**
- `id` - Unique identifier
- `customerId` - Reference ke customer
- `customerName` - Nama pelanggan (denormalized)
- `status` - Status hasil kunjungan
- `notes` - Catatan kunjungan
- `timestamp` - Waktu kunjungan
- `latitude` - GPS latitude
- `longitude` - GPS longitude

**Methods:**
- `toMap()` - Convert ke Map untuk Firestore
- `fromFirestore()` - Create dari Firestore document
- `locationString` - Format GPS coordinates

---

### 🔧 Services (`lib/services/`)

#### `auth_service.dart`
**Purpose:** Handle authentication dengan Firebase

**Features:**
- Sign in dengan email/password
- Sign up user baru
- Sign out
- Remember me functionality
- Error handling

**Key Methods:**
- `signInWithEmailAndPassword()` - Login user
- `signUpWithEmailAndPassword()` - Register user
- `signOut()` - Logout user
- `isRememberMeEnabled()` - Check remember me status
- `getSavedEmail()` - Get saved email

#### `database_service.dart`
**Purpose:** CRUD operations ke Firestore

**Features:**
- Customer management (CRUD)
- Visit management (Create, Read)
- Real-time data streaming
- User data isolation

**Key Methods:**
- `addCustomer()` - Tambah pelanggan
- `updateCustomer()` - Update pelanggan
- `deleteCustomer()` - Hapus pelanggan
- `getCustomers()` - Stream daftar pelanggan
- `addVisit()` - Tambah kunjungan
- `getVisits()` - Stream riwayat kunjungan
- `getTodayVisitCount()` - Hitung kunjungan hari ini

#### `location_service.dart`
**Purpose:** GPS & location services

**Features:**
- Check location permission
- Request location permission
- Get current GPS coordinates
- Distance calculation

**Key Methods:**
- `getCurrentLocation()` - Get GPS position
- `getCurrentLocationWithTimeout()` - Get GPS dengan timeout
- `isLocationServiceEnabled()` - Check GPS status
- `checkPermission()` - Check location permission
- `requestPermission()` - Request location permission

---

### 🎨 Screens (`lib/screens/`)

#### `login_screen.dart`
**Purpose:** Halaman login

**Features:**
- Email & password input
- Remember me checkbox
- Form validation
- Auto-fill saved email
- Loading state
- Error handling

**UI Components:**
- Logo/Icon
- Email field
- Password field (with show/hide)
- Remember me checkbox
- Login button

#### `home_screen.dart`
**Purpose:** Home dengan bottom navigation

**Features:**
- Bottom navigation bar (2 tabs)
- Drawer menu
- Logout confirmation
- Tab switching

**Tabs:**
1. Pelanggan - Customer list
2. Riwayat - Visit history

#### `customer_list_screen.dart`
**Purpose:** Daftar pelanggan

**Features:**
- Real-time customer list
- Status indicators
- Empty state
- Navigate to visit form
- Add customer button

**UI Components:**
- Customer cards
- Status badges
- Floating action button

#### `add_customer_screen.dart`
**Purpose:** Form tambah pelanggan

**Features:**
- Name input
- Address input (multiline)
- Form validation
- Loading state
- Success feedback

#### `visit_form_screen.dart`
**Purpose:** Form kunjungan

**Features:**
- Customer info display
- Status dropdown
- Notes input
- Auto GPS capture
- GPS status indicator
- Form validation
- Loading state

**UI Components:**
- Customer info card
- Status dropdown
- Notes field
- GPS location card
- Save button

#### `visit_history_screen.dart`
**Purpose:** Riwayat kunjungan

**Features:**
- Real-time visit list
- Visit detail modal
- Date formatting
- Status indicators
- Empty state

**UI Components:**
- Visit cards
- Detail bottom sheet
- Status badges

---

### ⚙️ Configuration Files

#### `pubspec.yaml`
**Purpose:** Flutter project configuration

**Dependencies:**
- Firebase (core, auth, firestore)
- Geolocator (GPS)
- SharedPreferences (local storage)
- Intl (date formatting)

#### `android/app/build.gradle`
**Purpose:** Android app configuration

**Key Settings:**
- Package name: `com.example.canvasser_go`
- Min SDK: 21 (Android 5.0)
- Target SDK: 34 (Android 14)
- Firebase integration
- Multidex enabled

#### `android/app/src/main/AndroidManifest.xml`
**Purpose:** Android permissions & configuration

**Permissions:**
- `ACCESS_FINE_LOCATION` - GPS akurat
- `ACCESS_COARSE_LOCATION` - GPS kasar
- `INTERNET` - Firebase connection

---

## 🔄 Data Flow

### Authentication Flow
```
User Input → AuthService → Firebase Auth → AuthWrapper → Home/Login Screen
```

### Customer Management Flow
```
User Input → DatabaseService → Firestore → Stream → UI Update
```

### Visit Recording Flow
```
1. User selects customer
2. LocationService gets GPS
3. User fills form
4. DatabaseService saves to Firestore
5. Customer status updated
6. Navigate back
```

### Real-time Updates
```
Firestore Change → Stream → DatabaseService → UI Auto-Update
```

---

## 🎯 Key Features Implementation

### Remember Me
- Saved in SharedPreferences
- Auto-fill email on login
- Cleared on logout

### GPS Tracking
- Auto-capture on visit form
- Timeout handling (10 seconds)
- Permission handling
- Error feedback

### Real-time Data
- Firestore streams
- Auto-update UI
- No manual refresh needed

### User Data Isolation
- Data stored per user: `users/{userId}/customers`
- Security rules enforce isolation
- No cross-user data access

---

## 🔐 Security

### Firebase Security Rules
```javascript
match /users/{userId}/{document=**} {
  allow read, write: if request.auth.uid == userId;
}
```

### Best Practices
- Password validation (min 6 chars)
- Email validation
- User data isolation
- Secure authentication
- No sensitive data in code

---

## 📱 UI/UX Design

### Color Scheme
- Primary: Blue (#2196F3)
- Success: Green
- Warning: Orange
- Error: Red

### Design Principles
- Material Design 3
- Large touch targets (56dp buttons)
- Wide spacing (16-24dp)
- Clear visual hierarchy
- Consistent iconography
- Responsive layouts

### Typography
- Titles: 20-24sp, Bold
- Body: 14-16sp, Regular
- Captions: 12sp, Regular

---

## 🚀 Build & Deploy

### Development
```bash
flutter run
```

### Release APK
```bash
flutter build apk --release
```

### App Bundle (Play Store)
```bash
flutter build appbundle --release
```

---

## 📚 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Material Design Guidelines](https://m3.material.io/)

---

**Last Updated:** 2025-10-30
