import 'package:flutter/material.dart';

class AppColors {
  static const Color espresso = Color(0xFF2A1A12);
  static const Color coffee = Color(0xFF6B4226);
  static const Color coffeeDark = Color(0xFF4A2C1A);
  static const Color caramel = Color(0xFFC07C4A);
  static const Color caramelLight = Color(0xFFE9C9A5);
  static const Color cream = Color(0xFFFAF5EC);
  static const Color latte = Color(0xFFF0E4D2);
  static const Color card = Color(0xFFFFFFFF);
  static const Color line = Color(0xFFEADFD0);
  static const Color textDark = Color(0xFF2B1E17);
  static const Color textMuted = Color(0xFF85705F);
  static const Color green = Color(0xFF4C7A54);
  static const Color amber = Color(0xFFC98A1B);
  static const Color red = Color(0xFFB3462F);
  static const Color blue = Color(0xFF3E6B8C);
  static const Color purple = Color(0xFF6D5388);

  static Color roastColor(String roast) {
    switch (roast) {
      case 'Light':
        return const Color(0xFFB8874A);
      case 'Medium':
        return const Color(0xFF9A6234);
      case 'Medium-Dark':
        return const Color(0xFF74431F);
      case 'Dark':
        return const Color(0xFF442817);
      default:
        return coffee;
    }
  }

  static Color jenisColor(String jenis) {
    switch (jenis) {
      case 'Arabika':
        return const Color(0xFF6B4226);
      case 'Robusta':
        return const Color(0xFF8A5A2B);
      case 'Luwak':
        return const Color(0xFF3F5D45);
      case 'Wine':
        return const Color(0xFF7B3F52);
      case 'Fermentasi':
        return const Color(0xFFB06A2C);
      default:
        return coffee;
    }
  }

  static Color statusColor(String status) {
    switch (status) {
      case 'Menunggu Pembayaran':
        return amber;
      case 'Diproses':
        return blue;
      case 'Dikemas':
        return purple;
      case 'Dikirim':
        return const Color(0xFF2F7E7A);
      case 'Selesai':
        return green;
      case 'Dibatalkan':
        return red;
      default:
        return textMuted;
    }
  }
}
