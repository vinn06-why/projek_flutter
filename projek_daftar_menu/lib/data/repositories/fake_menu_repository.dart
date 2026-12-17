import '../../models/menu_item.dart';
import 'menu_repository.dart';

class FakeMenuRepository implements MenuRepository {
  bool shouldFail; // error atau tdk

  final List<MenuItem> _items = []; //menyimpan data sementara
  int _nextId = 1;

  FakeMenuRepository({
    List<MenuItem> initial = const [], // data awal
    this.shouldFail = false,
  }) {
    for (final item in initial) {
      _items.add(item.copyWith(id: _nextId++));
    }
  }

  // memeriksa apakah harus error
  void _checkFail() {
    if (shouldFail) {
      throw const RepositoryException('Fake repository error');
    }
  }

  // getAll
  @override
  Future<List<MenuItem>> getAll() async {
    _checkFail();
    return _items.reversed.toList();
  }

  // getById
  @override
  Future<MenuItem?> getById(int id) async {
    _checkFail();
    for (final item in _items) {
      if (item.id == id) return item;
    }
    return null;
  }

  // add
  @override
  Future<MenuItem> add(MenuItem item) async {
    _checkFail();
    final saved = item.copyWith(id: _nextId++);
    _items.add(saved);
    return saved;
  }

  // update
  @override
  Future<void> update(MenuItem item) async {
    _checkFail();
    final index = _items.indexWhere((e) => e.id == item.id);
    if (item.id == null || index == -1) {
      throw const RepositoryException('Menu tidak ditemukan');
    }
    _items[index] = item;
  }

  // delete
  @override
  Future<void> delete(int id) async {
    _checkFail();
    final index = _items.indexWhere((e) => e.id == id);
    if (index == -1) {
      throw const RepositoryException('Menu tidak ditemukan');
    }
    _items.removeAt(index);
  }
}
