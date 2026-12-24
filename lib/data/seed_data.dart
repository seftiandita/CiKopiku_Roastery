import 'package:cloud_firestore/cloud_firestore.dart';

/// Data contoh Cikopiku Roastery.
/// Dipakai untuk mengisi koleksi `products` dan `batches` di Firestore saat pertama kali.
class _Seed {
  final String id;
  final String nama;
  final String jenis;
  final String daerah;
  final String kecamatan;
  final String desa;
  final String kabupaten;
  final String lereng;
  final String petani;
  final int mdpl;
  final String proses;
  final String roasting;
  final List<String> profilRasa;
  final String deskripsi;
  final String gambar;
  final List<Map<String, dynamic>> varian;
  final bool unggulan;
  final String kodeBatch;
  final Map<String, String> tanggal;
  final String? catatanFermentasi;
  final bool fermentasiSebelumPemisahan;

  const _Seed({
    required this.id,
    required this.nama,
    required this.jenis,
    required this.daerah,
    required this.kecamatan,
    required this.desa,
    this.kabupaten = 'Magelang',
    required this.lereng,
    required this.petani,
    required this.mdpl,
    required this.proses,
    required this.roasting,
    required this.profilRasa,
    required this.deskripsi,
    required this.gambar,
    required this.varian,
    this.unggulan = false,
    required this.kodeBatch,
    required this.tanggal,
    this.catatanFermentasi,
    this.fermentasiSebelumPemisahan = false,
  });
}

Map<String, dynamic> _v(String bentuk, int berat, int harga, int stok) => {
      'bentuk': bentuk,
      'beratGram': berat,
      'harga': harga,
      'stok': stok,
    };

List<Map<String, dynamic>> _varianStandar(
  int h200,
  int h500, {
  int s200 = 16,
  int s500 = 9,
  int sb200 = 12,
  int sb500 = 7,
}) =>
    [
      _v('Biji', 200, h200, s200),
      _v('Biji', 500, h500, s500),
      _v('Bubuk', 200, h200, sb200),
      _v('Bubuk', 500, h500, sb500),
    ];

