import 'package:flutter/material.dart';
import 'menu_form_screen.dart';
import 'menu_list_screen.dart';

class MenuDetailScreen extends StatefulWidget {
  final MenuItemDummy item;

  const MenuDetailScreen({
    super.key,
    required this.item,
  });

  @override
  State<MenuDetailScreen> createState() => _MenuDetailScreenState();
}

class _MenuDetailScreenState extends State<MenuDetailScreen> {
  late MenuItemDummy _item;
  bool _hasUpdated = false;

  @override
  void initState() {
    super.initState();
    _item = widget.item;
  }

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

  Future<void> _bukaFormEdit() async {
    final hasil = await Navigator.push<MenuItemDummy>(
      context,
      MaterialPageRoute(
        builder: (_) => MenuFormScreen(initialItem: _item),
      ),
    );

    if (hasil != null && mounted) {
      setState(() {
        _item = MenuItemDummy(
          id: _item.id,
          nama: hasil.nama,
          kategori: hasil.kategori,
          harga: hasil.harga,
          tersedia: hasil.tersedia,
          catatan: hasil.catatan,
        );
        _hasUpdated = true;
      });
    }
  }

  Future<void> _konfirmasiHapus() async {
    final yakin = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Menu'),
        content: Text('Yakin ingin menghapus "${_item.nama}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (yakin == true && mounted) {
      Navigator.pop(context, {'action': 'delete', 'item': _item});
    }
  }

  void _kembaliKeList() {
    if (_hasUpdated) {
      Navigator.pop(context, {'action': 'update', 'item': _item});
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _kembaliKeList();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Detail Menu'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: _kembaliKeList,
          ),
          actions: [
            IconButton(
              tooltip: 'Edit',
              icon: const Icon(Icons.edit),
              onPressed: _bukaFormEdit,
            ),
            IconButton(
              tooltip: 'Hapus',
              icon: const Icon(Icons.delete),
              onPressed: _konfirmasiHapus,
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _item.nama,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Chip(
                    label: Text(_item.tersedia ? 'Tersedia' : 'Habis'),
                  ),
                  const Divider(height: 24),
                  _InfoRow(label: 'Kategori', value: _item.kategori),
                  const SizedBox(height: 12),
                  _InfoRow(label: 'Harga', value: _formatRupiah(_item.harga)),
                  const SizedBox(height: 12),
                  _InfoRow(
                    label: 'Catatan',
                    value: _item.catatan.trim().isEmpty ? '-' : _item.catatan,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _bukaFormEdit,
                          icon: const Icon(Icons.edit),
                          label: const Text('Edit'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _konfirmasiHapus,
                          icon: const Icon(Icons.delete),
                          label: const Text('Hapus'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(
          child: Text(value),
        ),
      ],
    );
  }
}