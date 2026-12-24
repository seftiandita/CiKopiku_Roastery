import 'dart:math' as math;

class Origin {
  final String daerah;
  final String kecamatan;
  final String desa;
  final String kabupaten;
  final String lereng;
  final int ketinggianMdpl;
  final String petani;

  const Origin({
    required this.daerah,
    required this.kecamatan,
    required this.desa,
    required this.kabupaten,
    required this.lereng,
    required this.ketinggianMdpl,
    required this.petani,
  });

  factory Origin.fromMap(Map<String, dynamic> map) {
    return Origin(
      daerah: (map['daerah'] ?? '').toString(),
      kecamatan: (map['kecamatan'] ?? '').toString(),
      desa: (map['desa'] ?? '').toString(),
      kabupaten: (map['kabupaten'] ?? 'Magelang').toString(),
      lereng: (map['lereng'] ?? '').toString(),
      ketinggianMdpl: (map['ketinggianMdpl'] as num?)?.toInt() ?? 0,
      petani: (map['petani'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toMap() => {
        'daerah': daerah,
        'kecamatan': kecamatan,
        'desa': desa,
        'kabupaten': kabupaten,
        'lereng': lereng,
        'ketinggianMdpl': ketinggianMdpl,
        'petani': petani,
      };

  String get lokasiSingkat => '$daerah, $kabupaten';
}

class ProductVariant {
  final String bentuk; // 'Biji' atau 'Bubuk'
  final int beratGram;
  final int harga;
  final int stok;

  const ProductVariant({
    required this.bentuk,
    required this.beratGram,
    required this.harga,
    required this.stok,
  });

  factory ProductVariant.fromMap(Map<String, dynamic> map) {
    return ProductVariant(
      bentuk: (map['bentuk'] ?? 'Biji').toString(),
      beratGram: (map['beratGram'] as num?)?.toInt() ?? 0,
      harga: (map['harga'] as num?)?.toInt() ?? 0,
      stok: (map['stok'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() => {
        'bentuk': bentuk,
        'beratGram': beratGram,
        'harga': harga,
        'stok': stok,
      };

  String get labelBerat => beratGram >= 1000 ? '${beratGram ~/ 1000} kg' : '$beratGram g';
}

class Product {
  final String id;
  final String nama;
  final String jenis;
  final Origin asal;
  final String proses;
  final String tingkatRoasting;
  final List<String> profilRasa;
  final String deskripsi;
  final String gambar;
  final List<ProductVariant> varian;
  final bool unggulan;

  const Product({
    required this.id,
    required this.nama,
    required this.jenis,
    required this.asal,
    required this.proses,
    required this.tingkatRoasting,
    required this.profilRasa,
    required this.deskripsi,
    required this.gambar,
    required this.varian,
    required this.unggulan,
  });

  factory Product.fromMap(String id, Map<String, dynamic> map) {
    return Product(
      id: id,
      nama: (map['nama'] ?? '').toString(),
      jenis: (map['jenis'] ?? '').toString(),
      asal: Origin.fromMap(Map<String, dynamic>.from(map['asal'] as Map? ?? const {})),
      proses: (map['proses'] ?? '').toString(),
      tingkatRoasting: (map['tingkatRoasting'] ?? '').toString(),
      profilRasa: (map['profilRasa'] as List? ?? const [])
          .map((e) => e.toString())
          .toList(),
      deskripsi: (map['deskripsi'] ?? '').toString(),
      gambar: (map['gambar'] ?? 'assets/images/kopi_biji.jpg').toString(),
      varian: (map['varian'] as List? ?? const [])
          .map((e) => ProductVariant.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList(),
      unggulan: map['unggulan'] == true,
    );
  }

  int get hargaTermurah =>
      varian.isEmpty ? 0 : varian.map((v) => v.harga).reduce(math.min);

  int get hargaTermahal =>
      varian.isEmpty ? 0 : varian.map((v) => v.harga).reduce(math.max);

  List<String> get daftarBentuk {
    final List<String> hasil = [];
    for (final v in varian) {
      if (!hasil.contains(v.bentuk)) hasil.add(v.bentuk);
    }
    return hasil;
  }

  List<ProductVariant> varianUntuk(String bentuk) {
    final list = varian.where((v) => v.bentuk == bentuk).toList()
      ..sort((a, b) => a.beratGram.compareTo(b.beratGram));
    return list;
  }

  int totalStok() => varian.fold(0, (sum, v) => sum + v.stok);
}
