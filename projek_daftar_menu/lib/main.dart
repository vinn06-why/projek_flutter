import 'package:flutter/material.dart';
// Di Riverpod 3.x, ChangeNotifierProvider dipindah ke legacy.dart.
// Dipakai karena MenuViewModel adalah ChangeNotifier.
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'data/datasources/sqflite_menu_data_source.dart';
import 'data/repositories/local_menu_repository.dart';
import 'data/repositories/menu_repository.dart';
import 'viewmodels/menu_viewmodel.dart';
import 'views/screens/menu_list_screen.dart';

// ---------------------------------------------------------------------------
// Dependency Injection (Peran 2)
//
// Alur dependensi:
//   View -> menuViewModelProvider -> menuRepositoryProvider -> DataSource
//
// ViewModel hanya mengenal abstract class [MenuRepository]. Implementasi
// aslinya (LocalMenuRepository + sqflite) dipasang di sini, dan bisa diganti
// FakeMenuRepository lewat `overrides` saat development atau test.
// ---------------------------------------------------------------------------

/// Menyediakan repository. Mengembalikan tipe abstract [MenuRepository]
/// supaya lapisan di atasnya tidak bergantung pada sqflite.
final menuRepositoryProvider = Provider<MenuRepository>((ref) {
  return LocalMenuRepository(SqfliteMenuDataSource());
});

/// Menyediakan [MenuViewModel] ke View. Data langsung dimuat saat
/// ViewModel pertama kali dibuat.
final menuViewModelProvider = ChangeNotifierProvider<MenuViewModel>((ref) {
  final repository = ref.watch(menuRepositoryProvider);
  return MenuViewModel(repository)..loadMenus();
});

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Menu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
      ),
      home: const MenuListScreen(),
    );
  }
}
