import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Card dengan sudut melengkung dan shadow untuk tampilan modern.
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? color;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color ?? AppColors.white,
      borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
      elevation: 2,
      shadowColor: AppColors.primaryDark.withValues(alpha: 0.15),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLarge),
        child: Padding(
          padding: padding ?? const EdgeInsets.all(AppDimensions.paddingMedium),
          child: child,
        ),
      ),
    );
  }
}
