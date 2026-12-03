# Aplikasi Wisata Sumatera Utara

Aplikasi katalog destinasi wisata Sumatera Utara yang dikembangkan menggunakan Flutter dengan tampilan responsif.

## 1. Identitas Mahasiswa

- **Nama:** Dwi Nina Putri Anak Kampung
- **NIM:** 4241250010
- **Mata Kuliah:** Pemrograman Mobile
- **Tugas:** Tugas Rutin 6

## 2. Deskripsi Aplikasi

Aplikasi ini menyediakan informasi enam destinasi wisata di Sumatera Utara, yaitu Danau Toba, Bukit Lawang, Berastagi, Istana Maimun, Air Terjun Sipiso-piso, dan Tangkahan.

Fitur aplikasi meliputi halaman daftar wisata, halaman detail destinasi, dan halaman tentang aplikasi. Pengguna dapat memilih destinasi untuk melihat informasi lokasi, deskripsi, kategori, dan harga tiket.

## 3. Screenshot Aplikasi

### Tampilan Ponsel

**Halaman Daftar Wisata**

![Daftar Wisata Ponsel](screenshots/daftar_ponsel.png)

**Halaman Detail Wisata**

![Detail Wisata Ponsel](screenshots/detail_ponsel.png)

### Tampilan Tablet

**Halaman Daftar Wisata**

![Daftar Wisata Tablet](screenshots/daftar_tablet.png)

**Halaman Detail Wisata**

![Detail Wisata Tablet](screenshots/detail_tablet.png)

## 4. Penjelasan Desain Responsif

Desain responsif diterapkan agar aplikasi dapat digunakan pada perangkat dengan ukuran layar berbeda. Pada halaman daftar wisata, LayoutBuilder digunakan untuk menyesuaikan jumlah kolom berdasarkan lebar layar. Tampilan ponsel menggunakan dua kolom, sedangkan tampilan tablet menggunakan tiga kolom sehingga informasi destinasi dapat ditampilkan lebih luas dan teratur.

Pada halaman detail, susunan gambar dan informasi juga menyesuaikan ukuran layar. Pada layar ponsel, gambar dan informasi disusun secara vertikal agar mudah dibaca. Sementara itu, pada layar tablet, gambar ditempatkan di sebelah kiri dan informasi destinasi di sebelah kanan. MediaQuery digunakan untuk menyesuaikan komponen navigasi dengan ukuran layar. Dengan penerapan tersebut, aplikasi memiliki tampilan yang lebih teratur, mudah digunakan, dan mengurangi risiko tampilan meluap (overflow) pada berbagai perangkat.

## 5. Pengujian

Pengujian dilakukan menggunakan perintah:

- `flutter analyze` — No issues found.
- `flutter test` — All tests passed.

## 6. Penggunaan AI

Dalam pengerjaan proyek ini, AI dimanfaatkan sebagai pendamping untuk membantu memahami penggunaan widget Flutter, pengaturan tampilan responsif, serta navigasi antarhalaman menggunakan GoRouter. AI juga digunakan untuk membantu mengidentifikasi kesalahan ketika proses pengembangan dan memberikan alternatif penyelesaian. Setiap saran yang diberikan disesuaikan kembali dengan kebutuhan aplikasi, kemudian dilakukan pemeriksaan dan pengujian untuk memastikan aplikasi berjalan sesuai dengan yang diharapkan.