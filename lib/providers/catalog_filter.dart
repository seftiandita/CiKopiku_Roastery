import 'package:flutter/foundation.dart';

import '../models/product.dart';

class CatalogFilter extends ChangeNotifier {
  String _query = '';
  String? _jenis;
  String? _daerah;
  String? _roasting;
  String? _bentuk;
  String _sort = 'unggulan';

  String get query => _query;
  String? get jenis => _jenis;
  String? get daerah => _daerah;
  String? get roasting => _roasting;
  String? get bentuk => _bentuk;
  String get sort => _sort;

  int get activeFilterCount =>
      (_jenis != null ? 1 : 0) +
      (_daerah != null ? 1 : 0) +
      (_roasting != null ? 1 : 0) +
      (_bentuk != null ? 1 : 0);

  bool get hasAnyFilter => activeFilterCount > 0 || _query.trim().isNotEmpty;

  void setQuery(String value) {
    if (_query == value) return;
    _query = value;
    notifyListeners();
  }

  void reset() {
    _query = '';
    _jenis = null;
    _daerah = null;
    _roasting = null;
    _bentuk = null;
    _sort = 'unggulan';
    notifyListeners();
  }

  void clearFilters() {
    _jenis = null;
    _daerah = null;
    _roasting = null;
    _bentuk = null;
    _sort = 'unggulan';
    notifyListeners();
  }

  void apply({
    String? query,
    String? jenis,
    String? daerah,
    String? roasting,
    String? bentuk,
    String? sort,
  }) {
    _query = query ?? _query;
    _jenis = jenis;
    _daerah = daerah;
    _roasting = roasting;
    _bentuk = bentuk;
    _sort = sort ?? _sort;
    notifyListeners();
  }

  void openJenis(String jenis) {
    _query = '';
    _jenis = jenis;
    _daerah = null;
    _roasting = null;
    _bentuk = null;
    _sort = 'unggulan';
    notifyListeners();
  }

  void openDaerah(String daerah) {
    _query = '';
    _jenis = null;
    _daerah = daerah;
    _roasting = null;
    _bentuk = null;
    _sort = 'unggulan';
    notifyListeners();
  }

  void openSearch() {
    _query = '';
    _jenis = null;
    _daerah = null;
    _roasting = null;
    _bentuk = null;
    _sort = 'unggulan';
    notifyListeners();
  }

  List<Product> applyTo(List<Product> all) {
    final String q = _query.trim().toLowerCase();
    final List<Product> list = all.where((p) {
      if (_jenis != null && p.jenis != _jenis) return false;
      if (_daerah != null && p.asal.daerah != _daerah) return false;
      if (_roasting != null && p.tingkatRoasting != _roasting) return false;
      if (_bentuk != null && !p.daftarBentuk.contains(_bentuk)) return false;
      if (q.isNotEmpty) {
        final String gabungan = [
          p.nama,
          p.jenis,
          p.asal.daerah,
          p.asal.kecamatan,
          p.asal.desa,
          p.asal.lereng,
          p.asal.petani,
          p.proses,
          p.tingkatRoasting,
          p.profilRasa.join(' '),
          p.deskripsi,
        ].join(' ').toLowerCase();
        if (!gabungan.contains(q)) return false;
      }
      return true;
    }).toList();

    switch (_sort) {
      case 'termurah':
        list.sort((a, b) => a.hargaTermurah.compareTo(b.hargaTermurah));
        break;
      case 'termahal':
        list.sort((a, b) => b.hargaTermurah.compareTo(a.hargaTermurah));
        break;
      case 'nama':
        list.sort((a, b) => a.nama.compareTo(b.nama));
        break;
      default:
        list.sort((a, b) {
          if (a.unggulan != b.unggulan) return a.unggulan ? -1 : 1;
          return a.nama.compareTo(b.nama);
        });
    }
    return list;
  }
}
