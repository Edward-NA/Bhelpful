# B' Helpful

**Platform volunteering untuk mahasiswa** — menghubungkan Event Organizer (EO) dengan relawan, sekaligus membantu mahasiswa BINUS memantau jam Community Service (Comserv).

> Prototipe aplikasi web untuk proposal **PKM-KC (Karsa Cipta) 2026**: *"B' Helpful: Transformasi Digital Ekosistem Kerelawanan Kampus Berbasis Web"* — Binus University.

---

## Latar Belakang

Mahasiswa BINUS wajib menyelesaikan sejumlah jam Community Service (Comserv) dan mengumpulkan poin Student Activity Transcript (SAT) sebagai syarat kelulusan. Dalam praktiknya:

- **Mahasiswa** kesulitan menemukan kegiatan yang valid karena informasinya tersebar di media sosial dan grup obrolan, serta sulit memantau jam yang sudah terkumpul.
- **Event Organizer** (UKM, himpunan, komunitas, LSM) kesulitan menjangkau relawan yang berkomitmen dan masih merekap pelamar secara manual lewat spreadsheet, sehingga rentan salah rekap atau hilang data.

B' Helpful mendigitalkan siklus tersebut: katalog kegiatan, pendaftaran, seleksi pelamar, dan rekap jam Comserv dalam satu platform.

## Pengguna

| Peran | Kebutuhan |
|---|---|
| **Volunteer** (mahasiswa BINUS / non-BINUS) | Mencari kegiatan, mendaftar, memantau status lamaran dan progres jam Comserv |
| **Event Organizer** | Mempublikasikan kegiatan, menentukan kuota dan reward jam, menyeleksi pelamar |
| **Admin** | Peran tersedia di database; dashboard admin belum dibuat |

## Fitur

### Sudah tersedia di prototipe ini

- **Registrasi & login** dengan pemilihan peran (Volunteer atau Event Organizer). Password disimpan dengan hash bcrypt.
- **Homepage** dengan hero banner bergantian.
- **Places (katalog event)**: menampilkan event yang belum lewat, pencarian berdasarkan judul/lokasi, dan pengurutan berdasarkan tanggal.
- **Pendaftaran event**: volunteer melamar ke event dengan status awal `pending`; lamaran ganda ditolak.
- **Buat event (EO)**: judul, deskripsi, lokasi, tanggal, kuota maksimum, reward jam Comserv, dan unggah gambar banner.
- **Dashboard Volunteer**: progres jam Comserv terhadap target 30 jam, plus riwayat lamaran beserta statusnya. Jam hanya dihitung dari lamaran berstatus `accepted`.
- **Dashboard EO**: daftar pelamar untuk event milik EO tersebut, dengan aksi *accept* / *reject*.
- Halaman **About** dan **Contact**.

### Direncanakan (sesuai proposal & hasil user testing)

- Edit event oleh EO dan ketentuan pelamar (batas jumlah, asal instansi).
- Filter katalog berdasarkan lokasi, kategori, tanggal, dan jenis reward; label event *prize Comserv*.
- Pengurangan kuota otomatis dan pencatatan kehadiran (kolom `attendance` sudah ada di database).
- Integrasi data jam Comserv dengan sistem BINUS.
- Dashboard Admin.
- Tooltip & onboarding untuk pengguna baru, serta konsolidasi menu (masukan dari *think-aloud usability testing*).

## Tech Stack

| Lapisan | Teknologi |
|---|---|
| Frontend | HTML, CSS, JavaScript (vanilla) |
| Backend | PHP (endpoint JSON, tanpa framework) |
| Database | MySQL / MariaDB |
| Server lokal | XAMPP |
| Desain UI/UX | Figma |

