class Kue {
  final int? id;
  final String nama;
  final String jenis; // Kue Kering, Kue Basah, Kue Tradisional, Roti, Pastry
  final int harga;
  final int stok;
  final String deskripsi;
  final int jumlahPesan;

  static const List<String> daftarJenis = [
    'Kue Kering',
    'Kue Basah',
    'Kue Tradisional',
    'Roti',
    'Pastry',
  ];

  const Kue({
    this.id,
    required this.nama,
    required this.jenis,
    required this.harga,
    required this.stok,
    this.deskripsi = '',
    this.jumlahPesan = 0,
  });

  Kue copyWith({
    int? id,
    String? nama,
    String? jenis,
    int? harga,
    int? stok,
    String? deskripsi,
    int? jumlahPesan,
  }) {
    return Kue(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      jenis: jenis ?? this.jenis,
      harga: harga ?? this.harga,
      stok: stok ?? this.stok,
      deskripsi: deskripsi ?? this.deskripsi,
      jumlahPesan: jumlahPesan ?? this.jumlahPesan,
    );
  }

  factory Kue.fromMap(Map<String, dynamic> map) {
    return Kue(
      id: map['id'] as int?,
      nama: map['nama'] as String? ?? '',
      jenis: map['jenis'] as String? ?? 'Kue Kering',
      harga: (map['harga'] as num?)?.toInt() ?? 0,
      stok: (map['stok'] as num?)?.toInt() ?? 0,
      deskripsi: map['deskripsi'] as String? ?? '',
      jumlahPesan: (map['jumlah_pesan'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nama': nama,
      'jenis': jenis,
      'harga': harga,
      'stok': stok,
      'deskripsi': deskripsi,
      'jumlah_pesan': jumlahPesan,
    };
  }
}