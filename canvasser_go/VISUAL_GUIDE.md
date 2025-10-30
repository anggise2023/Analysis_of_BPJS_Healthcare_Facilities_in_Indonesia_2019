# 🎨 Visual Guide - CanvasserGo

Panduan visual untuk memahami tampilan dan alur aplikasi CanvasserGo.

## 📱 Screen Mockups

### 1. Login Screen

```
┌─────────────────────────────────┐
│                                 │
│         ┌─────────┐             │
│         │    📍   │             │
│         └─────────┘             │
│                                 │
│       CanvasserGo               │
│   Aplikasi Kunjungan Sales      │
│                                 │
│   ┌─────────────────────────┐  │
│   │ 📧 Email                │  │
│   └─────────────────────────┘  │
│                                 │
│   ┌─────────────────────────┐  │
│   │ 🔒 Password        👁   │  │
│   └─────────────────────────┘  │
│                                 │
│   ☑ Ingat saya                 │
│                                 │
│   ┌─────────────────────────┐  │
│   │       MASUK             │  │
│   └─────────────────────────┘  │
│                                 │
└─────────────────────────────────┘
```

### 2. Customer List Screen

```
┌─────────────────────────────────┐
│ ☰  Daftar Pelanggan             │
├─────────────────────────────────┤
│                                 │
│  ┌───────────────────────────┐ │
│  │ 🟠  PT. ABC               │ │
│  │     📍 Jl. Sudirman 123   │ │
│  │     [Belum dikunjungi]    │ │
│  └───────────────────────────┘ │
│                                 │
│  ┌───────────────────────────┐ │
│  │ 🟢  Toko XYZ              │ │
│  │     📍 Jl. Thamrin 456    │ │
│  │     [Sudah dikunjungi]    │ │
│  └───────────────────────────┘ │
│                                 │
│  ┌───────────────────────────┐ │
│  │ 🔵  CV. DEF               │ │
│  │     📍 Jl. Gatot 789      │ │
│  │     [Berminat]            │ │
│  └───────────────────────────┘ │
│                                 │
│                          ┌────┐ │
│                          │ +  │ │
│                          └────┘ │
├─────────────────────────────────┤
│  👥 Pelanggan  │  📜 Riwayat   │
└─────────────────────────────────┘
```

### 3. Add Customer Screen

```
┌─────────────────────────────────┐
│ ←  Tambah Pelanggan             │
├─────────────────────────────────┤
│                                 │
│   ┌─────────────────────────┐  │
│   │ 👤 Nama Pelanggan       │  │
│   │                         │  │
│   └─────────────────────────┘  │
│                                 │
│   ┌─────────────────────────┐  │
│   │ 📍 Alamat               │  │
│   │                         │  │
│   │                         │  │
│   │                         │  │
│   └─────────────────────────┘  │
│                                 │
│                                 │
│   ┌─────────────────────────┐  │
│   │       SIMPAN            │  │
│   └─────────────────────────┘  │
│                                 │
└─────────────────────────────────┘
```

### 4. Visit Form Screen

```
┌─────────────────────────────────┐
│ ←  Form Kunjungan               │
├─────────────────────────────────┤
│                                 │
│  ┌───────────────────────────┐ │
│  │ Pelanggan                 │ │
│  │ PT. ABC                   │ │
│  │ 📍 Jl. Sudirman 123       │ │
│  └───────────────────────────┘ │
│                                 │
│   ┌─────────────────────────┐  │
│   │ 📊 Status Kunjungan ▼   │  │
│   │    Berminat             │  │
│   └─────────────────────────┘  │
│                                 │
│   ┌─────────────────────────┐  │
│   │ 📝 Catatan              │  │
│   │                         │  │
│   │                         │  │
│   │                         │  │
│   └─────────────────────────┘  │
│                                 │
│  ┌───────────────────────────┐ │
│  │ 🟢 Lokasi GPS             │ │
│  │ Lat: -6.200000            │ │
│  │ Long: 106.816666          │ │
│  └───────────────────────────┘ │
│                                 │
│   ┌─────────────────────────┐  │
│   │   SIMPAN KUNJUNGAN      │  │
│   └─────────────────────────┘  │
│                                 │
└─────────────────────────────────┘
```

### 5. Visit History Screen

```
┌─────────────────────────────────┐
│ ☰  Riwayat Kunjungan            │
├─────────────────────────────────┤
│                                 │
│  ┌───────────────────────────┐ │
│  │ 👍  PT. ABC               │ │
│  │     ⏰ 30 Okt 2025, 14:30 │ │
│  │     [Berminat]            │ │
│  └───────────────────────────┘ │
│                                 │
│  ┌───────────────────────────┐ │
│  │ 👎  Toko XYZ              │ │
│  │     ⏰ 30 Okt 2025, 10:15 │ │
│  │     [Tidak berminat]      │ │
│  └───────────────────────────┘ │
│                                 │
│  ┌───────────────────────────┐ │
│  │ ⏰  CV. DEF               │ │
│  │     ⏰ 29 Okt 2025, 16:45 │ │
│  │     [Perlu follow-up]     │ │
│  └───────────────────────────┘ │
│                                 │
├─────────────────────────────────┤
│  👥 Pelanggan  │  📜 Riwayat   │
└─────────────────────────────────┘
```

### 6. Visit Detail (Bottom Sheet)

