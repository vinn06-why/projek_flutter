import 'package:flutter_test/flutter_test.dart';
import 'package:projek_daftar_menu/data/repositories/local_menu_repository.dart';
import 'package:projek_daftar_menu/data/repositories/menu_repository.dart';
import 'package:projek_daftar_menu/models/menu_item.dart';

import '../helpers/fake_menu_data_source.dart';

void main() { // pengujian
  late FakeMenuDataSource dataSource;
  late LocalMenuRepository repository;

  // data contoh
  const nasiGoreng = MenuItem(
    nama: 'Nasi Goreng',
    kategori: 'Makanan',
    harga: 15000,
    catatan: 'Pedas sedang',
  );
  const esTeh = MenuItem( 
    nama: 'Es Teh',
    kategori: 'Minuman',
    harga: 5000,
    tersedia: false,
  );

  setUp(() { // dijalankan sblm tiap test
    dataSource = FakeMenuDataSource();
    repository = LocalMenuRepository(dataSource);
  });

  group('MenuItem model', () {
    test('toMap lalu fromMap menghasilkan objek yang sama', () {
      final item = nasiGoreng.copyWith(id: 7);
      expect(MenuItem.fromMap(item.toMap()), item);
    });

    test('tersedia disimpan sebagai 1 / 0', () {
      expect(nasiGoreng.toMap()['tersedia'], 1);
      expect(esTeh.toMap()['tersedia'], 0);
    });

    test('toMap tidak menyertakan id kalau masih null', () {
      expect(nasiGoreng.toMap().containsKey('id'), isFalse);
    });
  });

  group('add', () { // fungsi nambah menu
    test('mengembalikan item dengan id baru dan menyimpannya', () async {
      final saved = await repository.add(nasiGoreng);

      expect(saved.id, isNotNull);
      expect(saved.nama, 'Nasi Goreng');
      expect(dataSource.rows.length, 1);
    });

    test('dua item mendapat id berbeda', () async {
      final a = await repository.add(nasiGoreng);
      final b = await repository.add(esTeh);

      expect(a.id, isNot(b.id));
    });
  });

  group('getAll / getById', () {
    test('kosong saat belum ada data', () async {
      expect(await repository.getAll(), isEmpty);
    });

    test('getAll mengembalikan semua item, terbaru di atas', () async {
      await repository.add(nasiGoreng);
      await repository.add(esTeh);

      final result = await repository.getAll();

      expect(result.map((e) => e.nama), ['Es Teh', 'Nasi Goreng']);
      expect(result.first.tersedia, isFalse);
    });

    test('getById menemukan item yang ada', () async {
      final saved = await repository.add(nasiGoreng);

      expect(await repository.getById(saved.id!), saved);
    });

    test('getById mengembalikan null kalau id tidak ada', () async {
      expect(await repository.getById(999), isNull);
    });
  });

  group('update', () {
    test('mengubah data yang tersimpan', () async {
      final saved = await repository.add(nasiGoreng);

      await repository.update(saved.copyWith(harga: 18000, tersedia: false));

      final result = await repository.getById(saved.id!);
      expect(result!.harga, 18000);
      expect(result.tersedia, isFalse);
      expect(result.nama, 'Nasi Goreng'); // field lain tidak berubah
    });

    test('melempar RepositoryException kalau id null', () {
      expect(
        () => repository.update(nasiGoreng),
        throwsA(isA<RepositoryException>()),
      );
    });

    test('melempar RepositoryException kalau id tidak ditemukan', () {
      expect(
        () => repository.update(nasiGoreng.copyWith(id: 999)),
        throwsA(isA<RepositoryException>()),
      );
    });
  });

  group('delete', () {
    test('menghapus item dari penyimpanan', () async {
      final saved = await repository.add(nasiGoreng);

      await repository.delete(saved.id!);

      expect(await repository.getAll(), isEmpty);
    });

    test('hanya menghapus item yang dituju', () async {
      final a = await repository.add(nasiGoreng);
      final b = await repository.add(esTeh);

      await repository.delete(a.id!);

      expect(await repository.getAll(), [b]);
    });

    test('melempar RepositoryException kalau id tidak ditemukan', () {
      expect(
        () => repository.delete(999),
        throwsA(isA<RepositoryException>()),
      );
    });
  });

  group('error dari data source', () {
    test('dibungkus jadi RepositoryException', () {
      dataSource.shouldThrow = true;

      expect(() => repository.getAll(), throwsA(isA<RepositoryException>()));
      expect(() => repository.add(nasiGoreng), throwsA(isA<RepositoryException>()));
      expect(() => repository.delete(1), throwsA(isA<RepositoryException>()));
    });
  });
}
