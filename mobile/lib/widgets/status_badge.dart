import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../utils/status_helper.dart';

/// Badge status alat camping.
class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final color = StatusHelper.getColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        StatusHelper.getLabel(status),
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Placeholder foto alat jika belum ada gambar.
class EquipmentImagePlaceholder extends StatelessWidget {
  final double size;
  final String? heroTag;

  const EquipmentImagePlaceholder({
    super.key,
    this.size = 60,
    this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    final widget = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.primaryLight.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      ),
      child: Icon(
        Icons.backpack_outlined,
        size: size * 0.5,
        color: AppColors.primaryDark,
      ),
    );

    if (heroTag != null) {
      return Hero(tag: heroTag!, child: widget);
    }
    return widget;
  }
}
