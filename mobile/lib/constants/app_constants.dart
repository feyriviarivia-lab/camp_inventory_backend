import 'package:flutter/material.dart';

/// Konstanta warna tema outdoor GearCamp Admin.
class AppColors {
  AppColors._();

  static const Color primaryDark = Color(0xFF2E7D32);
  static const Color primaryLight = Color(0xFF66BB6A);
  static const Color white = Color(0xFFFFFFFF);
  static const Color lightGrey = Color(0xFFF5F5F5);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color darkGrey = Color(0xFF616161);
  static const Color background = Color(0xFFF8FAF8);
  static const Color error = Color(0xFFD32F2F);
  static const Color warning = Color(0xFFF57C00);
  static const Color info = Color(0xFF1976D2);

  /// Warna status alat camping.
  static const Color statusAvailable = Color(0xFF2E7D32);
  static const Color statusDamaged = Color(0xFFD32F2F);
  static const Color statusMaintenance = Color(0xFFF57C00);
}

/// Konstanta teks aplikasi.
class AppStrings {
  AppStrings._();

  static const String appName = 'GearCamp Admin';
  static const String appTagline = 'Sistem Inventaris Alat Camping';
  static const String welcomeMessage = 'Selamat Datang, Admin';
}

/// Konstanta API endpoint.
class ApiConstants {
  ApiConstants._();

  /// Base URL API Laravel.
  /// Emulator Android: gunakan 10.0.2.2
  /// Device fisik: ganti dengan IP komputer (contoh: 192.168.1.100)
  /// Laragon: http://camp_inventory.test/api atau php artisan serve
  static const String baseUrl = 'http://10.0.2.2:8000/api';

  static const String login = '/login';
  static const String logout = '/logout';
  static const String profile = '/profile';
  static const String dashboard = '/dashboard';
  static const String categories = '/categories';
  static const String equipments = '/equipments';
}

/// Key SharedPreferences untuk penyimpanan lokal.
class StorageKeys {
  StorageKeys._();

  static const String token = 'auth_token';
  static const String user = 'user_data';
}

/// Konstanta spacing dan radius UI.
class AppDimensions {
  AppDimensions._();

  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
}
