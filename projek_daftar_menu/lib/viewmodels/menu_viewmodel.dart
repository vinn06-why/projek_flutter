import 'package:flutter/foundation.dart';
import '../data/repositories/menu_repository.dart';
import '../models/menu_item.dart';

class MenuViewModel extends ChangeNotifier {
  final MenuRepository _repository;

  MenuViewModel(this._repository);

  List<MenuItem> _menus = [];
  List<MenuItem> get menus => List.unmodifiable(_menus);

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> loadMenus() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final data = await _repository.getMenus();
      _menus = data;
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Gagal memuat menu: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addMenu(MenuItem item) async {
    final validationError = _validateMenu(item);
    if (validationError != null) {
      _errorMessage = validationError;
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _repository.addMenu(item);
      final updated = await _repository.getMenus();
      _menus = updated;
      _errorMessage = null;
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menambah menu: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateMenu(MenuItem item) async {
    final validationError = _validateMenu(item);
    if (validationError != null) {
      _errorMessage = validationError;
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _repository.updateMenu(item);
      final updated = await _repository.getMenus();
      _menus = updated;
      _errorMessage = null;
      return true;
    } catch (e) {
      _errorMessage = 'Gagal mengubah menu: $e';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteMenu(int id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _repository.deleteMenu(id);
      final updated = await _repository.getMenus();
      _menus = updated;
      _errorMessage = null;
    } catch (e) {
      _errorMessage = 'Gagal menghapus menu: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    if (_errorMessage != null) {
      _errorMessage = null;
      notifyListeners();
    }
  }

  String? _validateMenu(MenuItem item) {
    if (item.name.trim().isEmpty) {
      return 'Nama menu tidak boleh kosong.';
    }
    if (item.price <= 0) {
      return 'Harga menu harus lebih dari 0.';
    }
    return null;
  }
}