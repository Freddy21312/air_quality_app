import 'package:flutter/material.dart';

class AqiHelper {
  static String label(int aqi) {
    switch (aqi) {
      case 1: return 'Baik';
      case 2: return 'Cukup Baik';
      case 3: return 'Sedang';
      case 4: return 'Buruk';
      case 5: return 'Sangat Buruk';
      default: return 'Tidak Diketahui';
    }
  }

  static Color color(int aqi) {
    switch (aqi) {
      case 1: return const Color(0xFF4CAF50); // hijau
      case 2: return const Color(0xFF8BC34A); // hijau muda
      case 3: return const Color(0xFFFFC107); // kuning
      case 4: return const Color(0xFFFF5722); // oranye
      case 5: return const Color(0xFFB71C1C); // merah
      default: return Colors.grey;
    }
  }

  static IconData icon(int aqi) {
    switch (aqi) {
      case 1: return Icons.sentiment_very_satisfied;
      case 2: return Icons.sentiment_satisfied;
      case 3: return Icons.sentiment_neutral;
      case 4: return Icons.sentiment_dissatisfied;
      case 5: return Icons.sentiment_very_dissatisfied;
      default: return Icons.help;
    }
  }

  static String advice(int aqi) {
    switch (aqi) {
      case 1:
        return 'Udara bersih. Aman untuk aktivitas luar ruangan.';
      case 2:
        return 'Kualitas udara cukup baik. Nikmati aktivitas luar.';
      case 3:
        return 'Kelompok sensitif sebaiknya kurangi aktivitas luar berat.';
      case 4:
        return 'Hindari aktivitas luar ruangan. Gunakan masker jika keluar.';
      case 5:
        return 'Darurat! Tetap di dalam ruangan, tutup jendela, gunakan air purifier.';
      default:
        return '';
    }
  }
}