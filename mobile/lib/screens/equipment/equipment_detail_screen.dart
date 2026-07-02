import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/equipment/equipment_bloc.dart';
import '../../bloc/equipment/equipment_event.dart';
import '../../bloc/equipment/equipment_state.dart';
import '../../constants/app_constants.dart';
import '../../routes/app_routes.dart';
import '../../utils/date_formatter.dart';
import '../../utils/status_helper.dart';
import '../../widgets/app_card.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/status_badge.dart';

/// Halaman detail alat camping lengkap.
class EquipmentDetailScreen extends StatefulWidget {
  const EquipmentDetailScreen({super.key});

  @override
  State<EquipmentDetailScreen> createState() => _EquipmentDetailScreenState();
}

class _EquipmentDetailScreenState extends State<EquipmentDetailScreen> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final id = ModalRoute.of(context)!.settings.arguments as int;
    context.read<EquipmentBloc>().add(EquipmentDetailRequested(id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Alat')),
      body: BlocBuilder<EquipmentBloc, EquipmentState>(
        builder: (context, state) {
          if (state is EquipmentLoading) {
            return const LoadingIndicator();
          }
          if (state is EquipmentDetailLoaded) {
            final e = state.equipment;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.paddingMedium),
              child: AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: EquipmentImagePlaceholder(
                        size: 120,
                        heroTag: 'equipment-${e.id}',
                      ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: Text(
                        e.namaAlat,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ),
                    Center(child: StatusBadge(status: e.status)),
                    const SizedBox(height: 24),
                    _DetailRow(label: 'Kode Alat', value: e.kodeAlat),
                    _DetailRow(label: 'Kategori', value: e.categoryName),
                    _DetailRow(label: 'Merek', value: e.merek ?? '-'),
                    _DetailRow(label: 'Stok', value: '${e.stok}'),
                    _DetailRow(
                      label: 'Harga Sewa/Hari',
                      value: formatCurrency(e.hargaSewa),
                    ),
                    _DetailRow(label: 'Lokasi', value: e.lokasi ?? '-'),
                    _DetailRow(
                      label: 'Tanggal Masuk',
                      value: DateFormatter.formatShort(e.tanggalMasuk),
                    ),
                    _DetailRow(label: 'Kondisi', value: e.kondisi ?? '-'),
                    _DetailRow(
                      label: 'Status',
                      value: StatusHelper.getLabel(e.status),
                    ),
                    _DetailRow(label: 'Deskripsi', value: e.deskripsi ?? '-'),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.equipmentForm,
                            arguments: e,
                          );
                        },
                        icon: const Icon(Icons.edit),
                        label: const Text('Edit Alat'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          if (state is EquipmentFailure) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: const TextStyle(color: AppColors.grey, fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.primaryDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
