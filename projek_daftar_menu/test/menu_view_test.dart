import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:projek_daftar_menu/views/screens/menu_list_screen.dart';

void main() {
  testWidgets('Menampilkan daftar menu awal dan status ketersediaannya',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      const MaterialApp(
        home: MenuListScreen(),
      ),
    );

    // Assert
    expect(find.text('Daftar Menu'), findsOneWidget);
    expect(find.text('Nasi Goreng Spesial'), findsOneWidget);
    expect(find.text('Es Teh Manis'), findsOneWidget);
    expect(find.text('Tersedia'), findsOneWidget);
    expect(find.text('Habis'), findsOneWidget);
  });

  testWidgets('Membuka halaman detail saat item menu diklik',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      const MaterialApp(
        home: MenuListScreen(),
      ),
    );

    // Act
    await tester.tap(find.text('Nasi Goreng Spesial'));
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('Detail Menu'), findsOneWidget);
    expect(find.text('Pedas sedang'), findsOneWidget);
  });

  testWidgets('Membuka halaman tambah menu saat tombol + diklik',
      (WidgetTester tester) async {
    // Arrange
    await tester.pumpWidget(
      const MaterialApp(
        home: MenuListScreen(),
      ),
    );

    // Act
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Assert
    expect(find.text('Tambah Menu'), findsOneWidget);
    expect(find.text('Nama Menu'), findsOneWidget);
    expect(find.text('Simpan Menu'), findsOneWidget);
  });
}