import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Helper label dan warna status alat camping.
class StatusHelper {
  StatusHelper._();

  /// Label status dalam Bahasa Indonesia.
  static String getLabel(String status) {
    switch (status) {
      case 'tersedia':
        return 'Tersedia';
      case 'rusak':
        return 'Rusak';
      case 'dalam_perawatan':
        return 'Dalam Perawatan';
      default:
        return status;
    }
  }

  /// Warna badge status.
  static Color getColor(String status) {
    switch (status) {
      case 'tersedia':
        return AppColors.statusAvailable;
      case 'rusak':
        return AppColors.statusDamaged;
      case 'dalam_perawatan':
        return AppColors.statusMaintenance;
      default:
        return AppColors.grey;
    }
  }

  /// Daftar opsi status untuk dropdown.
  static const List<Map<String, String>> options = [
    {'value': 'tersedia', 'label': 'Tersedia'},
    {'value': 'rusak', 'label': 'Rusak'},
    {'value': 'dalam_perawatan', 'label': 'Dalam Perawatan'},
  ];
}
