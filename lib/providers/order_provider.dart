import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import 'package:flutter/foundation.dart';

import '../models/order.dart';
import 'cart_provider.dart';

class OrderProvider extends ChangeNotifier {
  final FirebaseFirestore _db;

  List<Order> _orders = [];
  bool _loading = false;
  String? _error;
  String? _uid;

  OrderProvider(this._db);

  List<Order> get orders => List.unmodifiable(_orders);
  bool get loading => _loading;
  String? get error => _error;

  Future<void> loadOrders(String uid) async {
    _uid = uid;
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      final q = await _db
          .collection('orders')
          .where('userId', isEqualTo: uid)
          .get();
      _orders = q.docs.map((d) => Order.fromMap(d.id, d.data())).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        _error = 'Akses pesanan ditolak. Periksa aturan keamanan Firestore.';
      } else if (e.code == 'unavailable' || e.code == 'network-request-failed') {
        _error = 'Tidak dapat memuat pesanan. Periksa koneksi internet Anda.';
      } else {
        _error = 'Gagal memuat pesanan (${e.code}).';
      }
    } catch (_) {
      _error = 'Gagal memuat pesanan. Silakan coba lagi.';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void refresh() {
    if (_uid != null) loadOrders(_uid!);
  }

  void clear() {
    _uid = null;
    _orders = [];
    _error = null;
    _loading = false;
    notifyListeners();
  }

  Future<Order> createOrder({
    required String userId,
    required List<CartItem> items,
    required String namaPenerima,
    required String telepon,
    required String alamat,
    required String catatanAlamat,
    required String pengiriman,
    required int ongkir,
    required String pembayaran,
  }) async {
    final DateTime now = DateTime.now();
    final DocumentReference<Map<String, dynamic>> ref =
        _db.collection('orders').doc();
    final int subtotal = items.fold(0, (int total, i) => total + i.subtotal);
    final String statusAwal = pembayaran.startsWith('COD')
        ? OrderStatus.diproses
        : OrderStatus.menungguPembayaran;

    final Order order = Order(
      id: ref.id,
      userId: userId,
      items: items
          .map(
            (c) => OrderItem(
              productId: c.productId,
              batchId: c.batchId,
              nama: c.nama,
              jenis: c.jenis,
              gambar: c.gambar,
              bentuk: c.bentuk,
              giling: c.giling,
              beratGram: c.beratGram,
              harga: c.harga,
              qty: c.qty,
            ),
          )
          .toList(),
      subtotal: subtotal,
      ongkir: ongkir,
      total: subtotal + ongkir,
      namaPenerima: namaPenerima,
      telepon: telepon,
      alamat: alamat,
      catatanAlamat: catatanAlamat,
      pengiriman: pengiriman,
      pembayaran: pembayaran,
      status: statusAwal,
      riwayatStatus: [StatusLog(status: statusAwal, waktu: now)],
      createdAt: now,
    );

    await ref.set(order.toMap());
    _uid = userId;
    _orders = [order, ..._orders];
    notifyListeners();
    return order;
  }

  Future<void> markAsPaid(Order order) async {
    if (order.status != OrderStatus.menungguPembayaran) return;
    final DateTime now = DateTime.now();
    final List<StatusLog> riwayatBaru = [
      ...order.riwayatStatus,
      StatusLog(status: OrderStatus.diproses, waktu: now),
    ];
    final Order updated = order.copyWith(
      status: OrderStatus.diproses,
      riwayatStatus: riwayatBaru,
    );
    await _db.collection('orders').doc(order.id).update({
      'status': updated.status,
      'riwayatStatus': riwayatBaru.map((e) => e.toMap()).toList(),
    });
    _orders = _orders.map((o) => o.id == order.id ? updated : o).toList();
    notifyListeners();
  }
}
