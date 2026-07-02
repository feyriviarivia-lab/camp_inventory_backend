import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../bloc/auth/auth_state.dart';
import '../../bloc/dashboard/dashboard_bloc.dart';
import '../../bloc/dashboard/dashboard_event.dart';
import '../../bloc/dashboard/dashboard_state.dart';
import '../../constants/app_constants.dart';
import '../../models/equipment_model.dart';
import '../../routes/app_routes.dart';
import '../../utils/date_formatter.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_drawer.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/stat_card.dart';
import '../../widgets/status_badge.dart';

/// Halaman dashboard dengan statistik inventaris.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    context.read<DashboardBloc>().add(DashboardLoadRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<DashboardBloc>().add(DashboardRefreshRequested());
            },
          ),
        ],
      ),
      drawer: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthUnauthenticated) {
            Navigator.pushReplacementNamed(context, AppRoutes.login);
          }
        },
        child: AppDrawer(
          onLogout: () {
            context.read<AuthBloc>().add(AuthLogoutRequested());
          },
        ),
      ),
      body: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          if (state is DashboardLoading) {
            return const LoadingIndicator(message: 'Memuat dashboard...');
          }
          if (state is DashboardFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.message),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () {
                      context.read<DashboardBloc>().add(DashboardLoadRequested());
                    },
                    child: const Text('Coba Lagi'),
                  ),
                ],
              ),
            );
          }
          if (state is DashboardLoaded) {
            final stats = state.dashboard.statistics;
            return RefreshIndicator(
              color: AppColors.primaryDark,
              onRefresh: () async {
                context.read<DashboardBloc>().add(DashboardRefreshRequested());
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _WelcomeHeader(),
                    const SizedBox(height: 24),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.3,
                      children: [
                        StatCard(
                          title: 'Jumlah Kategori',
                          value: '${stats.totalCategories}',
                          icon: Icons.category_outlined,
                          color: AppColors.primaryDark,
                        ),
                        StatCard(
                          title: 'Jumlah Alat',
                          value: '${stats.totalEquipments}',
                          icon: Icons.backpack_outlined,
                          color: AppColors.info,
                        ),
                        StatCard(
                          title: 'Alat Tersedia',
                          value: '${stats.availableCount}',
                          icon: Icons.check_circle_outline,
                          color: AppColors.statusAvailable,
                        ),
                        StatCard(
                          title: 'Alat Rusak',
                          value: '${stats.damagedCount}',
                          icon: Icons.warning_amber_outlined,
                          color: AppColors.statusDamaged,
                        ),
                        StatCard(
                          title: 'Dalam Perawatan',
                          value: '${stats.maintenanceCount}',
                          icon: Icons.build_outlined,
                          color: AppColors.statusMaintenance,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Alat Terbaru',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryDark,
                          ),
                    ),
                    const SizedBox(height: 12),
                    if (state.dashboard.recentEquipments.isEmpty)
                      const EmptyStateWidget(
                        icon: Icons.backpack_outlined,
                        title: 'Belum ada data alat',
                        subtitle: 'Tambahkan alat camping melalui menu Data Alat',
                      )
                    else
                      ...state.dashboard.recentEquipments.map(
                        (e) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: _RecentEquipmentCard(equipment: e),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

/// Header ucapan selamat datang dengan tanggal.
class _WelcomeHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: AppColors.primaryDark,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  AppStrings.welcomeMessage,
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormatter.formatToday(),
                  style: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.85),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.wb_sunny_outlined,
            color: AppColors.white.withValues(alpha: 0.7),
            size: 40,
          ),
        ],
      ),
    );
  }
}

/// Card alat terbaru di dashboard.
class _RecentEquipmentCard extends StatelessWidget {
  final EquipmentModel equipment;

  const _RecentEquipmentCard({required this.equipment});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.equipmentDetail,
          arguments: equipment.id,
        );
      },
      child: Row(
        children: [
          EquipmentImagePlaceholder(
            size: 50,
            heroTag: 'equipment-${equipment.id}',
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  equipment.namaAlat,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryDark,
                  ),
                ),
                Text(
                  equipment.kodeAlat,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
          ),
          StatusBadge(status: equipment.status),
        ],
      ),
    );
  }
}
