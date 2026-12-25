import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../utils/formatters.dart';

class CartItem {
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
  final int stok;

  const CartItem({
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
    required this.stok,
  });

  String get kunci => '$productId|$bentuk|${giling ?? '-'}|$beratGram';

  int get subtotal => harga * qty;

  String get ringkasan =>
      '$bentuk${giling != null ? ' · $giling' : ''} · ${labelBerat(beratGram)}';

  CartItem copyWith({int? qty}) {
    return CartItem(
      productId: productId,
      batchId: batchId,
      nama: nama,
      jenis: jenis,
      gambar: gambar,
      bentuk: bentuk,
      giling: giling,
      beratGram: beratGram,
      harga: harga,
      qty: qty ?? this.qty,
      stok: stok,
    );
  }
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get totalItem => _items.fold(0, (sum, i) => sum + i.qty);

  int get subtotal => _items.fold(0, (sum, i) => sum + i.subtotal);

  bool get isEmpty => _items.isEmpty;

  void addItem(CartItem item) {
    final int idx = _items.indexWhere((e) => e.kunci == item.kunci);
    if (idx >= 0) {
      final int qtyBaru =
          math.min(_items[idx].qty + item.qty, math.max(item.stok, _items[idx].qty));
      _items[idx] = _items[idx].copyWith(qty: qtyBaru);
    } else {
      _items.add(item);
    }
    notifyListeners();
  }

  void updateQty(String kunci, int qty) {
    final int idx = _items.indexWhere((e) => e.kunci == kunci);
    if (idx < 0) return;
    if (qty <= 0) {
      _items.removeAt(idx);
    } else {
      final int maxQty = _items[idx].stok > 0 ? _items[idx].stok : qty;
      _items[idx] = _items[idx].copyWith(qty: math.min(qty, maxQty));
    }
    notifyListeners();
  }

  void remove(String kunci) {
    _items.removeWhere((e) => e.kunci == kunci);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
