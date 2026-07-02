import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../bloc/auth/auth_state.dart';
import '../../bloc/category/category_bloc.dart';
import '../../bloc/category/category_event.dart';
import '../../bloc/equipment/equipment_bloc.dart';
import '../../bloc/equipment/equipment_event.dart';
import '../../bloc/equipment/equipment_state.dart';
import '../../constants/app_constants.dart';
import '../../models/equipment_model.dart';
import '../../routes/app_routes.dart';
import '../../utils/date_formatter.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_drawer.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/status_badge.dart';

/// Halaman daftar alat camping dengan CRUD.
class EquipmentListScreen extends StatefulWidget {
  const EquipmentListScreen({super.key});

  @override
  State<EquipmentListScreen> createState() => _EquipmentListScreenState();
}

class _EquipmentListScreenState extends State<EquipmentListScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<EquipmentBloc>().add(const EquipmentLoadRequested());
    context.read<CategoryBloc>().add(const CategoryLoadRequested());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    context.read<EquipmentBloc>().add(EquipmentLoadRequested(search: query));
  }

  Future<void> _confirmDelete(EquipmentModel equipment) async {
    final confirmed = await showDeleteConfirmation(
      context,
      title: 'Hapus Alat',
      message: 'Yakin ingin menghapus "${equipment.namaAlat}"?',
    );
    if (confirmed == true && mounted) {
      context.read<EquipmentBloc>().add(EquipmentDeleteRequested(equipment.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EquipmentBloc, EquipmentState>(
      listener: (context, state) {
        if (state is EquipmentSuccess) {
          showAppSnackBar(context, state.message);
        } else if (state is EquipmentFailure) {
          showAppSnackBar(context, state.message, isError: true);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(title: const Text('Data Alat')),
        drawer: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthUnauthenticated) {
              Navigator.pushReplacementNamed(context, AppRoutes.login);
            }
          },
          child: AppDrawer(
            onLogout: () => context.read<AuthBloc>().add(AuthLogoutRequested()),
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            Navigator.pushNamed(context, AppRoutes.equipmentForm);
          },
          icon: const Icon(Icons.add),
          label: const Text('Tambah'),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingMedium),
              child: SearchField(
                controller: _searchController,
                hint: 'Cari alat...',
                onChanged: _onSearch,
                onClear: () => _onSearch(''),
              ),
            ),
            Expanded(
              child: BlocBuilder<EquipmentBloc, EquipmentState>(
                builder: (context, state) {
                  if (state is EquipmentLoading) {
                    return const LoadingIndicator();
                  }
                  if (state is EquipmentLoaded) {
                    if (state.equipments.isEmpty) {
                      return const EmptyStateWidget(
                        icon: Icons.backpack_outlined,
                        title: 'Belum ada data alat',
                        subtitle: 'Tekan tombol Tambah untuk menambah alat camping',
                      );
                    }
                    return RefreshIndicator(
                      color: AppColors.primaryDark,
                      onRefresh: () async => _onSearch(_searchController.text),
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: state.equipments.length,
                        itemBuilder: (context, index) {
                          final equipment = state.equipments[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: AppCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      EquipmentImagePlaceholder(
                                        size: 70,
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
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                                color: AppColors.primaryDark,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              equipment.kodeAlat,
                                              style: const TextStyle(
                                                color: AppColors.grey,
                                                fontSize: 13,
                                              ),
                                            ),
                                            Text(
                                              equipment.categoryName,
                                              style: const TextStyle(
                                                color: AppColors.darkGrey,
                                                fontSize: 13,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Row(
                                              children: [
                                                Text(
                                                  'Stok: ${equipment.stok}',
                                                  style: const TextStyle(fontSize: 13),
                                                ),
                                                const SizedBox(width: 12),
                                                StatusBadge(status: equipment.status),
                                              ],
                                            ),
                                            Text(
                                              formatCurrency(equipment.hargaSewa),
                                              style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.primaryDark,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      TextButton.icon(
                                        onPressed: () {
                                          Navigator.pushNamed(
                                            context,
                                            AppRoutes.equipmentDetail,
                                            arguments: equipment.id,
                                          );
                                        },
                                        icon: const Icon(Icons.visibility_outlined, size: 18),
                                        label: const Text('Detail'),
                                      ),
                                      TextButton.icon(
                                        onPressed: () {
                                          Navigator.pushNamed(
                                            context,
                                            AppRoutes.equipmentForm,
                                            arguments: equipment,
                                          );
                                        },
                                        icon: const Icon(Icons.edit_outlined, size: 18),
                                        label: const Text('Edit'),
                                      ),
                                      TextButton.icon(
                                        onPressed: () => _confirmDelete(equipment),
                                        icon: const Icon(Icons.delete_outline, size: 18),
                                        label: const Text('Hapus'),
                                        style: TextButton.styleFrom(
                                          foregroundColor: AppColors.error,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
