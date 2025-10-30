# 📱 User Guide - CanvasserGo

Panduan lengkap penggunaan aplikasi CanvasserGo untuk tim sales lapangan.

## 📖 Daftar Isi

1. [Login](#1-login)
2. [Dashboard](#2-dashboard)
3. [Mengelola Pelanggan](#3-mengelola-pelanggan)
4. [Mencatat Kunjungan](#4-mencatat-kunjungan)
5. [Melihat Riwayat](#5-melihat-riwayat)
6. [Tips & Trik](#6-tips--trik)
7. [FAQ](#7-faq)

---

## 1. Login

### Cara Login

1. **Buka aplikasi** CanvasserGo
2. **Masukkan email** yang terdaftar
3. **Masukkan password** Anda
4. **(Opsional)** Centang **"Ingat saya"** agar tidak perlu login ulang
5. Tap tombol **MASUK**

### Fitur Remember Me

✅ **Aktif:** Email tersimpan, tidak perlu login ulang
❌ **Tidak aktif:** Harus login setiap kali buka aplikasi

### Troubleshooting Login

| Masalah | Solusi |
|---------|--------|
| Email tidak ditemukan | Pastikan email sudah terdaftar |
| Password salah | Cek caps lock, coba reset password |
| Tidak bisa login | Cek koneksi internet |

---

## 2. Dashboard

Setelah login, Anda akan melihat **Dashboard** dengan 2 tab utama:

### Bottom Navigation

```
┌─────────────────────────────────┐
│                                 │
│         KONTEN UTAMA            │
│                                 │
└─────────────────────────────────┘
┌──────────────┬──────────────────┐
│  👥 Pelanggan │  📜 Riwayat     │
└──────────────┴──────────────────┘
```

#### Tab 1: Pelanggan
- Lihat daftar semua pelanggan
- Tambah pelanggan baru
- Lihat status kunjungan
- Akses form kunjungan

#### Tab 2: Riwayat
- Lihat semua kunjungan
- Filter berdasarkan tanggal
- Lihat detail kunjungan
- Cek lokasi GPS

### Menu Drawer

Tap ikon **☰** (hamburger) di kiri atas untuk membuka menu:

- **Profil** - Lihat email Anda
- **Daftar Pelanggan** - Ke tab pelanggan
- **Riwayat Kunjungan** - Ke tab riwayat
- **Keluar** - Logout dari aplikasi

---

## 3. Mengelola Pelanggan

### Melihat Daftar Pelanggan

1. Tap tab **Pelanggan** di bottom navigation
2. Scroll untuk melihat semua pelanggan
3. Setiap kartu menampilkan:
   - 📛 Nama pelanggan
   - 📍 Alamat
   - 🏷️ Status (badge berwarna)

### Status Pelanggan

| Status | Warna | Arti |
|--------|-------|------|
| 🟠 Belum dikunjungi | Orange | Belum pernah dikunjungi |
| 🟢 Sudah dikunjungi | Hijau | Sudah pernah dikunjungi |
| 🔵 Berminat | Biru | Tertarik dengan produk |
| 🔴 Tidak berminat | Merah | Tidak tertarik |

### Menambah Pelanggan Baru

1. Tap tombol **+ Tambah Pelanggan** (floating button)
2. Isi form:
   - **Nama Pelanggan** (wajib)
   - **Alamat** (wajib)
3. Tap tombol **SIMPAN**
4. Pelanggan baru akan muncul di daftar

### Tips Menambah Pelanggan

✅ **DO:**
- Gunakan nama lengkap (PT. ABC, Toko XYZ)
- Tulis alamat lengkap dengan nomor
- Cek ejaan sebelum simpan

❌ **DON'T:**
- Jangan gunakan singkatan tidak jelas
- Jangan skip alamat
- Jangan duplikat data

---

## 4. Mencatat Kunjungan

### Langkah-langkah

#### Step 1: Pilih Pelanggan
1. Di tab **Pelanggan**, tap **kartu pelanggan** yang akan dikunjungi
2. Form kunjungan akan terbuka

#### Step 2: Isi Form Kunjungan

Form akan menampilkan:

**A. Info Pelanggan (Otomatis)**
- Nama pelanggan
- Alamat pelanggan

**B. Status Kunjungan (Pilih salah satu)**
- 👍 **Berminat** - Pelanggan tertarik
- 👎 **Tidak berminat** - Pelanggan tidak tertarik
- ⏰ **Perlu follow-up** - Perlu kunjungan lagi

**C. Catatan (Wajib diisi)**
- Tulis hasil kunjungan
- Minat produk apa
- Kendala atau kebutuhan
- Rencana follow-up

**D. Lokasi GPS (Otomatis)**
- 🟢 **GPS Fixed** - Lokasi berhasil didapat
- 🟠 **Getting location...** - Sedang mencari GPS
- 🔴 **GPS Error** - Gagal mendapat lokasi

#### Step 3: Simpan Kunjungan

1. Pastikan semua field terisi
2. Pastikan GPS sudah **fixed** (hijau)
3. Tap tombol **SIMPAN KUNJUNGAN**
4. Tunggu konfirmasi sukses
5. Otomatis kembali ke daftar pelanggan

### Data yang Tersimpan

Setiap kunjungan menyimpan:
- ✅ Nama pelanggan
- ✅ Status hasil kunjungan
- ✅ Catatan lengkap
- ✅ Waktu kunjungan (otomatis)
- ✅ Lokasi GPS (latitude, longitude)

### Tips Mencatat Kunjungan

#### GPS Tips
- 📶 Pastikan GPS aktif di device
- 🌍 Tunggu 5-10 detik untuk GPS lock
- 🏢 Di dalam gedung mungkin lebih lama
- 🌤️ Di luar ruangan lebih cepat

#### Catatan Tips
- 📝 Tulis detail dan jelas
- 💡 Catat minat produk spesifik
- 📞 Catat nomor kontak jika ada
- 📅 Catat jadwal follow-up jika perlu

#### Contoh Catatan Bagus
```
✅ "Pelanggan tertarik dengan Produk A dan B. 
    Budget sekitar 10 juta. Minta proposal 
    detail. Follow-up minggu depan."

❌ "Oke"
❌ "Tertarik"
```

---

## 5. Melihat Riwayat

### Akses Riwayat

1. Tap tab **Riwayat** di bottom navigation
2. Lihat daftar semua kunjungan (terbaru di atas)

### Informasi di Kartu Riwayat

Setiap kartu menampilkan:
- 📛 Nama pelanggan
- 📅 Tanggal & waktu kunjungan
- 🏷️ Status hasil kunjungan

### Melihat Detail Kunjungan

1. Tap **kartu kunjungan** yang ingin dilihat
2. Bottom sheet akan muncul dengan detail:
   - 👤 Nama pelanggan
   - 📊 Status hasil
   - ⏰ Waktu kunjungan
   - 📍 Lokasi GPS (koordinat)
   - 📝 Catatan lengkap
3. Tap **TUTUP** untuk kembali

### Filter & Sort

Riwayat otomatis diurutkan:
- 🔝 Terbaru di atas
- 🔽 Terlama di bawah

---

## 6. Tips & Trik

### Untuk Performa Terbaik

#### Sebelum Mulai Kerja
- ✅ Charge baterai penuh
- ✅ Aktifkan GPS
- ✅ Cek koneksi internet
- ✅ Login dengan "Ingat saya"

#### Saat Kunjungan
- ✅ Buka form sebelum masuk lokasi (GPS sudah lock)
- ✅ Tulis catatan detail
- ✅ Simpan segera setelah kunjungan
- ✅ Cek konfirmasi sukses

#### Akhir Hari
- ✅ Cek riwayat kunjungan hari ini
- ✅ Pastikan semua tersimpan
- ✅ Review catatan untuk besok

### Hemat Baterai

- 🔋 Matikan GPS saat tidak digunakan
- 🔋 Tutup aplikasi lain
- 🔋 Kurangi brightness layar
- 🔋 Gunakan mode hemat daya

### Hemat Data Internet

- 📶 Data hanya digunakan saat:
  - Login
  - Simpan kunjungan
  - Load daftar pelanggan
- 📶 GPS tidak butuh internet
- 📶 Estimasi: ~1-2 MB per hari

---

## 7. FAQ

### Umum

**Q: Apakah bisa digunakan offline?**
A: Saat ini belum support offline. Butuh internet untuk simpan data.

**Q: Berapa lama data tersimpan?**
A: Data tersimpan permanen di cloud (Firebase).

**Q: Apakah data aman?**
A: Ya, data terenkripsi dan hanya bisa diakses oleh user yang login.

### Login

**Q: Lupa password?**
A: Hubungi admin untuk reset password.

**Q: Apakah bisa ganti email?**
A: Hubungi admin untuk ganti email.

### Pelanggan

**Q: Bisa edit data pelanggan?**
A: Saat ini belum ada fitur edit. Akan ditambahkan di versi berikutnya.

**Q: Bisa hapus pelanggan?**
A: Saat ini belum ada fitur hapus. Hubungi admin jika perlu.

**Q: Maksimal berapa pelanggan?**
A: Tidak ada batasan jumlah pelanggan.

### Kunjungan

**Q: GPS tidak bisa lock?**
A: Coba:
- Keluar ke area terbuka
- Restart GPS
- Restart aplikasi
- Tunggu lebih lama (1-2 menit)

**Q: Bisa edit kunjungan yang sudah disimpan?**
A: Tidak bisa. Pastikan data benar sebelum simpan.

**Q: Bisa hapus kunjungan?**
A: Tidak bisa. Hubungi admin jika ada kesalahan.

**Q: Bisa kunjungan tanpa GPS?**
A: Tidak bisa. GPS wajib untuk validasi lokasi.

### Riwayat

**Q: Bisa export data?**
A: Saat ini belum bisa. Fitur export akan ditambahkan.

**Q: Bisa filter berdasarkan tanggal?**
A: Saat ini belum ada. Akan ditambahkan di versi berikutnya.

**Q: Bisa lihat di maps?**
A: Saat ini belum ada. Akan ditambahkan di versi berikutnya.

---

## 📞 Bantuan & Support

Jika mengalami masalah:

1. **Cek FAQ** di atas
2. **Restart aplikasi**
3. **Cek koneksi internet**
4. **Hubungi admin** jika masih bermasalah

---

## 🎯 Checklist Harian

Gunakan checklist ini setiap hari:

### Pagi
- [ ] Charge baterai penuh
- [ ] Login aplikasi
- [ ] Cek daftar pelanggan hari ini
- [ ] Aktifkan GPS

### Saat Kunjungan
- [ ] Buka form kunjungan
- [ ] Tunggu GPS lock
- [ ] Isi form lengkap
- [ ] Simpan dan cek konfirmasi

### Sore
- [ ] Review riwayat hari ini
- [ ] Pastikan semua tersimpan
- [ ] Catat follow-up untuk besok

---

**Happy Canvassing! 🚀**

*Versi: 1.0.0*
*Last Updated: 2025-10-30*
