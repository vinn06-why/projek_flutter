/// Model satu item menu (makanan / minuman / camilan).
///
/// Dipakai oleh semua lapisan, tapi hanya Peran 1 yang mengubah isinya.
class MenuItem {
  /// `null` artinya item belum disimpan (id dibuat oleh database).
  final int? id;
  final String nama;
  final String kategori;
  final int harga;
  final bool tersedia;
  final String catatan;

  const MenuItem({
    this.id,
    required this.nama,
    required this.kategori,
    required this.harga,
    this.tersedia = true,
    this.catatan = '',
  });

  MenuItem copyWith({
    int? id,
    String? nama,
    String? kategori,
    int? harga,
    bool? tersedia,
    String? catatan,
  }) {
    return MenuItem(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      kategori: kategori ?? this.kategori,
      harga: harga ?? this.harga,
      tersedia: tersedia ?? this.tersedia,
      catatan: catatan ?? this.catatan,
    );
  }

  /// Dari baris database ke objek. SQLite tidak punya tipe bool,
  /// jadi `tersedia` disimpan sebagai 1 / 0.
  factory MenuItem.fromMap(Map<String, Object?> map) {
    return MenuItem(
      id: map['id'] as int?,
      nama: map['nama'] as String,
      kategori: map['kategori'] as String,
      harga: map['harga'] as int,
      tersedia: (map['tersedia'] as int) == 1,
      catatan: (map['catatan'] as String?) ?? '',
    );
  }

  /// Dari objek ke baris database. `id` tidak disertakan kalau masih null
  /// supaya SQLite membuat id otomatis (AUTOINCREMENT).
  Map<String, Object?> toMap() {
    return {
      if (id != null) 'id': id,
      'nama': nama,
      'kategori': kategori,
      'harga': harga,
      'tersedia': tersedia ? 1 : 0,
      'catatan': catatan,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MenuItem &&
          other.id == id &&
          other.nama == nama &&
          other.kategori == kategori &&
          other.harga == harga &&
          other.tersedia == tersedia &&
          other.catatan == catatan;

  @override
  int get hashCode => Object.hash(id, nama, kategori, harga, tersedia, catatan);

  @override
  String toString() =>
      'MenuItem(id: $id, nama: $nama, kategori: $kategori, harga: $harga, '
      'tersedia: $tersedia, catatan: $catatan)';
}
