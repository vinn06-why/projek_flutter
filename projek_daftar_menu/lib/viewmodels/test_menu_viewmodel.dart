import 'package:flutter_test/flutter_test.dart';
import 'package:projek_flutter/data/repositories/fake_menu_repository.dart';
import 'package:projek_flutter/models/menu_item.dart';
import 'package:projek_flutter/viewmodels/menu_viewmodel.dart';

void main() {
  late FakeMenuRepository fakeRepository;
  late MenuViewModel viewModel;

  setUp(() {
    fakeRepository = FakeMenuRepository();
    viewModel = MenuViewModel(fakeRepository);
  });

  test('addMenu mengembalikan false dan mengisi errorMessage jika nama kosong', () async {
    final invalidMenu = MenuItem(id: 1, name: '   ', price: 15000);

    final result = await viewModel.addMenu(invalidMenu);

    expect(result, isFalse);
    expect(viewModel.errorMessage, isNotNull);
    expect(viewModel.menus, isEmpty);
  });

  test('addMenu mengembalikan true dan memperbarui daftar menus saat valid', () async {
    final validMenu = MenuItem(id: 1, name: 'Nasi Goreng', price: 15000);

    final result = await viewModel.addMenu(validMenu);

    expect(result, isTrue);
    expect(viewModel.errorMessage, isNull);
    expect(viewModel.menus.length, 1);
    expect(viewModel.menus.first.name, 'Nasi Goreng');
  });

  test('updateMenu memperbarui data menu yang sudah ada', () async {
    final initial = MenuItem(id: 1, name: 'Es Teh', price: 5000);
    await viewModel.addMenu(initial);

    final updated = MenuItem(id: 1, name: 'Es Teh Manis', price: 6000);
    final result = await viewModel.updateMenu(updated);

    expect(result, isTrue);
    expect(viewModel.menus.first.name, 'Es Teh Manis');
    expect(viewModel.menus.first.price, 6000);
  });

  test('deleteMenu menghapus menu berdasarkan id bertipe int', () async {
    await viewModel.addMenu(MenuItem(id: 1, name: 'Bakso', price: 12000));

    await viewModel.deleteMenu(1);

    expect(viewModel.menus, isEmpty);
  });

  test('clearError mengosongkan errorMessage', () async {
    await viewModel.addMenu(MenuItem(id: 1, name: '', price: 10000));
    expect(viewModel.errorMessage, isNotNull);

    viewModel.clearError();
    expect(viewModel.errorMessage, isNull);
  });
}