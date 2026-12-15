import 'package:projek_daftar_menu/models/menu_item.dart';

/// Error yang dilempar repository. ViewModel cukup menangkap tipe ini
/// dan menampilkan [message] sebagai state error.
class RepositoryException implements Exception {
  final String message;
  const RepositoryException(this.message);

  @override
  String toString() => 'RepositoryException: $message';
}

/// Kontrak akses data menu.
///
/// ViewModel hanya mengenal class ini, bukan sqflite / Hive / Firebase.
/// Implementasi: [LocalMenuRepository] (asli) dan [FakeMenuRepository] (test).
abstract class MenuRepository {
  /// Semua menu, diurutkan dari yang terbaru ditambahkan.
  Future<List<MenuItem>> getAll();

  /// Menu dengan [id] tertentu, atau `null` kalau tidak ada.
  Future<MenuItem?> getById(int id);

  /// Menyimpan menu baru. Mengembalikan menu dengan `id` yang sudah terisi.
  Future<MenuItem> add(MenuItem item);

  /// Mengubah menu yang sudah ada (dicari lewat `item.id`).
  /// Melempar [RepositoryException] kalau id null atau data tidak ditemukan.
  Future<void> update(MenuItem item);

  /// Menghapus menu. Melempar [RepositoryException] kalau data tidak ditemukan.
  Future<void> delete(int id);
}
