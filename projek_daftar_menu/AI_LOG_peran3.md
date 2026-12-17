## Nuricha Umi Sabbita (Bita) - View (MenuListScreen, MenuFormScreen, MenuDetailScreen)
* *1 | 10-12 | Gemini*
  * Prompt: Pola form bersama untuk mode tambah dan edit menu di Flutter
  * Hasil dipakai: Sebagian
  * Perubahan & alasan: Menyesuaikan nilai awal field, status tersedia default true, dan label tombol agar sesuai alur aplikasi
* *2 | 12-12 | Claude*
  * Prompt: Alur balikan Navigator.pop dari detail saat edit atau hapus menu
  * Hasil dipakai: Sebagian
  * Perubahan & alasan: Menambahkan pengecekan mounted dan flag _hasUpdated agar daftar menu tidak ter-update jika batal
* *3 | 14-12 | Gemini*
  * Prompt: Penyebab Out of memory di dartvm.exe saat flutter run ke Chrome
  * Hasil dipakai: Ya
  * Perubahan & alasan: Menutup aplikasi berat dan mengatur paging file Windows agar proses debug berjalan stabil

### Refleksi singkat
* Bagian yang paling banyak dibantu AI: Diskusi alur navigasi antar-layar, pengecekan edge case perubahan data, dan pelacakan error out of memory saat debug.
* Kesalahan AI yang saya temukan dan perbaiki: Saran awal sempat mengasumsikan navigasi langsung mengubah list tanpa mengecek kondisi batal/kembali, sehingga saya perbaiki dengan mounted dan kondisi hasil balikan (result).
* Hal yang saya pelajari: Memahami siklus hidup widget (initState, dispose, mounted), validasi form, dan alur Navigator.push/pop secara mandiri sebelum menyatukannya ke proyek.