import 'package:flutter/material.dart';
import '../screens/auth/login_screen.dart';
import '../screens/category/category_detail_screen.dart';
import '../screens/category/category_form_screen.dart';
import '../screens/category/category_list_screen.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/equipment/equipment_detail_screen.dart';
import '../screens/equipment/equipment_form_screen.dart';
import '../screens/equipment/equipment_list_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/splash/splash_screen.dart';
import 'app_routes.dart';

/// Generator route navigasi aplikasi.
class AppRouteGenerator {
  AppRouteGenerator._();

  /// Mapping route ke screen widget.
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _buildRoute(const SplashScreen(), settings);
      case AppRoutes.login:
        return _buildRoute(const LoginScreen(), settings);
      case AppRoutes.dashboard:
        return _buildRoute(const DashboardScreen(), settings);
      case AppRoutes.categories:
        return _buildRoute(const CategoryListScreen(), settings);
      case AppRoutes.categoryForm:
        return _buildRoute(const CategoryFormScreen(), settings);
      case AppRoutes.categoryDetail:
        return _buildRoute(const CategoryDetailScreen(), settings);
      case AppRoutes.equipments:
        return _buildRoute(const EquipmentListScreen(), settings);
      case AppRoutes.equipmentForm:
        return _buildRoute(const EquipmentFormScreen(), settings);
      case AppRoutes.equipmentDetail:
        return _buildRoute(const EquipmentDetailScreen(), settings);
      case AppRoutes.profile:
        return _buildRoute(const ProfileScreen(), settings);
      default:
        return _buildRoute(const SplashScreen(), settings);
    }
  }

  /// Buat MaterialPageRoute dengan animasi fade.
  static MaterialPageRoute<dynamic> _buildRoute(
    Widget page,
    RouteSettings settings,
  ) {
    return MaterialPageRoute(
      settings: settings,
      builder: (_) => page,
    );
  }
}
