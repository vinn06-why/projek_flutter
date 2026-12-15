import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'menu_data_source.dart';

/// Implementasi [MenuDataSource] memakai sqflite (database lokal di HP).
class SqfliteMenuDataSource implements MenuDataSource {
  static const String _dbName = 'menu_app.db';
  static const String _table = 'menus';

  Database? _db;

  /// Database dibuka sekali saja (lazy), lalu dipakai ulang.
  Future<Database> get _database async => _db ??= await _open();

  Future<Database> _open() async {
    final path = join(await getDatabasesPath(), _dbName);
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_table (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nama TEXT NOT NULL,
            kategori TEXT NOT NULL,
            harga INTEGER NOT NULL,
            tersedia INTEGER NOT NULL DEFAULT 1,
            catatan TEXT NOT NULL DEFAULT ''
          )
        ''');
      },
    );
  }

  @override
  Future<List<Map<String, Object?>>> queryAll() async {
    final db = await _database;
    return db.query(_table, orderBy: 'id DESC');
  }

  @override
  Future<Map<String, Object?>?> queryById(int id) async {
    final db = await _database;
    final rows = await db.query(_table, where: 'id = ?', whereArgs: [id], limit: 1);
    return rows.isEmpty ? null : rows.first;
  }

  @override
  Future<int> insert(Map<String, Object?> row) async {
    final db = await _database;
    return db.insert(_table, row);
  }

  @override
  Future<int> update(int id, Map<String, Object?> row) async {
    final db = await _database;
    return db.update(_table, row, where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<int> delete(int id) async {
    final db = await _database;
    return db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}
