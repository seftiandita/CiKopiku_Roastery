import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../data/seed_data.dart';
import '../models/batch.dart';
import '../models/product.dart';

class ProductProvider extends ChangeNotifier {
  final FirebaseFirestore _db;

  List<Product> _products = [];
  List<Batch> _batches = [];
  Map<String, Batch> _batchByProduct = {};
  bool _loading = false;
  bool _loadedOnce = false;
  String? _error;

  ProductProvider(this._db);

  List<Product> get products => List.unmodifiable(_products);
  List<Batch> get batches => List.unmodifiable(_batches);
  bool get loading => _loading;
  bool get loadedOnce => _loadedOnce;
  String? get error => _error;

  static const List<String> jenisKopi = [
    'Robusta',
    'Arabika',
    'Luwak',
    'Wine',
    'Fermentasi',
  ];

  static const List<String> tingkatRoasting = [
    'Light',
    'Medium',
    'Medium-Dark',
    'Dark',
  ];

  static const List<String> urutanDaerah = [
    'Ngablak',
    'Kaliangkrik',
    'Sawangan',
    'Windusari',
    'Tempuran',
    'Borobudur',
    'Srumbung',
    'Kledung',
    'Kandangan',
    'Ngadirejo',
  ];

  List<String> get daftarDaerah {
    final Set<String> ada = _products.map((p) => p.asal.daerah).toSet();
    final List<String> hasil = urutanDaerah.where(ada.contains).toList();
    for (final d in ada) {
      if (!hasil.contains(d)) hasil.add(d);
    }
    return hasil;
  }

  List<Product> get produkUnggulan =>
      _products.where((p) => p.unggulan).toList();

  Future<void> load({bool force = false}) async {
    if (_loading) return;
    if (_loadedOnce && !force && _error == null) return;
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      await _ensureSeeded();
      final results = await Future.wait([
        _db.collection('products').get(),
        _db.collection('batches').get(),
      ]);

      final List<Product> products = results[0].docs
          .map((d) => Product.fromMap(d.id, d.data()))
          .toList();
      products.sort((a, b) {
        if (a.unggulan != b.unggulan) return a.unggulan ? -1 : 1;
        return a.nama.compareTo(b.nama);
      });

      final List<Batch> batches = results[1].docs
          .map((d) => Batch.fromMap(d.id, d.data()))
          .toList();

      final Map<String, Batch> map = {};
      for (final b in batches) {
        map.putIfAbsent(b.productId, () => b);
      }

      _products = products;
      _batches = batches;
      _batchByProduct = map;
      _loadedOnce = true;
    } on FirebaseException catch (e) {
      _error = _pesanFirebase(e);
    } catch (_) {
      _error =
          'Tidak dapat memuat data kopi. Periksa koneksi internet Anda, lalu coba lagi.';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> _ensureSeeded() async {
    final snap = await _db.collection('products').limit(1).get();
    if (snap.docs.isNotEmpty) return;

    final WriteBatch batch = _db.batch();
    final products = seedProducts();
    for (final p in products) {
      final data = Map<String, dynamic>.from(p)..remove('id');
      batch.set(_db.collection('products').doc(p['id'] as String), data);
    }
    final batches = seedBatches();
    for (final b in batches) {
      final data = Map<String, dynamic>.from(b)..remove('id');
      batch.set(_db.collection('batches').doc(b['id'] as String), data);
    }
    await batch.commit();
  }

  Batch? batchForProduct(String productId) => _batchByProduct[productId];

  Product? productById(String id) {
    for (final p in _products) {
      if (p.id == id) return p;
    }
    return null;
  }

  Future<Batch?> findBatchByKode(String kode) async {
    final String code = kode.trim().toUpperCase();
    if (code.isEmpty) return null;
    for (final b in _batches) {
      if (b.kodeBatch.toUpperCase() == code) return b;
    }
    try {
      final q = await _db
          .collection('batches')
          .where('kodeBatch', isEqualTo: code)
          .limit(1)
          .get();
      if (q.docs.isNotEmpty) {
        final b = Batch.fromMap(q.docs.first.id, q.docs.first.data());
        return b;
      }
    } catch (_) {
      // Abaikan; kembalikan null bila tidak ditemukan.
    }
    return null;
  }

  String _pesanFirebase(FirebaseException e) {
    switch (e.code) {
      case 'permission-denied':
        return 'Akses ke database ditolak. Periksa aturan keamanan Firestore.';
      case 'unavailable':
      case 'network-request-failed':
        return 'Tidak dapat terhubung ke server. Periksa koneksi internet lalu coba lagi.';
      case 'not-found':
        return 'Database Firestore belum dibuat untuk proyek ini.';
      default:
        return 'Gagal memuat data (${e.code}). Silakan coba lagi.';
    }
  }
}
