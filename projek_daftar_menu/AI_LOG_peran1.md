## Tika - Model (MenuItemDummy / Struktur Data Menu)
* *1 | 09-12 | Gemini*
  * Prompt: Tipe data yang tepat untuk harga dan tersedia pada model menu
  * Hasil dipakai: Ya
  * Perubahan & alasan: Memakai int untuk harga dan bool untuk status tersedia agar cocok dengan format rupiah dan switch
* *2 | 11-12 | Claude*
  * Prompt: Dampak id nullable saat item baru belum tersimpan
  * Hasil dipakai: Sebagian
  * Perubahan & alasan: Memberi nilai default catatan = '' dan menyesuaikan id? agar aman dipakai di form tambah maupun edit
* *3 | 13-12 | Gemini*
  * Prompt: Cek kesesuaian field model dengan kebutuhan tampilan detail menu
  * Hasil dipakai: Tidak
  * Perubahan & alasan: Menyusun ulang properti dan constructor sendiri berdasarkan hasil diskusi bersama anggota tim

### Refleksi singkat
* Bagian yang paling banyak dibantu AI: Klarifikasi tipe data primitif dan nullable pada model data awal.
* Kesalahan AI yang saya temukan dan perbaiki: Beberapa field awal terlalu banyak untuk tahap prototipe, sehingga saya rapikan sesuai kebutuhan layar yang disepakati.
* Hal yang saya pelajari: Pentingnya mendefinisikan struktur data yang jelas dan konsisten sejak awal sebelum dihubungkan ke form dan daftar.