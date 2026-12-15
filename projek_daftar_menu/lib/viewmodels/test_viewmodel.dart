// import 'package:flutter_test/flutter_test.dart';
// import 'package:nama_project/data/repositories/fake_item_repository.dart';
// import 'package:nama_project/models/item.dart';
// import 'package:nama_project/viewmodels/item_viewmodel.dart';

// void main() {
//   late FakeItemRepository fakeRepository;
//   late ItemViewModel viewModel;

//   setUp(() {
//     fakeRepository = FakeItemRepository();
//     viewModel = ItemViewModel(fakeRepository);
//   });

//   test('state menjadi empty ketika data awal kosong', () async {
//     await viewModel.loadItems();

//     expect(viewModel.state, ViewState.empty);
//     expect(viewModel.items, isEmpty);
//   });

//   test('gagal menambah data dan masuk state error jika judul kosong', () async {
//     final result = await viewModel.addItem('   ', 'Catatan uji');

//     expect(result, isFalse);
//     expect(viewModel.state, ViewState.error);
//     expect(viewModel.errorMessage, isNotNull);
//   });

//   test('berhasil menambah data dan memuat ulang daftar item', () async {
//     final result = await viewModel.addItem('Tugas Flutter', 'Kerjakan MVVM');

//     expect(result, isTrue);
//     expect(viewModel.state, ViewState.success);
//     expect(viewModel.items.length, 1);
//     expect(viewModel.items.first.title, 'Tugas Flutter');
//   });

//   test('berhasil menghapus item berdasarkan id', () async {
//     final item = Item(id: '1', title: 'Item Hapus', note: '');
//     await fakeRepository.addItem(item);

//     await viewModel.deleteItem('1');

//     expect(viewModel.items, isEmpty);
//     expect(viewModel.state, ViewState.empty);
//   });
// }