```
┌─────────────────────────────────┐
│  👥 Pelanggan  │  📜 Riwayat   │
├─────────────────────────────────┤
│                                 │
│  ┌───────────────────────────┐ │
│  │       ────                │ │
│  │                           │ │
│  │  Detail Kunjungan         │ │
│  │                           │ │
│  │  👤 Pelanggan             │ │
│  │     PT. ABC               │ │
│  │                           │ │
│  │  📊 Status                │ │
│  │     Berminat              │ │
│  │                           │ │
│  │  ⏰ Waktu Kunjungan       │ │
│  │     30 Okt 2025, 14:30    │ │
│  │                           │ │
│  │  📍 Lokasi GPS            │ │
│  │     -6.200000, 106.816666 │ │
│  │                           │ │
│  │  📝 Catatan               │ │
│  │  ┌─────────────────────┐ │ │
│  │  │ Pelanggan tertarik  │ │ │
│  │  │ dengan produk A...  │ │ │
│  │  └─────────────────────┘ │ │
│  │                           │ │
│  │  ┌─────────────────────┐ │ │
│  │  │      TUTUP          │ │ │
│  │  └─────────────────────┘ │ │
│  └───────────────────────────┘ │
└─────────────────────────────────┘
```

## 🎨 Color Palette

### Status Colors

```
🟠 Belum dikunjungi  - Orange  (#FF9800)
🟢 Sudah dikunjungi  - Green   (#4CAF50)
🔵 Berminat          - Blue    (#2196F3)
🔴 Tidak berminat    - Red     (#F44336)
⏰ Perlu follow-up   - Orange  (#FF9800)
```

### UI Colors

```
Primary    - Blue    (#2196F3)
Background - White   (#FFFFFF)
Surface    - Grey 50 (#FAFAFA)
Text       - Black   (#000000)
Subtitle   - Grey    (#757575)
```

## 🔄 User Flow Diagram

```
┌─────────────┐
│   START     │
└──────┬──────┘
       │
       ▼
┌─────────────┐
│   LOGIN     │
└──────┬──────┘
       │
       ▼
┌─────────────────────────────┐
│         HOME                │
│  ┌─────────┬─────────────┐  │
│  │Pelanggan│  Riwayat    │  │
│  └────┬────┴──────┬──────┘  │
└───────┼───────────┼─────────┘
        │           │
        ▼           ▼
   ┌─────────┐  ┌──────────┐
   │Customer │  │ History  │
   │  List   │  │  List    │
   └────┬────┘  └─────┬────┘
        │             │
        ▼             ▼
   ┌─────────┐  ┌──────────┐
   │   Add   │  │  Detail  │
   │Customer │  │  View    │
   └────┬────┘  └──────────┘
        │
        ▼
   ┌─────────┐
   │  Visit  │
   │  Form   │
   └────┬────┘
        │
        ▼
   ┌─────────┐
   │  Save   │
   │  Visit  │
   └────┬────┘
        │
        ▼
   ┌─────────┐
   │ Success │
   └─────────┘
```

## 📊 Component Hierarchy

```
App
├── AuthWrapper
│   ├── LoginScreen
│   └── HomeScreen
│       ├── BottomNavigationBar
│       ├── Drawer
│       └── Body
│           ├── CustomerListScreen
│           │   ├── CustomerCard (List)
│           │   └── FloatingActionButton
│           │       └── AddCustomerScreen
│           │           └── Form
│           └── VisitHistoryScreen
│               ├── VisitCard (List)
│               └── DetailBottomSheet
│
└── VisitFormScreen
    ├── CustomerInfoCard
    ├── StatusDropdown
    ├── NotesField
    ├── GPSLocationCard
    └── SaveButton
```

## 🎯 Icon Legend

### Navigation Icons
- 👥 Pelanggan
- 📜 Riwayat
- ☰ Menu
- ← Back
- + Add

### Status Icons
- 🟠 Pending
- 🟢 Success
- 🔵 Interested
- 🔴 Not Interested
- ⏰ Follow-up

### Feature Icons
- 📧 Email
- 🔒 Password
- 👤 Person
- 📍 Location
- 📊 Status
- 📝 Notes
- ⏰ Time
- 👁 Show/Hide
- ☑ Checkbox

### GPS Status
- 🟢 GPS Fixed
- 🟠 GPS Searching
- 🔴 GPS Error

## 📱 Responsive Design

### Portrait Mode (Default)
```
┌─────────────┐
│   Header    │
├─────────────┤
│             │
│   Content   │
│             │
│             │
│             │
├─────────────┤
│  Bottom Nav │
└─────────────┘
```

### Landscape Mode
```
┌──────────────────────────────┐
│ Header                       │
├──────────────────────────────┤
│                              │
│         Content              │
│                              │
├──────────────────────────────┤
│        Bottom Nav            │
└──────────────────────────────┘
```

## 🎨 Design Principles

### 1. Clarity
- Clear labels
- Obvious actions
- Visible status

### 2. Efficiency
- Minimal taps
- Auto-fill data
- Quick access

### 3. Feedback
- Loading states
- Success messages
- Error alerts

### 4. Consistency
- Same patterns
- Same colors
- Same spacing

## 📐 Spacing System

```
8dp  - Tight spacing
16dp - Normal spacing
24dp - Comfortable spacing
32dp - Section spacing
48dp - Large spacing
```

## 🔤 Typography Scale

```
32sp - App Title
24sp - Screen Title
20sp - Card Title
18sp - Button Text
16sp - Body Text
14sp - Subtitle
12sp - Caption
```

---

**Visual Guide v1.0**
*Last Updated: 2025-10-30*