> **Catatan:** proposal PKM-KC merencanakan backend berbasis framework CodeIgniter (MVC); implementasi CodeIgniter berada di repo terpisah, [`volunteer-system-ci3`](https://github.com/SamuelKendrik/volunteer-system-ci3). Repo ini adalah versi PHP native.

## Struktur Proyek

```
.
├── index.html          # redirect ke pages/homepage.html
├── pages/              # halaman HTML (home, places, login, register, dashboard, dll.)
├── css/                # style_*.css per halaman
├── js/                 # script_*.js per halaman
├── api/                # endpoint PHP (mengembalikan JSON)
├── config/db.php       # koneksi database
├── database/
│   ├── schema.sql      # struktur tabel
│   └── seed.sql        # data demo
└── assets/             # gambar; assets/uploads/ untuk banner event
```

## Cara Menjalankan (XAMPP)

1. Salin folder proyek ke `C:\xampp\htdocs\` (Windows) atau `htdocs` di sistem operasi lain.
2. Jalankan **Apache** dan **MySQL** dari XAMPP Control Panel.
3. Buka `http://localhost/phpmyadmin`, lalu **Import** berurutan:
   1. `database/schema.sql` (membuat database `webpage` beserta tabelnya)
   2. `database/seed.sql` (data demo, opsional)
4. Sesuaikan kredensial di `config/db.php` bila perlu (default XAMPP: user `root`, tanpa password, database `webpage`).
5. Buka `http://localhost/<nama-folder-proyek>/`.

### Akun demo

Tersedia setelah mengimpor `seed.sql`:

| Peran | Username | Password |
|---|---|---|
| Admin | `admin` | `admin123` |
| Volunteer | `user` | `user123` |
| Event Organizer | `organizer1`, `organizer2`, `organizer3` | `12345678` |

Akun ini hanya untuk demo lokal.

## Endpoint API

Semua endpoint berada di folder `api/` dan menerima/mengembalikan JSON.

| Endpoint | Method | Fungsi |
|---|---|---|
| `register_api.php` | POST | Membuat akun (role `user` atau `organizer`) |
| `login_api.php` | POST | Login dengan username atau email |
| `get_events.php` | GET | Daftar event yang belum lewat |
| `create_event_api.php` | POST (multipart) | Membuat event beserta gambar |
| `apply_event.php` | POST | Volunteer melamar ke event |
| `get_volunteer_dashboard.php` | POST | Riwayat lamaran dan total jam Comserv |
| `get_eo_dashboard.php` | POST | Daftar pelamar untuk event milik EO |
| `update_status.php` | POST | Mengubah status lamaran (`accepted` / `rejected`) |

## Skema Database

Database `webpage` terdiri dari tiga tabel:

- **`users`** — `id`, `username`, `password`, `role` (`admin` / `organizer` / `user`), `email`
- **`events`** — `id`, `title`, `description`, `image_path`, `location`, `event_date`, `max_quota`, `available_slots`, `hours_reward`, `created_by` → `users.id`
- **`registrations`** — `id`, `user_id` → `users.id`, `event_id` → `events.id`, `status` (`pending` / `accepted` / `rejected`), `attendance` (`absent` / `present`), `registered_at`

## Metodologi & Pengujian

Pengembangan memakai metode **Waterfall**: analisis kebutuhan → perancangan sistem (UI/UX di Figma, ERD) → implementasi → pengujian → pemeliharaan.

Pengujian awal dilakukan lewat *think-aloud usability testing*. Hasilnya, tampilan UI yang minimalis dan tata letak dasar diterima dengan baik, dengan dua masukan utama: menambahkan tooltip/onboarding untuk pengguna baru dan menggabungkan beberapa tab menu.

## Catatan & Keterbatasan

Proyek ini merupakan prototipe berbasis CodeIgniter 3 (`Volunteerweb` & `Volunteerapi`). Beberapa validasi inti sudah diperbaiki, namun hal-hal berikut masih menjadi catatan sebelum dipakai di lingkungan produksi:

- **Autentikasi & Otorisasi API:** Sesi login frontend sudah menggunakan PHP Session, namun endpoint REST API (`Volunteerapi`) masih menerima `user_id` dari klien tanpa token autentikasi dan belum memverifikasi kepemilikan event saat EO mengubah status/absensi peserta.
- **Validasi Unggahan Gambar:** Belum ada pembatasan tipe file (ekstensi) maupun ukuran maksimal file saat mengunggah gambar.
- **Keamanan Password:** Penyimpanan dan pengecekan password pengguna masih menggunakan *plaintext* (belum memakai `password_hash()` / `password_verify()`).
- **Konfigurasi Database:** Masih menggunakan kredensial default pengembangan lokal XAMPP (`root` tanpa password); wajib diganti sebelum deployment ke server produksi.

### Perbaikan yang Sudah Diterapkan
- **Validasi Kuota Pendaftaran (`max_quota`):** Endpoint pendaftaran (`Event/register`) sudah memeriksa jumlah peserta terdaftar terhadap `max_quota`, memblokir pendaftaran ganda serta self-join oleh organizer pemilik event, dan meneruskan notifikasi error ke antarmuka web.
  
## Tim

Dikembangkan oleh mahasiswa Computer Science, Binus University:

| Nama | Peran |
|---|---|
| Marco Oden Leo | Project Manager, arsitektur sistem, backend API |
| Yoel Nathanael | Frontend, UI/UX, media sosial |
| Evan Jonathan Tjahjadi | Frontend, aset visual, buku manual |
| Edward Nicholas Adidjaja | QA Tester (black-box testing & UAT) |
| Samuel Kendrik Mursali | Backend & integrasi frontend–backend |

Dosen pendamping: Alvina Aulia, S.Kom., M.TI.

## Tautan

- Desain UI/UX (Figma): [Kelompok 3 – Tugas GSLC 1](https://www.figma.com/design/ZNRnx3V84i7tgs7ltIazfy/Kelompok-3-Tugas-GSLC-1?node-id=0-1&t=mvGWSUGmDW2dbgtI-1)
- Versi CodeIgniter: [SamuelKendrik/volunteer-system-ci3](https://github.com/SamuelKendrik/volunteer-system-ci3)
