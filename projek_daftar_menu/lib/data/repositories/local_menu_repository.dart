import 'package:projek_daftar_menu/models/menu_item.dart';
import 'package:projek_daftar_menu/data/datasources/menu_data_source.dart';
import 'package:projek_daftar_menu/data/repositories/menu_repository.dart';

/// Implementasi asli [MenuRepository]: menerjemahkan antara [MenuItem]
/// dan baris Map dari [MenuDataSource].
class LocalMenuRepository implements MenuRepository {
  final MenuDataSource _dataSource;

  LocalMenuRepository(this._dataSource);

  @override
  Future<List<MenuItem>> getAll() {
    return _guard('Gagal memuat daftar menu', () async {
      final rows = await _dataSource.queryAll();
      return rows.map(MenuItem.fromMap).toList();
    });
  }

  @override
  Future<MenuItem?> getById(int id) {
    return _guard('Gagal memuat menu', () async {
      final row = await _dataSource.queryById(id);
      return row == null ? null : MenuItem.fromMap(row);
    });
  }

  @override
  Future<MenuItem> add(MenuItem item) {
    return _guard('Gagal menambah menu', () async {
      // Baris baru tidak boleh membawa id lama; database yang membuat id.
      final row = item.toMap()..remove('id');
      final newId = await _dataSource.insert(row);
      return item.copyWith(id: newId);
    });
  }

  @override
  Future<void> update(MenuItem item) {
    return _guard('Gagal mengubah menu', () async {
      final id = item.id;
      if (id == null) {
        throw const RepositoryException('Menu belum punya id, tidak bisa diubah');
      }
      final row = item.toMap()..remove('id');
      final changed = await _dataSource.update(id, row);
      if (changed == 0) {
        throw const RepositoryException('Menu tidak ditemukan');
      }
    });
  }

  @override
  Future<void> delete(int id) {
    return _guard('Gagal menghapus menu', () async {
      final removed = await _dataSource.delete(id);
      if (removed == 0) {
        throw const RepositoryException('Menu tidak ditemukan');
      }
    });
  }

  /// Error teknis dari data source (mis. DatabaseException) dibungkus
  /// jadi [RepositoryException] agar ViewModel tidak bergantung ke sqflite.
  Future<T> _guard<T>(String message, Future<T> Function() action) async {
    try {
      return await action();
    } on RepositoryException {
      rethrow;
    } catch (e) {
      throw RepositoryException('$message: $e');
    }
  }
}
