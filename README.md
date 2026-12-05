# Aplikasi Bank Sampah Berbasis JavaFX

Proyek Ujian Akhir Semester (UAS) Mata Kuliah **Pemrograman Berorientasi Objek (PBO)** — Sistem manajemen bank sampah desktop berbasis **JavaFX** dan **JDBC (MariaDB/MySQL)** dengan arsitektur MVC, autentikasi multi-peran (*Admin* & *Warga*), serta fitur cetak struk resi transaksi PDF.

---

## Identitas Kelompok

| Atribut | Keterangan |
| :--- | :--- |
| **Kelompok** | Kelompok 7 |
| **Tema Proyek** | Aplikasi Bank Sampah Berbasis JavaFX |
| **Mata Kuliah** | Pemrograman Berorientasi Objek |
| **Dosen Pengampu** | Taufik Ridwan, M.T. |
| **Program Studi** | Sistem Informasi |
| **Fakultas** | Fakultas Ilmu Komputer |
| **Universitas** | Universitas Singaperbangsa Karawang (2026) |

### Anggota Kelompok

| No | Nama | NIM |
| :-: | :--- | :--- |
| 1 | Muhammad Edward Rafael | `2510631250069` |
| 2 | Mu’taz Al Ghaniy | `2510631250072` |

---

## Deskripsi Singkat Aplikasi

**Aplikasi Bank Sampah** adalah aplikasi desktop untuk membantu pengelolaan operasional bank sampah secara terstruktur dan persisten menggunakan basis data relasional. Warga dapat menyetorkan sampah terpilah (*Plastik*, *Kertas*, dan *Logam*) yang ditimbang dan dikonversi otomatis menjadi poin, kemudian menukarkan poin tersebut sesuai saldo yang tersedia.

### Fitur Utama
- **Autentikasi & Hak Akses Multi-Peran (Admin & Warga):** Halaman login *split-screen* dengan tema dinamis (*Emerald* untuk Admin, *Sky Blue* untuk Warga). Admin memiliki akses penuh ke seluruh modul, sedangkan Warga hanya mengakses Penukaran Poin dan Riwayat miliknya sendiri.
- **Data Warga (CRUD — Khusus Admin):** Tambah, ubah, dan hapus data warga dengan validasi ID unik dan proteksi penghapusan bagi warga yang sudah memiliki transaksi.
- **Penimbangan Sampah (Khusus Admin):** Mencatat setoran sampah dengan perhitungan poin otomatis secara polimorfis (**Plastik:** 100 poin/kg, **Kertas:** 80 poin/kg, **Logam:** 150 poin/kg + bonus 50 poin/kg untuk berat > 3 kg) serta estimasi poin *real-time*.
- **Penukaran Poin:** Menukarkan saldo poin warga dengan validasi saldo (`SaldoTidakCukupException`) dan dialog konfirmasi modern.
- **Riwayat Transaksi & Cetak Resi PDF:** Menampilkan seluruh riwayat transaksi dengan filter per warga dan tipe (`SETOR`/`TUKAR`), dilengkapi tombol **Cetak Resi PDF** (ukuran A6 menggunakan iTextPDF).
- **Antarmuka Modern & Interaktif:** Menggunakan navigasi *sidebar*, kartu ringkasan *Bento Stats* beranimasi, maskot vektor interaktif (`MascotView`), modal modern, notifikasi *toast*, dan *Spotlight Tutorial*.

Dokumentasi lengkap proyek tersedia pada berkas [`docs/laporanakhir.pdf`](docs/laporanakhir.pdf).

---

## Kebutuhan Sistem

| Komponen | Versi / Spesifikasi |
| :--- | :--- |
| **JDK** | OpenJDK 27 (kompatibel JDK 21+) |
| **JavaFX SDK** | JavaFX 26.0.1 (modul `javafx.controls`, tanpa FXML) |
| **DBMS** | MariaDB / MySQL (port default `3306`) |
| **Driver JDBC** | MySQL Connector/J `9.1.0` (`lib/mysql-connector-j-9.1.0.jar`) |
| **Library PDF** | iTextPDF `5.5.13.5` (`lib/itextpdf-5.5.13.5.jar`) |
| **Sistem Operasi** | Linux / Windows (lintas-platform) |

---

## Struktur Direktori

```text
bank_sampah/
├── docs/                  # Laporan akhir proyek (laporanakhir.pdf)
├── javafx/                # JavaFX SDK untuk Linux (opsional jika menjalankan di Linux)
├── lib/                   # Library eksternal (JavaFX, MySQL Connector/J, iTextPDF)
├── release/               # Paket rilis siap pakai (BankSampah.jar)
├── sql/                   # Skrip inisialisasi database (bank_sampah.sql)
├── src/                   # Kode sumber Java (Main, model, dao, db, repository, controller, view, util)
├── run.sh                 # Skrip kompilasi & eksekusi untuk Linux/macOS
├── schema.sql             # Skrip skema database beserta data contoh awal
└── README.md
```

---

## Langkah-Langkah Menjalankan Program

### 1. Clone Repositori
```bash
git clone https://github.com/MbahPinguinSakti/UAS-PBO-Java-3C-Kelompok7.git
cd UAS-PBO-Java-3C-Kelompok7
```

### 2. Siapkan Database (MariaDB / MySQL)
Pastikan layanan MariaDB atau MySQL sudah berjalan, lalu impor skrip database:

```bash
sudo mariadb < sql/bank_sampah.sql
```
*(Atau gunakan `mysql -u root -p < sql/bank_sampah.sql` di Windows/MySQL.)*

Sesuaikan kredensial koneksi database pada [`src/db/DatabaseConnection.java`](src/db/DatabaseConnection.java) jika berbeda dengan konfigurasi lokal Anda:
```java
private static final String URL = "jdbc:mysql://localhost:3306/bank_sampah";
private static final String USERNAME = "root";
private static final String PASSWORD = "123";
```

### 3. Jalankan Aplikasi

#### Opsi A — Linux / macOS (menggunakan `run.sh`)
Pastikan JavaFX SDK Linux tersedia di `javafx/lib/` (atau di `lib/`), lalu jalankan:
```bash
chmod +x run.sh
./run.sh
```

#### Opsi B — Windows (PowerShell / Command Prompt)
Kompilasi dan jalankan langsung dari folder proyek:
```powershell
javac --module-path lib --add-modules javafx.controls -cp "lib\*" -d out (Get-ChildItem -Recurse -Filter *.java src | ForEach-Object FullName)
Copy-Item src\view\*.css out\view\
java --module-path lib --add-modules javafx.controls --enable-native-access=javafx.graphics -cp "out;lib\*" Main
```
Atau jalankan langsung melalui **VS Code** menggunakan konfigurasi pada `.vscode/launch.json` (`Run and Debug` → `Main`), atau melalui JAR rilis:
```powershell
java --module-path lib --add-modules javafx.controls --enable-native-access=javafx.graphics -cp "release\BankSampah.jar;lib\*" Main
```

### 4. Kredensial Login
- **Mode Admin:**
  - Username: `admin`
  - Password: `admin123`
- **Mode Warga:**
  - Masukkan **ID Warga** yang sudah terdaftar pada tabel `warga` di database (misalnya `W001`).
