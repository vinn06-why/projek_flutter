import '../../models/menu_item.dart';
import 'menu_repository.dart';

/// Repository palsu (data di memori) untuk dipakai Peran 2 dan Peran 3
/// saat development dan test, sebelum repository asli siap.
class FakeMenuRepository implements MenuRepository {
  /// Kalau true, setiap method melempar [RepositoryException].
  /// Berguna untuk menguji state error di ViewModel.
  bool shouldFail;

  final List<MenuItem> _items = [];
  int _nextId = 1;

  FakeMenuRepository({
    List<MenuItem> initial = const [],
    this.shouldFail = false,
  }) {
    for (final item in initial) {
      _items.add(item.copyWith(id: _nextId++));
    }
  }

  void _checkFail() {
    if (shouldFail) {
      throw const RepositoryException('Fake repository error');
    }
  }

  @override
  Future<List<MenuItem>> getAll() async {
    _checkFail();
    return _items.reversed.toList(); // terbaru di atas, sama seperti yang asli
  }

  @override
  Future<MenuItem?> getById(int id) async {
    _checkFail();
    for (final item in _items) {
      if (item.id == id) return item;
    }
    return null;
  }

  @override
  Future<MenuItem> add(MenuItem item) async {
    _checkFail();
    final saved = item.copyWith(id: _nextId++);
    _items.add(saved);
    return saved;
  }

  @override
  Future<void> update(MenuItem item) async {
    _checkFail();
    final index = _items.indexWhere((e) => e.id == item.id);
    if (item.id == null || index == -1) {
      throw const RepositoryException('Menu tidak ditemukan');
    }
    _items[index] = item;
  }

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
