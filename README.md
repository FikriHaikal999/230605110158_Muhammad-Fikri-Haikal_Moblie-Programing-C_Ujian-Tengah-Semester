# 🎬 Movie App

## Deskripsi Singkat

**Movie App** adalah aplikasi mobile sederhana yang dibuat menggunakan **Flutter** untuk memenuhi tugas **Ujian Tengah Semester (UTS) Mata Kuliah Mobile Programming**.  
Aplikasi ini menampilkan daftar film beserta detail informasinya dengan menggunakan data dummy dari file JSON lokal (`assets/data/movies.json`).

## Tujuan Aplikasi

- Menerapkan konsep **layout, widget, dan navigasi antar halaman** pada Flutter.
- Menampilkan **data dinamis** dari sumber lokal (JSON).
- Memberikan contoh implementasi **FutureBuilder**, **ListView**, dan **SingleChildScrollView**.

---

## Daftar Halaman & Fungsinya

| Halaman         | File                         | Fungsi                                                                                              |
| --------------- | ---------------------------- | --------------------------------------------------------------------------------------------------- |
| **Home Page**   | `lib/pages/home_page.dart`   | Menampilkan daftar film rekomendasi dan populer, serta tombol navigasi bawah (BottomNavigationBar). |
| **List Page**   | `lib/pages/list_page.dart`   | Menampilkan seluruh daftar film dalam bentuk list lengkap.                                          |
| **Detail Page** | `lib/pages/detail_page.dart` | Menampilkan detail lengkap dari film yang dipilih (poster, genre, tahun, dan deskripsi).            |

---

## Struktur Folder Utama

lib/
├── main.dart
├── models/
│ └── movie.dart
├── pages/
│ ├── home_page.dart
│ ├── list_page.dart
│ └── detail_page.dart
└── services/
└── data_service.dart

assets/
└── data/
└── movies.json

---

## Cara Menjalankan Aplikasi

1. Pastikan **Flutter SDK** sudah terinstal dan dikonfigurasi.
2. Buka folder proyek di **VS Code** atau **Android Studio**.
3. Jalankan perintah berikut di terminal:

   ```bash
   flutter pub get
   flutter run
   ```

4. Aplikasi akan tampil di emulator atau perangkat fisik Anda.

Catatan Tambahan :

- Data film disimpan dalam file lokal assets/data/movies.json.
- Jika ingin menambah film baru, cukup tambahkan objek baru ke dalam array JSON tersebut.
- Aplikasi ini menggunakan tema Movie App dengan ikon 🎬 dan warna bawaan Material Design.

Pengembang

Nama: Muhammad Fikri Haikal
NIM : 230605110158
Mata Kuliah: Mobile Programming Kelas C
Semester: Ganjil 2025/2026
Dosen Pengampu: A'la Syauqi,M.Kom
