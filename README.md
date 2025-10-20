# Ujian Praktikum Flutter POS SQLite
**Nama Mahasiswa:** Yogi Maulana
**NIM:** 362458302116
**Kelompok:** Kelompok 7

# Laporan Pengembangan Aplikasi POS

## Fitur yang Ditambahkan
1. **Pagination Daftar Transaksi**
   - Daftar transaksi kini mendukung pagination otomatis jika data lebih dari 10 item.
   - Navigasi halaman (next/prev) dan indikator halaman aktif.
   - Model `PaginatedResponse` digunakan untuk parsing data paginasi dari API.

2. **Diskon Otomatis 10%**
   - Jika total transaksi lebih dari Rp50.000, sistem otomatis memberikan diskon 10%.
   - Terdapat tombol khusus di menu untuk menghitung dan menampilkan diskon.
   - Dialog akan muncul menampilkan total diskon dan total akhir setelah diskon.

3. **Laporan Penjualan Harian dengan Filter Tanggal**
   - Halaman laporan harian menampilkan transaksi berdasarkan tanggal yang dipilih.
   - Menggunakan fungsi query di repository untuk mengambil data sesuai tanggal.
   - User dapat memilih tanggal menggunakan date picker dan melihat total penjualan harian.

## File yang Dimodifikasi
- `lib/screens/menu/menu_screen.dart`  
  Menambahkan tombol dan logika diskon otomatis pada menu transaksi.
- `lib/db/repository.dart`  
  Menambah fungsi query untuk laporan penjualan harian berdasarkan tanggal.
- `lib/models/transaction_model.dart`  
  Menyediakan model `PaginatedResponse` untuk mendukung pagination transaksi.
- `lib/screens/transaction/transaction_list_screen.dart`  
  Membuat tampilan daftar transaksi dengan pagination.

## Cara Menjalankan Aplikasi
1. Jalankan perintah `flutter pub get` untuk menginstall semua dependency.
2. Jalankan aplikasi dengan perintah `flutter run` di terminal.
3. Uji fitur-fitur berikut:
   - Cek daftar transaksi, pastikan pagination berjalan jika data > 10.
   - Coba transaksi dengan total > Rp50.000, pastikan diskon otomatis muncul.
   - Buka halaman laporan harian, pilih tanggal, dan cek hasil filter transaksi.

## Catatan
- Pastikan package `intl` sudah terinstall untuk format tanggal dan mata uang.
- Jika menggunakan API, pastikan endpoint dan struktur respons sesuai dengan model yang digunakan.
- Untuk pengujian, data dummy digunakan pada service dan repository.

---

**Dokumentasi ini dibuat otomatis oleh GitHub Copilot berdasarkan perubahan dan fitur yang telah Anda tambahkan.**

