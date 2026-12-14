import 'package:flutter/material.dart';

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
                    subtitle: Text('${item.kategori} • ${_formatRupiah(item.harga)}'),
                    trailing: Chip(
                      label: Text(item.tersedia ? 'Tersedia' : 'Habis'),
                    ),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Pilih: ${item.nama}')),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Buka halaman Form Tambah Menu')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}