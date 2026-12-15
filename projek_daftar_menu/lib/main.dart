import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'data/datasources/sqflite_menu_data_source.dart';
import 'data/repositories/local_menu_repository.dart';
import 'data/repositories/menu_repository.dart';
import 'viewmodels/menu_viewmodel.dart';
import 'views/screens/menu_list_screen.dart';

final menuRepositoryProvider = Provider<MenuRepository>((ref) {
  return LocalMenuRepository(SqfliteMenuDataSource());
});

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
