## Alvin wahyu al farichi - ViewModel & State / Integrasi Data
* *1 | 10-12 | Claude*
  * Prompt: Struktur method tambah, edit, dan hapus pada ViewModel
  * Hasil dipakai: Sebagian
  * Perubahan & alasan: Menyederhanakan nama method dan menyesuaikan alur notifikasi perubahan state ke View
* *2 | 12-12 | Gemini*
  * Prompt: Cara menangani data kosong atau gagal saat memuat daftar menu
  * Hasil dipakai: Sebagian
  * Perubahan & alasan: Menyesuaikan pesan status dan state awal agar selaras dengan tampilan MenuListScreen
* *3 | 14-12 | Claude*
  * Prompt: Cek potensi duplikasi data saat item diperbarui berulang
  * Hasil dipakai: Tidak
  * Perubahan & alasan: Menulis logika pembaruan berbasis identitas item sendiri agar lebih ringan dan mudah dibaca tim

### Refleksi singkat
* Bagian yang paling banyak dibantu AI: Review alur transisi state dan skenario data kosong saat pengujian awal.
* Kesalahan AI yang saya temukan dan perbaiki: Usulan awal terlalu abstrak untuk skala fitur menu saat ini, sehingga saya pangkas dan sesuaikan langsung dengan kebutuhan modul.
* Hal yang saya pelajari: Menjaga batas tanggung jawab antara ViewModel dan View agar logika data tidak menumpuk di widget.