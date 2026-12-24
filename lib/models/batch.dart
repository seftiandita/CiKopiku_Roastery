import 'package:cloud_firestore/cloud_firestore.dart';

/// Mengubah nilai tanggal dari Firestore (Timestamp / String / DateTime) menjadi DateTime.
DateTime parseTanggal(dynamic value, {DateTime? fallback}) {
  if (value is Timestamp) return value.toDate();
  if (value is DateTime) return value;
  if (value is String) return DateTime.tryParse(value) ?? fallback ?? DateTime.now();
  return fallback ?? DateTime.now();
}

class TraceStep {
  final int urutan;
  final String nama;
  final DateTime tanggal;
  final String catatan;

  const TraceStep({
    required this.urutan,
    required this.nama,
    required this.tanggal,
    required this.catatan,
  });

  factory TraceStep.fromMap(Map<String, dynamic> map) {
    return TraceStep(
      urutan: (map['urutan'] as num?)?.toInt() ?? 0,
      nama: (map['nama'] ?? '').toString(),
      tanggal: parseTanggal(map['tanggal']),
      catatan: (map['catatan'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toMap() => {
        'urutan': urutan,
        'nama': nama,
        'tanggal': Timestamp.fromDate(tanggal),
        'catatan': catatan,
      };
}

class Batch {
  final String id;
  final String kodeBatch;
  final String productId;
  final List<TraceStep> tahapan;
  final DateTime createdAt;

  const Batch({
    required this.id,
    required this.kodeBatch,
    required this.productId,
    required this.tahapan,
    required this.createdAt,
  });

  factory Batch.fromMap(String id, Map<String, dynamic> map) {
    final steps = (map['tahapan'] as List? ?? const [])
        .map((e) => TraceStep.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList()
      ..sort((a, b) => a.urutan.compareTo(b.urutan));
    return Batch(
      id: id,
      kodeBatch: (map['kodeBatch'] ?? '').toString(),
      productId: (map['productId'] ?? '').toString(),
      tahapan: steps,
      createdAt: parseTanggal(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() => {
        'kodeBatch': kodeBatch,
        'productId': productId,
        'tahapan': tahapan.map((e) => e.toMap()).toList(),
        'createdAt': Timestamp.fromDate(createdAt),
      };
}
