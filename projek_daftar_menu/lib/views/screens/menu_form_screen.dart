import 'package:flutter/material.dart';
import 'menu_list_screen.dart';

class MenuFormScreen extends StatefulWidget {
  final MenuItemDummy? initialItem;

  const MenuFormScreen({
    super.key,
    this.initialItem,
  });

  @override
  State<MenuFormScreen> createState() => _MenuFormScreenState();
}

class _MenuFormScreenState extends State<MenuFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _namaController;
  late final TextEditingController _hargaController;
  late final TextEditingController _catatanController;

  final List<String> _kategoriList = const ['Makanan', 'Minuman', 'Snack'];
  late String _selectedKategori;
  late bool _tersedia;

  bool get _isEditing => widget.initialItem != null;

  @override
  void initState() {
    super.initState();
    final item = widget.initialItem;
    _namaController = TextEditingController(text: item?.nama ?? '');
    _hargaController = TextEditingController(
      text: item != null ? item.harga.toString() : '',
    );
    _catatanController = TextEditingController(text: item?.catatan ?? '');

    if (item != null && _kategoriList.contains(item.kategori)) {
      _selectedKategori = item.kategori;
    } else {
      _selectedKategori = _kategoriList.first;
    }

    _tersedia = item?.tersedia ?? true;
  }

  @override
  void dispose() {
    _namaController.dispose();
    _hargaController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  void _simpanForm() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    final parsedHarga = int.tryParse(_hargaController.text.trim()) ?? 0;
    final hasilMenu = MenuItemDummy(
      id: widget.initialItem?.id,
      nama: _namaController.text.trim(),
      kategori: _selectedKategori,
      harga: parsedHarga,
      tersedia: _tersedia,
      catatan: _catatanController.text.trim(),
    );

    Navigator.pop(context, hasilMenu);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Menu' : 'Tambah Menu'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Menu',
                  hintText: 'Contoh: Nasi Goreng Spesial',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama menu wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: _selectedKategori,
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                ),
                items: _kategoriList
                    .map(
                      (kategori) => DropdownMenuItem(
                        value: kategori,
                        child: Text(kategori),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedKategori = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _hargaController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Harga',
                  hintText: 'Contoh: 18000',
                  prefixText: 'Rp ',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final raw = value?.trim() ?? '';
                  if (raw.isEmpty) {
                    return 'Harga wajib diisi';
                  }
                  final harga = int.tryParse(raw);
                  if (harga == null || harga <= 0) {
                    return 'Masukkan angka harga yang valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Status Tersedia'),
                subtitle: Text(
                  _tersedia ? 'Menu siap dijual' : 'Menu sedang habis',
                ),
                value: _tersedia,
                onChanged: (value) {
                  setState(() {
                    _tersedia = value;
                  });
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _catatanController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Catatan (Opsional)',
                  hintText: 'Contoh: Pedas sedang / tanpa bawang',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _simpanForm,
                icon: const Icon(Icons.save),
                label: Text(_isEditing ? 'Simpan Perubahan' : 'Simpan Menu'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}