// import 'package:flutter/foundation.dart';
// import '../models/item.dart';
// import '../data/repositories/item_repository.dart';

// enum ViewState { idle, loading, success, empty, error }

// class ItemViewModel extends ChangeNotifier {
//   final ItemRepository _repository;

//   ItemViewModel(this._repository);

//   ViewState _state = ViewState.idle;
//   ViewState get state => _state;

//   List<Item> _items = [];
//   List<Item> get items => List.unmodifiable(_items);

//   String? _errorMessage;
//   String? get errorMessage => _errorMessage;

//   Future<void> loadItems() async {
//     _setLoading();
//     try {
//       final result = await _repository.getItems();
//       _items = result;
//       _errorMessage = null;
//       _state = _items.isEmpty ? ViewState.empty : ViewState.success;
//     } catch (e) {
//       _errorMessage = 'Gagal memuat data: $e';
//       _state = ViewState.error;
//     }
//     notifyListeners();
//   }

//   Future<bool> addItem(String title, String note) async {
//     final validationError = _validateInput(title);
//     if (validationError != null) {
//       _errorMessage = validationError;
//       _state = ViewState.error;
//       notifyListeners();
//       return false;
//     }

//     _setLoading();
//     try {
//       final newItem = Item(
//         id: DateTime.now().millisecondsSinceEpoch.toString(),
//         title: title.trim(),
//         note: note.trim(),
//       );
//       await _repository.addItem(newItem);
//       await loadItems();
//       return true;
//     } catch (e) {
//       _errorMessage = 'Gagal menambah data: $e';
//       _state = ViewState.error;
//       notifyListeners();
//       return false;
//     }
//   }

//   Future<bool> updateItem(Item item) async {
//     final validationError = _validateInput(item.title);
//     if (validationError != null) {
//       _errorMessage = validationError;
//       _state = ViewState.error;
//       notifyListeners();
//       return false;
//     }

//     _setLoading();
//     try {
//       await _repository.updateItem(item);
//       await loadItems();
//       return true;
//     } catch (e) {
//       _errorMessage = 'Gagal mengubah data: $e';
//       _state = ViewState.error;
//       notifyListeners();
//       return false;
//     }
//   }

//   Future<void> deleteItem(String id) async {
//     _setLoading();
//     try {
//       await _repository.deleteItem(id);
//       await loadItems();
//     } catch (e) {
//       _errorMessage = 'Gagal menghapus data: $e';
//       _state = ViewState.error;
//       notifyListeners();
//     }
//   }

//   String? _validateInput(String title) {
//     if (title.trim().isEmpty) {
//       return 'Judul tidak boleh kosong.';
//     }
//     if (title.trim().length < 3) {
//       return 'Judul minimal 3 karakter.';
//     }
//     return null;
//   }

//   void _setLoading() {
//     _state = ViewState.loading;
//     _errorMessage = null;
//     notifyListeners();
//   }
// }