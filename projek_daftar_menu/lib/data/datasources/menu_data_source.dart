abstract class MenuDataSource {
  Future<List<Map<String, Object?>>> queryAll(); // mengambil smw data

  Future<Map<String, Object?>?> queryById(int id); // mengambil data berdasar id

  Future<int> insert(Map<String, Object?> row); // menambahkan data baru

  Future<int> update(int id, Map<String, Object?> row); // memperbarui data yg sdh ada

  Future<int> delete(int id); // menghapus data 
}