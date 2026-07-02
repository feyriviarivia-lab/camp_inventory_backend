import 'equipment_model.dart';

/// Model statistik dashboard.
class DashboardStatistics {
  final int totalCategories;
  final int totalEquipments;
  final int availableCount;
  final int damagedCount;
  final int maintenanceCount;

  const DashboardStatistics({
    required this.totalCategories,
    required this.totalEquipments,
    required this.availableCount,
    required this.damagedCount,
    required this.maintenanceCount,
  });

  /// Parse dari JSON API.
  factory DashboardStatistics.fromJson(Map<String, dynamic> json) {
    return DashboardStatistics(
      totalCategories: json['total_categories'] as int,
      totalEquipments: json['total_equipments'] as int,
      availableCount: json['available_count'] as int,
      damagedCount: json['damaged_count'] as int,
      maintenanceCount: json['maintenance_count'] as int,
    );
  }
}

/// Model data dashboard lengkap.
class DashboardModel {
  final DashboardStatistics statistics;
  final List<EquipmentModel> recentEquipments;

  const DashboardModel({
    required this.statistics,
    required this.recentEquipments,
  });

  /// Parse dari JSON API.
  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      statistics: DashboardStatistics.fromJson(
        json['statistics'] as Map<String, dynamic>,
      ),
      recentEquipments: (json['recent_equipments'] as List<dynamic>)
          .map((e) => EquipmentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
