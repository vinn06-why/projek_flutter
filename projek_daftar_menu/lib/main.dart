import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/repositories/fake_item_repository.dart';
import 'viewmodels/item_viewmodel.dart';
import 'views/screens/home_screen.dart';

void main() {
  // Ganti FakeItemRepository dengan repository asli saat hari integrasi
  final repository = FakeItemRepository();

  runApp(
    ChangeNotifierProvider(
      create: (_) => ItemViewModel(repository)..loadItems(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Aplikasi MVVM', home: const HomeScreen());
  }
}
