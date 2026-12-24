import 'package:cloud_firestore/cloud_firestore.dart';

import '../utils/formatters.dart';
import 'batch.dart' show parseTanggal;

class OrderStatus {
  static const String menungguPembayaran = 'Menunggu Pembayaran';
  static const String diproses = 'Diproses';
  static const String dikemas = 'Dikemas';
  static const String dikirim = 'Dikirim';
  static const String selesai = 'Selesai';
  static const String dibatalkan = 'Dibatalkan';

  static const List<String> alur = [
    menungguPembayaran,
    diproses,
    dikemas,
    dikirim,
    selesai,
  ];
}

class OrderItem {
  final String productId;
  final String batchId;
  final String nama;
  final String jenis;
  final String gambar;
  final String bentuk;
  final String? giling;
  final int beratGram;
  final int harga;
  final int qty;

  const OrderItem({
    required this.productId,
    required this.batchId,
    required this.nama,
    required this.jenis,
    required this.gambar,
    required this.bentuk,
    required this.giling,
    required this.beratGram,
    required this.harga,
    required this.qty,
  });

  factory OrderItem.fromMap(Map<String, dynamic> map) {
    return OrderItem(
      productId: (map['productId'] ?? '').toString(),
      batchId: (map['batchId'] ?? '').toString(),
      nama: (map['nama'] ?? '').toString(),
      jenis: (map['jenis'] ?? '').toString(),
      gambar: (map['gambar'] ?? '').toString(),
      bentuk: (map['bentuk'] ?? '').toString(),
      giling: map['giling']?.toString(),
      beratGram: (map['beratGram'] as num?)?.toInt() ?? 0,
      harga: (map['harga'] as num?)?.toInt() ?? 0,
      qty: (map['qty'] as num?)?.toInt() ?? 1,
    );
  }

  Map<String, dynamic> toMap() => {
        'productId': productId,
        'batchId': batchId,
        'nama': nama,
        'jenis': jenis,
        'gambar': gambar,
        'bentuk': bentuk,
        'giling': giling,
        'beratGram': beratGram,
        'harga': harga,
        'qty': qty,
      };

  int get subtotal => harga * qty;

  String get ringkasan =>
      '$bentuk${giling != null ? ' · $giling' : ''} · ${labelBerat(beratGram)}';
}

class StatusLog {
  final String status;
  final DateTime waktu;

  const StatusLog({required this.status, required this.waktu});

  factory StatusLog.fromMap(Map<String, dynamic> map) {
    return StatusLog(
      status: (map['status'] ?? '').toString(),
      waktu: parseTanggal(map['waktu']),
    );
  }

  Map<String, dynamic> toMap() => {
        'status': status,
        'waktu': Timestamp.fromDate(waktu),
      };
}

class Order {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final int subtotal;
  final int ongkir;
  final int total;
  final String namaPenerima;
  final String telepon;
  final String alamat;
  final String catatanAlamat;
  final String pengiriman;
  final String pembayaran;
  final String status;
  final List<StatusLog> riwayatStatus;
  final DateTime createdAt;

  const Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.ongkir,
    required this.total,
    required this.namaPenerima,
    required this.telepon,
    required this.alamat,
    required this.catatanAlamat,
    required this.pengiriman,
    required this.pembayaran,
    required this.status,
    required this.riwayatStatus,
    required this.createdAt,
  });

  factory Order.fromMap(String id, Map<String, dynamic> map) {
    return Order(
      id: id,
      userId: (map['userId'] ?? '').toString(),
      items: (map['items'] as List? ?? const [])
          .map((e) => OrderItem.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList(),
      subtotal: (map['subtotal'] as num?)?.toInt() ?? 0,
      ongkir: (map['ongkir'] as num?)?.toInt() ?? 0,
      total: (map['total'] as num?)?.toInt() ?? 0,
      namaPenerima: (map['namaPenerima'] ?? '').toString(),
      telepon: (map['telepon'] ?? '').toString(),
      alamat: (map['alamat'] ?? '').toString(),
      catatanAlamat: (map['catatanAlamat'] ?? '').toString(),
      pengiriman: (map['pengiriman'] ?? '').toString(),
      pembayaran: (map['pembayaran'] ?? '').toString(),
      status: (map['status'] ?? OrderStatus.menungguPembayaran).toString(),
      riwayatStatus: (map['riwayatStatus'] as List? ?? const [])
          .map((e) => StatusLog.fromMap(Map<String, dynamic>.from(e as Map)))
          .toList(),
      createdAt: parseTanggal(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'items': items.map((e) => e.toMap()).toList(),
        'subtotal': subtotal,
        'ongkir': ongkir,
        'total': total,
        'namaPenerima': namaPenerima,
        'telepon': telepon,
        'alamat': alamat,
        'catatanAlamat': catatanAlamat,
        'pengiriman': pengiriman,
        'pembayaran': pembayaran,
        'status': status,
        'riwayatStatus': riwayatStatus.map((e) => e.toMap()).toList(),
        'createdAt': Timestamp.fromDate(createdAt),
      };

  Order copyWith({String? status, List<StatusLog>? riwayatStatus}) {
    return Order(
      id: id,
      userId: userId,
      items: items,
      subtotal: subtotal,
      ongkir: ongkir,
      total: total,
      namaPenerima: namaPenerima,
      telepon: telepon,
      alamat: alamat,
      catatanAlamat: catatanAlamat,
      pengiriman: pengiriman,
      pembayaran: pembayaran,
      status: status ?? this.status,
      riwayatStatus: riwayatStatus ?? this.riwayatStatus,
      createdAt: createdAt,
    );
  }

  String get nomorPendek {
    final bersih = id.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '').toUpperCase();
    return '#${bersih.length >= 6 ? bersih.substring(bersih.length - 6) : bersih}';
  }
}

class ShippingOption {
  final String nama;
  final int ongkir;
  final String estimasi;
  final String keterangan;

  const ShippingOption({
    required this.nama,
    required this.ongkir,
    required this.estimasi,
    required this.keterangan,
  });
}

const List<ShippingOption> daftarPengiriman = [
  ShippingOption(
    nama: 'Ambil di Tempat',
    ongkir: 0,
    estimasi: 'Siap diambil di roastery',
    keterangan: 'Ambil langsung di Cikopiku Roastery, Magelang',
  ),
  ShippingOption(
    nama: 'Kurir Dalam Kota Magelang',
    ongkir: 10000,
    estimasi: 'Estimasi 1 hari kerja',
    keterangan: 'Dikirim ke alamat di area Magelang',
  ),
  ShippingOption(
    nama: 'Kurir Luar Kota',
    ongkir: 20000,
    estimasi: 'Estimasi 2–4 hari kerja',
    keterangan: 'Dikirim ke luar area Magelang',
  ),
];

const List<String> daftarPembayaran = [
  'Transfer Bank',
  'QRIS',
  'COD (Bayar di Tempat)',
];
