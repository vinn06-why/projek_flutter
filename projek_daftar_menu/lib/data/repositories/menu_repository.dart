import 'package:projek_daftar_menu/models/menu_item.dart';

class RepositoryException implements Exception {
  final String message; // menyimpan pesan error
  const RepositoryException(this.message);

  //tampilkan pesan error
  @override
  String toString() => 'RepositoryException: $message';
}

abstract class MenuRepository {
  // mengambil semua data menu dari repository
  Future<List<MenuItem>> getAll();

  // mengambil data dari id
  Future<MenuItem?> getById(int id);

  // menuitem.item menerima satu objek sebagai parameter
  // menamvahkanmenu baru
  Future<MenuItem> add(MenuItem item);
 
  Future<void> update(MenuItem item); //memperbarui menu yg sdh ada

  Future<void> delete(int id); // menghapus menu
}
