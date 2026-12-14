import 'package:flutter/material.dart';
import 'menu_detail_screen.dart';
import 'menu_form_screen.dart';

class MenuItemDummy {
  final int? id;
  final String nama;
  final String kategori;
  final int harga;
  final bool tersedia;
  final String catatan;

  const MenuItemDummy({
    this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    required this.tersedia,
    this.catatan = '',
  });
}

class MenuListScreen extends StatefulWidget {
  const MenuListScreen({super.key});

  @override
  State<MenuListScreen> createState() => _MenuListScreenState();
}

class _MenuListScreenState extends State<MenuListScreen> {
  final List<MenuItemDummy> _menus = [
    const MenuItemDummy(
      id: 1,
      nama: 'Nasi Goreng Spesial',
      kategori: 'Makanan',
      harga: 18000,
      tersedia: true,
      catatan: 'Pedas sedang',
    ),
    const MenuItemDummy(
      id: 2,
      nama: 'Es Teh Manis',
      kategori: 'Minuman',
      harga: 5000,
      tersedia: false,
      catatan: 'Gula terpisah',
    ),
  ];

  int _nextId = 3;

  String _formatRupiah(int harga) {
    final str = harga.toString();
    final buffer = StringBuffer();
    int count = 0;
    for (int i = str.length - 1; i >= 0; i--) {
      buffer.write(str[i]);
      count++;
      if (count % 3 == 0 && i != 0) {
        buffer.write('.');
      }
    }
    return 'Rp ${buffer.toString().split('').reversed.join()}';
  }

  Future<void> _bukaFormTambah() async {
    final hasil = await Navigator.push<MenuItemDummy>(
      context,
      MaterialPageRoute(
        builder: (_) => const MenuFormScreen(),
      ),
    );

    if (hasil != null && mounted) {
      setState(() {
        final newItem = MenuItemDummy(
          id: hasil.id ?? _nextId++,
          nama: hasil.nama,
          kategori: hasil.kategori,
          harga: hasil.harga,
          tersedia: hasil.tersedia,
          catatan: hasil.catatan,
        );
        _menus.add(newItem);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Menambahkan "${hasil.nama}"')),
      );
    }
  }

  Future<void> _bukaDetail(int index) async {
    final targetItem = _menus[index];
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MenuDetailScreen(item: targetItem),
      ),
    );

    if (result == null || !mounted) return;

    final action = result['action'];
    final updatedItem = result['item'];

    if (action == 'update' && updatedItem is MenuItemDummy) {
      setState(() {
        _menus[index] = MenuItemDummy(
          id: targetItem.id,
          nama: updatedItem.nama,
          kategori: updatedItem.kategori,
          harga: updatedItem.harga,
          tersedia: updatedItem.tersedia,
          catatan: updatedItem.catatan,
        );
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Memperbarui "${updatedItem.nama}"')),
      );
    } else if (action == 'delete') {
      setState(() {
        _menus.removeAt(index);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Menghapus "${targetItem.nama}"')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Menu'),
      ),
      body: _menus.isEmpty
          ? const Center(
              child: Text('Belum ada daftar menu'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _menus.length,
              itemBuilder: (context, index) {
                final item = _menus[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    title: Text(
                      item.nama,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle:
                        Text('${item.kategori} • ${_formatRupiah(item.harga)}'),
                    trailing: Chip(
                      label: Text(item.tersedia ? 'Tersedia' : 'Habis'),
                    ),
                    onTap: () => _bukaDetail(index),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _bukaFormTambah,
        child: const Icon(Icons.add),
      ),
    );
  }
}