final List<_Seed> _seeds = [
  _Seed(
    id: 'arabika-ngablak',
    nama: 'Arabika Ngablak',
    jenis: 'Arabika',
    daerah: 'Ngablak',
    kecamatan: 'Kec. Ngablak',
    desa: 'Desa Ngablak',
    lereng: 'Gunung Andong',
    petani: 'Kelompok Tani Sumber Makmur',
    mdpl: 1200,
    proses: 'Full Washed',
    roasting: 'Medium',
    profilRasa: ['Jeruk', 'Karamel', 'Cokelat Susu'],
    deskripsi:
        'Arabika dari ketinggian 1.200 mdpl di kaki Gunung Andong. Body sedang dengan keasaman segar dan manis karamel yang seimbang — cocok untuk seduh manual maupun espresso.',
    gambar: 'assets/images/kopi_kemasan.jpg',
    varian: _varianStandar(68000, 155000, s200: 18, s500: 10),
    unggulan: true,
    kodeBatch: 'CIKO-ARB-NGB-2611',
    tanggal: {
      'panen': '2026-07-18',
      'pemisahan': '2026-07-18',
      'fermentasi': '2026-07-19',
      'keringMulai': '2026-07-21',
      'keringSelesai': '2026-08-06',
      'sortasi': '2026-08-10',
      'roasting': '2026-11-14',
      'penggilingan': '2026-11-26',
      'kemasan': '2026-11-27',
    },
    catatanFermentasi:
        'Fermentasi basah dalam bak air selama 36 jam, lalu biji dicuci bersih hingga lendir hilang.',
  ),
  _Seed(
    id: 'robusta-windusari',
    nama: 'Robusta Windusari',
    jenis: 'Robusta',
    daerah: 'Windusari',
    kecamatan: 'Kec. Windusari',
    desa: 'Desa Windusari',
    lereng: 'Gunung Sumbing',
    petani: 'Bapak Slamet Riyadi',
    mdpl: 800,
    proses: 'Natural',
    roasting: 'Dark',
    profilRasa: ['Cokelat Hitam', 'Rempah', 'Tembakau'],
    deskripsi:
        'Robusta dengan body tebal dan karakter kuat dari lereng Gunung Sumbing. Disangrai dark untuk menghasilkan cita rasa cokelat hitam yang pekat dan crema tebal.',
    gambar: 'assets/images/kopi_biji.jpg',
    varian: _varianStandar(45000, 100000, s200: 24, s500: 14),
    unggulan: true,
    kodeBatch: 'CIKO-ROB-WDS-2611',
    tanggal: {
      'panen': '2026-06-25',
      'keringMulai': '2026-06-25',
      'keringSelesai': '2026-07-22',
      'sortasi': '2026-07-25',
      'roasting': '2026-11-18',
      'penggilingan': '2026-11-28',
      'kemasan': '2026-11-29',
    },
  ),
  _Seed(
    id: 'arabika-sawangan',
    nama: 'Arabika Sawangan',
    jenis: 'Arabika',
    daerah: 'Sawangan',
    kecamatan: 'Kec. Sawangan',
    desa: 'Desa Sawangan',
    lereng: 'Perbukitan Menoreh',
    petani: 'Bapak Sugeng Priyanto',
    mdpl: 900,
    proses: 'Honey',
    roasting: 'Medium',
    profilRasa: ['Madu', 'Apel', 'Karamel'],
    deskripsi:
        'Arabika proses honey dari Perbukitan Menoreh. Manis alami seperti madu dengan sentuhan buah apel yang lembut dan aftertaste bersih.',
    gambar: 'assets/images/kopi_seduh.jpg',
    varian: _varianStandar(65000, 148000, s200: 15, s500: 8),
    kodeBatch: 'CIKO-ARB-SWG-2612',
    tanggal: {
      'panen': '2026-07-02',
      'pemisahan': '2026-07-03',
      'keringMulai': '2026-07-04',
      'keringSelesai': '2026-07-24',
      'sortasi': '2026-07-27',
      'roasting': '2026-11-20',
      'penggilingan': '2026-11-30',
      'kemasan': '2026-12-01',
    },
  ),
  _Seed(
    id: 'arabika-kaliangkrik',
    nama: 'Arabika Kaliangkrik',
    jenis: 'Arabika',
    daerah: 'Kaliangkrik',
    kecamatan: 'Kec. Kaliangkrik',
    desa: 'Desa Kaliangkrik',
    lereng: 'Gunung Sumbing',
    petani: 'Kelompok Tani Argo Mulyo',
    mdpl: 1400,
    proses: 'Full Washed',
    roasting: 'Light',
    profilRasa: ['Bunga', 'Teh Hijau', 'Lemon'],
    deskripsi:
        'Single origin ketinggian 1.400 mdpl dari lereng Gunung Sumbing. Disangrai light untuk mempertahankan aroma bunga, keasaman lemon yang cerah, dan body ringan seperti teh hijau.',
    gambar: 'assets/images/kopi_kemasan.jpg',
    varian: _varianStandar(75000, 172000, s200: 12, s500: 7),
    unggulan: true,
    kodeBatch: 'CIKO-ARB-KLK-2611',
    tanggal: {
      'panen': '2026-08-05',
      'pemisahan': '2026-08-05',
      'fermentasi': '2026-08-06',
      'keringMulai': '2026-08-08',
      'keringSelesai': '2026-08-24',
      'sortasi': '2026-08-27',
      'roasting': '2026-11-12',
      'penggilingan': '2026-11-24',
      'kemasan': '2026-11-25',
    },
    catatanFermentasi:
        'Fermentasi basah 36 jam di bak air, dilanjutkan pencucian hingga lendir terangkat sempurna.',
  ),
  _Seed(
    id: 'arabika-kledung',
    nama: 'Arabika Kledung',
    jenis: 'Arabika',
    daerah: 'Kledung',
    kecamatan: 'Kec. Kledung',
    desa: 'Desa Jambu',
    kabupaten: 'Temanggung',
    lereng: 'Gunung Sindoro',
    petani: 'Bapak Wahyudi',
    mdpl: 1350,
    proses: 'Semi Washed',
    roasting: 'Medium',
    profilRasa: ['Cokelat', 'Jeruk', 'Kayu Manis'],
    deskripsi:
        'Arabika dari Desa Jambu, Kecamatan Kledung, di lereng Gunung Sindoro. Semi washed dengan body lembut, aroma kayu manis, dan keasaman jeruk yang bersih.',
    gambar: 'assets/images/kopi_dalam_cangkir.jpg',
    varian: _varianStandar(70000, 162000, s200: 14, s500: 8),
    kodeBatch: 'CIKO-ARB-KLD-2612',
    tanggal: {
      'panen': '2026-07-10',
      'pemisahan': '2026-07-11',
      'keringMulai': '2026-07-12',
      'keringSelesai': '2026-07-30',
      'sortasi': '2026-08-02',
      'roasting': '2026-12-02',
      'penggilingan': '2026-12-10',
      'kemasan': '2026-12-11',
    },
  ),
  _Seed(
    id: 'arabika-kandangan',
    nama: 'Arabika Kandangan',
    jenis: 'Arabika',
    daerah: 'Kandangan',
    kecamatan: 'Kec. Kandangan',
    desa: 'Desa Ngemplak',
    kabupaten: 'Temanggung',
    lereng: 'Gunung Sumbing',
    petani: 'Ibu Siti Aminah',
    mdpl: 1300,
    proses: 'Natural',
    roasting: 'Medium-Dark',
    profilRasa: ['Kismis', 'Cokelat', 'Rempah'],
    deskripsi:
        'Arabika natural dari Desa Ngemplak, Kecamatan Kandangan. Manis buah kering seperti kismis berpadu cokelat dan rempah hangat dengan body penuh.',
    gambar: 'assets/images/kopi_biji.jpg',
    varian: _varianStandar(66000, 150000, s200: 16, s500: 9),
    kodeBatch: 'CIKO-ARB-KND-2611',
    tanggal: {
      'panen': '2026-07-22',
      'keringMulai': '2026-07-22',
      'keringSelesai': '2026-08-18',
      'sortasi': '2026-08-21',
      'roasting': '2026-11-16',
      'penggilingan': '2026-11-27',
      'kemasan': '2026-11-28',
    },
  ),
  _Seed(
    id: 'arabika-ngadirejo',
    nama: 'Arabika Ngadirejo Gemawang',
    jenis: 'Arabika',
    daerah: 'Ngadirejo',
    kecamatan: 'Kec. Ngadirejo',
    desa: 'Desa Mangunsari',
    kabupaten: 'Temanggung',
    lereng: 'Gunung Sindoro (Kawasan Gemawang)',
    petani: 'Kelompok Tani Tani Makmur',
    mdpl: 1450,
    proses: 'Honey',
    roasting: 'Light',
    profilRasa: ['Melon', 'Madu', 'Vanila'],
    deskripsi:
        'Arabika honey dari kawasan Gemawang, Desa Mangunsari, Kecamatan Ngadirejo. Manis melon dan madu dengan aroma vanila yang lembut, disangrai light.',
    gambar: 'assets/images/kopi_seduh.jpg',
    varian: _varianStandar(78000, 180000, s200: 10, s500: 6),
    unggulan: true,
    kodeBatch: 'CIKO-ARB-NGD-2612',
    tanggal: {
      'panen': '2026-08-12',
      'pemisahan': '2026-08-13',
      'keringMulai': '2026-08-14',
      'keringSelesai': '2026-09-01',
      'sortasi': '2026-09-04',
      'roasting': '2026-12-04',
      'penggilingan': '2026-12-12',
      'kemasan': '2026-12-13',
    },
  ),
  _Seed(
    id: 'luwak-borobudur',
    nama: 'Kopi Luwak Borobudur',
    jenis: 'Luwak',
    daerah: 'Borobudur',
    kecamatan: 'Kec. Borobudur',
    desa: 'Desa Wanurejo',
    lereng: 'Perbukitan Menoreh',
    petani: 'Bapak Hartono',
    mdpl: 350,
    proses: 'Luwak (Fermentasi Alami)',
    roasting: 'Medium',
    profilRasa: ['Cokelat', 'Karamel', 'Rempah'],
    deskripsi:
        'Kopi luwak arabika dari Desa Wanurejo, Kecamatan Borobudur. Fermentasi alami di dalam luwak menghasilkan body tebal, keasaman rendah, dan aroma cokelat karamel yang khas.',
    gambar: 'assets/images/kopi_kemasan_grinder.jpg',
    varian: [
      _v('Biji', 100, 150000, 8),
      _v('Biji', 200, 285000, 5),
      _v('Bubuk', 100, 150000, 7),
      _v('Bubuk', 200, 285000, 4),
    ],
    unggulan: true,
    kodeBatch: 'CIKO-LWK-MGL-2611',
    tanggal: {
      'panen': '2026-06-15',
      'fermentasi': '2026-06-16',
      'pemisahan': '2026-06-18',
      'keringMulai': '2026-06-18',
      'keringSelesai': '2026-07-02',
      'sortasi': '2026-07-04',
      'roasting': '2026-11-22',
      'penggilingan': '2026-12-05',
      'kemasan': '2026-12-06',
    },
    fermentasiSebelumPemisahan: true,
    catatanFermentasi:
        'Ceri kopi pilihan dikonsumsi luwak liar terawat, lalu biji kopi dikumpulkan dan dicuci bersih di peternakan mitra.',
  ),
  _Seed(
    id: 'wine-temanggung',
    nama: 'Wine Robusta Temanggung',
    jenis: 'Wine',
    daerah: 'Kledung',
    kecamatan: 'Kec. Kledung',
    desa: 'Desa Jambu',
    kabupaten: 'Temanggung',
    lereng: 'Gunung Prau',
    petani: 'Bapak Joko Susilo',
    mdpl: 1100,
    proses: 'Fermentasi Wine',
    roasting: 'Medium-Dark',
    profilRasa: ['Wine', 'Anggur Merah', 'Cokelat'],
    deskripsi:
        'Robusta dengan proses fermentasi wine panjang di kaki Gunung Prau. Aroma anggur merah dan wine yang kuat berpadu cokelat gelap dengan body tebal.',
    gambar: 'assets/images/kopi_cangkir.jpg',
    varian: _varianStandar(58000, 130000, s200: 14, s500: 8),
    kodeBatch: 'CIKO-WNE-TMG-2611',
    tanggal: {
      'panen': '2026-06-28',
      'pemisahan': '2026-06-29',
      'fermentasi': '2026-07-01',
      'keringMulai': '2026-07-15',
      'keringSelesai': '2026-07-31',
      'sortasi': '2026-08-03',
      'roasting': '2026-11-19',
      'penggilingan': '2026-12-01',
      'kemasan': '2026-12-02',
    },
    catatanFermentasi:
        'Fermentasi anaerob 14 hari dalam wadah tertutup tanpa oksigen untuk membentuk aroma wine dan anggur merah.',
  ),
  _Seed(
    id: 'robusta-fermentasi-borobudur',
    nama: 'Robusta Fermentasi Borobudur',
    jenis: 'Fermentasi',
    daerah: 'Borobudur',
    kecamatan: 'Kec. Borobudur',
    desa: 'Desa Borobudur',
    lereng: 'Perbukitan Menoreh',
    petani: 'Bapak Slamet Widodo',
    mdpl: 350,
    proses: 'Fermentasi Anaerob',
    roasting: 'Medium',
    profilRasa: ['Tape', 'Cokelat', 'Buah Tropis'],
    deskripsi:
        'Robusta dengan fermentasi anaerob 72 jam. Menghadirkan aroma tape dan buah tropis yang unik di atas body cokelat robusta yang kuat.',
    gambar: 'assets/images/kopi_sack.jpg',
    varian: _varianStandar(52000, 118000, s200: 20, s500: 11),
    kodeBatch: 'CIKO-FRM-BRB-2612',
    tanggal: {
      'panen': '2026-07-05',
      'pemisahan': '2026-07-06',
      'fermentasi': '2026-07-07',
      'keringMulai': '2026-07-11',
      'keringSelesai': '2026-07-27',
      'sortasi': '2026-07-30',
      'roasting': '2026-12-03',
      'penggilingan': '2026-12-14',
      'kemasan': '2026-12-15',
    },
    catatanFermentasi:
        'Fermentasi anaerob 72 jam dalam tangki tertutup, dilanjutkan pencucian bersih sebelum pengeringan.',
  ),
  _Seed(
    id: 'robusta-tempuran',
    nama: 'Robusta Tempuran',
    jenis: 'Robusta',
    daerah: 'Tempuran',
    kecamatan: 'Kec. Tempuran',
    desa: 'Desa Tempuran',
    lereng: 'Gunung Sumbing',
    petani: 'Bapak Sarwono',
    mdpl: 700,
    proses: 'Natural',
    roasting: 'Dark',
    profilRasa: ['Cokelat Hitam', 'Kacang Panggang'],
    deskripsi:
        'Robusta natural dari Desa Tempuran dengan karakter earthy dan body tebal. Disangrai dark untuk pecinta kopi hitam kuat dengan sentuhan kacang panggang.',
    gambar: 'assets/images/kopi_roaster.jpg',
    varian: _varianStandar(42000, 95000, s200: 22, s500: 13),
    kodeBatch: 'CIKO-ROB-TMP-2612',
    tanggal: {
      'panen': '2026-06-20',
      'keringMulai': '2026-06-20',
      'keringSelesai': '2026-07-16',
      'sortasi': '2026-07-19',
      'roasting': '2026-12-06',
      'penggilingan': '2026-12-16',
      'kemasan': '2026-12-17',
    },
  ),
  _Seed(
    id: 'arabika-srumbung',
    nama: 'Arabika Srumbung',
    jenis: 'Arabika',
    daerah: 'Srumbung',
    kecamatan: 'Kec. Srumbung',
    desa: 'Desa Srumbung',
    lereng: 'Gunung Merapi',
    petani: 'Bapak Mariyono',
    mdpl: 1000,
    proses: 'Full Washed',
    roasting: 'Medium',
    profilRasa: ['Jeruk', 'Cokelat', 'Kacang'],
    deskripsi:
        'Arabika dari lereng Gunung Merapi di Desa Srumbung. Full washed dengan keasaman jeruk yang lembut, body sedang, dan aftertaste kacang panggang.',
    gambar: 'assets/images/kopi_manual_brew.jpg',
    varian: _varianStandar(64000, 145000, s200: 15, s500: 8),
    kodeBatch: 'CIKO-ARB-SRB-2612',
    tanggal: {
      'panen': '2026-08-01',
      'pemisahan': '2026-08-01',
      'fermentasi': '2026-08-02',
      'keringMulai': '2026-08-04',
      'keringSelesai': '2026-08-20',
      'sortasi': '2026-08-23',
      'roasting': '2026-12-07',
      'penggilingan': '2026-12-17',
      'kemasan': '2026-12-18',
    },
    catatanFermentasi:
        'Fermentasi basah 24 jam dalam bak air, lalu biji dicuci bersih dan ditiriskan.',
  ),
];

