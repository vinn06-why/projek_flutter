class MenuItem {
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

  // membuat objek baru dari objek lama dgn bbrp prbubhn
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

  //Map menjadi objek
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

  // MenuItem menjadi Map
  Map<String, Object?> toMap() {
    return {
      if (id != null) 'id': id, // id hanya dimasukkan kalau tidak null
      'nama': nama,
      'kategori': kategori,
      'harga': harga,
      'tersedia': tersedia ? 1 : 0,
      'catatan': catatan,
    };
  }

  // untuk membandingkan dua menu, nilainya sama atau tiak
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MenuItem &&
          other.id == id &&
          other.nama == nama &&
          other.kategori == kategori &&
          other.harga == harga &&
          other.tersedia == tersedia && //membandingkan nilai
          other.catatan == catatan;

  // untuk membuat hash code dari menu item
  @override
  int get hashCode => Object.hash(id, nama, kategori, harga, tersedia, catatan);

  // untuk menampilkan menu item dalam bentuk string
  @override
  String toString() =>
      'MenuItem(id: $id, nama: $nama, kategori: $kategori, harga: $harga, '
      'tersedia: $tersedia, catatan: $catatan)';
}
