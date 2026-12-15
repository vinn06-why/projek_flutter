/// Kontrak akses mentah ke penyimpanan (baris tabel dalam bentuk Map).
///
/// Dipisah dari repository supaya repository bisa di-unit-test memakai
/// data source palsu tanpa membuka database sungguhan.
abstract class MenuDataSource {
  Future<List<Map<String, Object?>>> queryAll();

  Future<Map<String, Object?>?> queryById(int id);

  /// Mengembalikan id baris yang baru dibuat.
  Future<int> insert(Map<String, Object?> row);

  /// Mengembalikan jumlah baris yang berubah (0 = id tidak ditemukan).
  Future<int> update(int id, Map<String, Object?> row);

  /// Mengembalikan jumlah baris yang terhapus (0 = id tidak ditemukan).
  Future<int> delete(int id);
}
