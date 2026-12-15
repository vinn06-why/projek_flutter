import 'package:projek_daftar_menu/data/datasources/menu_data_source.dart';

/// Data source palsu di memori, meniru perilaku sqflite
/// (id otomatis, jumlah baris yang berubah/terhapus).
class FakeMenuDataSource implements MenuDataSource {
  final Map<int, Map<String, Object?>> rows = {};
  int _nextId = 1;

  /// Kalau true, semua method melempar error (mensimulasikan database rusak).
  bool shouldThrow = false;

  void _check() {
    if (shouldThrow) throw Exception('database error');
  }

  @override
  Future<List<Map<String, Object?>>> queryAll() async {
    _check();
    final ids = rows.keys.toList()..sort((a, b) => b.compareTo(a)); // id terbesar dulu
    return [for (final id in ids) {...rows[id]!, 'id': id}];
  }

  @override
  Future<Map<String, Object?>?> queryById(int id) async {
    _check();
    final row = rows[id];
    return row == null ? null : {...row, 'id': id};
  }

  @override
  Future<int> insert(Map<String, Object?> row) async {
    _check();
    final id = _nextId++;
    rows[id] = {...row};
    return id;
  }

  @override
  Future<int> update(int id, Map<String, Object?> row) async {
    _check();
    if (!rows.containsKey(id)) return 0;
    rows[id] = {...row};
    return 1;
  }

  @override
  Future<int> delete(int id) async {
    _check();
    return rows.remove(id) == null ? 0 : 1;
  }
}
