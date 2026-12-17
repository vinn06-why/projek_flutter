import 'package:flutter_test/flutter_test.dart';
import 'package:projek_daftar_menu/data/repositories/fake_menu_repository.dart';
import 'package:projek_daftar_menu/models/menu_item.dart';
import 'package:projek_daftar_menu/viewmodels/menu_viewmodel.dart';

void main() {
  late FakeMenuRepository fakeRepository;
  late MenuViewModel viewModel;

  setUp(() {
    fakeRepository = FakeMenuRepository();
    viewModel = MenuViewModel(fakeRepository);
  });

  test(
    'addMenu mengembalikan false dan mengisi errorMessage jika nama kosong',
    () async {
      final invalidMenu = MenuItem(
        id: 1,
        nama: '',
        harga: 15000,
        kategori: 'Makanan',
      );

      final result = await viewModel.addMenu(invalidMenu);

      expect(result, isFalse);
      expect(viewModel.errorMessage, isNotNull);
      expect(viewModel.menus, isEmpty);
    },
  );

  test(
    'addMenu mengembalikan true dan memperbarui daftar menus saat valid',
    () async {
      final validMenu = MenuItem(
        id: 1,
        nama: 'Nasi Goreng',
        harga: 15000,
        kategori: 'Makanan',
      );

      final result = await viewModel.addMenu(validMenu);

      expect(result, isTrue);
      expect(viewModel.errorMessage, isNull);
      expect(viewModel.menus.length, 1);
      expect(viewModel.menus.first.nama, 'Nasi Goreng');
    },
  );

  test('updateMenu memperbarui data menu yang sudah ada', () async {
    final initial = MenuItem(
      id: 1,
      nama: 'Es Teh',
      harga: 5000,
      kategori: 'Minuman',
      tersedia: true,
    );
    await viewModel.addMenu(initial);

    final updated = MenuItem(
      id: 1,
      nama: 'Es Teh Manis',
      harga: 6000,
      kategori: 'Minuman',
      tersedia: true,
    );
    final result = await viewModel.updateMenu(updated);

    expect(result, isTrue);
    expect(viewModel.menus.first.nama, 'Es Teh Manis');
    expect(viewModel.menus.first.harga, 6000);
  });

  test('deleteMenu menghapus menu berdasarkan id bertipe int', () async {
    await viewModel.addMenu(
      MenuItem(
        id: 1,
        nama: 'Bakso',
        harga: 12000,
        kategori: 'Makanan',
        tersedia: true,
      ),
    );

    await viewModel.deleteMenu(1);

    expect(viewModel.menus, isEmpty);
  });

  test('clearError mengosongkan errorMessage', () async {
    await viewModel.addMenu(
      MenuItem(
        id: 1,
        nama: '',
        harga: 10000,
        kategori: 'Makanan',
        tersedia: true,
      ),
    );
    expect(viewModel.errorMessage, isNotNull);

    viewModel.clearError();
    expect(viewModel.errorMessage, isNull);
  });
}
