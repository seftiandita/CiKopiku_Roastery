import 'package:intl/intl.dart';

final NumberFormat _rupiah = NumberFormat.decimalPattern('id_ID');

String formatRupiah(int value) => 'Rp${_rupiah.format(value)}';

String formatTanggal(DateTime date) => DateFormat('d MMMM yyyy', 'id_ID').format(date);

String formatTanggalPendek(DateTime date) => DateFormat('d MMM yyyy', 'id_ID').format(date);

String formatTanggalJam(DateTime date) => DateFormat('d MMM yyyy, HH:mm', 'id_ID').format(date);

String labelBerat(int gram) => gram >= 1000 ? '${gram ~/ 1000} kg' : '$gram g';