String _catatanRoasting(String roasting) {
  switch (roasting) {
    case 'Light':
      return 'Profil ringan untuk mempertahankan aroma bunga dan keasaman buah.';
    case 'Medium':
      return 'Profil seimbang antara keasaman, manis, dan body.';
    case 'Medium-Dark':
      return 'Profil lebih gelap dengan body tebal dan aftertaste panjang.';
    case 'Dark':
      return 'Profil gelap dengan body tebal, keasaman rendah, dan nuansa cokelat pekat.';
    default:
      return 'Disangrai sesuai profil rumah Cikopiku.';
  }
}

String _iso(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

List<Map<String, dynamic>> _buildTahapan(_Seed s) {
  final List<Map<String, dynamic>> steps = [];
  void add(String nama, String tanggal, String catatan) {
    steps.add({
      'urutan': steps.length + 1,
      'nama': nama,
      'tanggal': Timestamp.fromDate(DateTime.parse(tanggal)),
      'catatan': catatan,
    });
  }

  final t = s.tanggal;
  final bool natural = s.proses == 'Natural';
  final DateTime keringMulai = DateTime.parse(t['keringMulai']!);
  final DateTime keringSelesai = DateTime.parse(t['keringSelesai']!);
  final int lamaKering = keringSelesai.difference(keringMulai).inDays;
  final String lokasi =
      '${s.desa}, ${s.kecamatan}, ${s.kabupaten} (${s.mdpl} mdpl, lereng ${s.lereng})';

  add(
    'Panen',
    t['panen']!,
    'Ceri kopi dipetik merah secara selektif oleh ${s.petani} di $lokasi.',
  );

  if (natural) {
    add(
      'Pengeringan',
      t['keringSelesai']!,
      'Proses natural: ceri dijemur utuh bersama kulit buah selama $lamaKering hari di atas raised bed hingga kadar air ±11%.',
    );
    add(
      'Pemisahan Kulit & Biji',
      _iso(keringSelesai.add(const Duration(days: 2))),
      'Kulit buah yang telah kering dipisahkan dari biji kopi (dry hulling).',
    );
  } else {
    final bool fermentasiDulu =
        s.fermentasiSebelumPemisahan && t['fermentasi'] != null;
    if (fermentasiDulu) {
      add(
        'Fermentasi',
        t['fermentasi']!,
        s.catatanFermentasi ?? 'Fermentasi alami sebelum pemisahan kulit.',
      );
    }
    final String catatanPemisahan;
    if (s.proses.contains('Honey')) {
      catatanPemisahan =
          'Proses honey: kulit buah dikupas, lapisan lendir (mucilage) dipertahankan saat pengeringan.';
    } else if (s.proses.contains('Luwak')) {
      catatanPemisahan =
          'Biji kopi hasil fermentasi alami luwak dicuci bersih dan ditiriskan.';
    } else {
      catatanPemisahan =
          'Proses ${s.proses}: kulit buah dipisahkan dari biji kopi.';
    }
    add('Pemisahan Kulit & Biji', t['pemisahan'] ?? t['panen']!, catatanPemisahan);
    if (!fermentasiDulu && t['fermentasi'] != null) {
      add(
        'Fermentasi',
        t['fermentasi']!,
        s.catatanFermentasi ??
            'Fermentasi sesuai profil proses ${s.proses} untuk membentuk karakter rasa.',
      );
    }
    add(
      'Pengeringan',
      t['keringSelesai']!,
      'Dijemur selama $lamaKering hari di atas raised bed hingga kadar air ±11%.',
    );
  }

  add(
    'Sortasi / Grading',
    t['sortasi']!,
    'Sortasi manual untuk memisahkan biji cacat dan menentukan grade.',
  );
  add(
    'Roasting',
    t['roasting']!,
    'Disangrai dengan profil ${s.roasting} roast. ${_catatanRoasting(s.roasting)}',
  );
  add(
    'Penggilingan',
    t['penggilingan'] ?? _iso(DateTime.parse(t['kemasan']!).subtract(const Duration(days: 1))),
    'Tersedia dalam bentuk biji atau bubuk yang digiling sesuai pesanan (kasar, sedang, atau halus).',
  );
  add(
    'Pengemasan & Siap Jual',
    t['kemasan']!,
    'Dikemas dalam kantong ziplock ber-valve dan diberi label QR batch ${s.kodeBatch}.',
  );
  return steps;
}

List<Map<String, dynamic>> seedProducts() {
  return _seeds.map((s) {
    return <String, dynamic>{
      'id': s.id,
      'nama': s.nama,
      'jenis': s.jenis,
      'asal': {
        'daerah': s.daerah,
        'kecamatan': s.kecamatan,
        'desa': s.desa,
        'kabupaten': s.kabupaten,
        'lereng': s.lereng,
        'ketinggianMdpl': s.mdpl,
        'petani': s.petani,
      },
      'proses': s.proses,
      'tingkatRoasting': s.roasting,
      'profilRasa': s.profilRasa,
      'deskripsi': s.deskripsi,
      'gambar': s.gambar,
      'varian': s.varian,
      'unggulan': s.unggulan,
    };
  }).toList();
}

List<Map<String, dynamic>> seedBatches() {
  return _seeds.map((s) {
    return <String, dynamic>{
      'id': 'batch-${s.id}',
      'kodeBatch': s.kodeBatch,
      'productId': s.id,
      'tahapan': _buildTahapan(s),
      'createdAt': Timestamp.fromDate(DateTime.parse(s.tanggal['kemasan']!)),
    };
  }).toList();
}

/// Kode batch contoh untuk memudahkan demo scan manual.
List<String> contohKodeBatch() => _seeds.take(3).map((s) => s.kodeBatch).toList();
