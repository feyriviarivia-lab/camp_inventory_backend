import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/category/category_bloc.dart';
import '../../bloc/category/category_state.dart';
import '../../bloc/equipment/equipment_bloc.dart';
import '../../bloc/equipment/equipment_event.dart';
import '../../bloc/equipment/equipment_state.dart';
import '../../constants/app_constants.dart';
import '../../models/category_model.dart';
import '../../models/equipment_model.dart';
import '../../utils/status_helper.dart';
import '../../widgets/common_widgets.dart';

/// Form tambah/edit alat camping.
class EquipmentFormScreen extends StatefulWidget {
  const EquipmentFormScreen({super.key});

  @override
  State<EquipmentFormScreen> createState() => _EquipmentFormScreenState();
}

class _EquipmentFormScreenState extends State<EquipmentFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _kodeController;
  late TextEditingController _namaController;
  late TextEditingController _merekController;
  late TextEditingController _stokController;
  late TextEditingController _hargaController;
  late TextEditingController _lokasiController;
  late TextEditingController _kondisiController;
  late TextEditingController _deskripsiController;

  EquipmentModel? _editingEquipment;
  int? _selectedCategoryId;
  String _selectedStatus = 'tersedia';
  DateTime? _tanggalMasuk;
  List<CategoryModel> _categories = [];
  bool _initialized = false;

  bool get isEditing => _editingEquipment != null;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _editingEquipment = ModalRoute.of(context)?.settings.arguments as EquipmentModel?;

    _kodeController = TextEditingController(text: _editingEquipment?.kodeAlat ?? '');
    _namaController = TextEditingController(text: _editingEquipment?.namaAlat ?? '');
    _merekController = TextEditingController(text: _editingEquipment?.merek ?? '');
    _stokController = TextEditingController(
      text: _editingEquipment?.stok.toString() ?? '',
    );
    _hargaController = TextEditingController(
      text: _editingEquipment?.hargaSewa.toString() ?? '',
    );
    _lokasiController = TextEditingController(text: _editingEquipment?.lokasi ?? '');
    _kondisiController = TextEditingController(text: _editingEquipment?.kondisi ?? '');
    _deskripsiController = TextEditingController(text: _editingEquipment?.deskripsi ?? '');

    _selectedCategoryId = _editingEquipment?.categoryId;
    _selectedStatus = _editingEquipment?.status ?? 'tersedia';
    _tanggalMasuk = _editingEquipment?.tanggalMasuk;
  }

  @override
  void dispose() {
    _kodeController.dispose();
    _namaController.dispose();
    _merekController.dispose();
    _stokController.dispose();
    _hargaController.dispose();
    _lokasiController.dispose();
    _kondisiController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _tanggalMasuk ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      setState(() => _tanggalMasuk = date);
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_selectedCategoryId == null) {
        showAppSnackBar(context, 'Kategori wajib dipilih', isError: true);
        return;
      }

      final equipment = EquipmentModel(
        id: _editingEquipment?.id ?? 0,
        categoryId: _selectedCategoryId!,
        kodeAlat: _kodeController.text.trim(),
        namaAlat: _namaController.text.trim(),
        merek: _merekController.text.trim().isEmpty ? null : _merekController.text.trim(),
        stok: int.parse(_stokController.text.trim()),
        hargaSewa: double.parse(_hargaController.text.trim()),
        lokasi: _lokasiController.text.trim().isEmpty ? null : _lokasiController.text.trim(),
        tanggalMasuk: _tanggalMasuk,
        kondisi: _kondisiController.text.trim().isEmpty ? null : _kondisiController.text.trim(),
        status: _selectedStatus,
        deskripsi: _deskripsiController.text.trim().isEmpty ? null : _deskripsiController.text.trim(),
      );

      if (isEditing) {
        context.read<EquipmentBloc>().add(EquipmentUpdateRequested(equipment));
      } else {
        context.read<EquipmentBloc>().add(EquipmentCreateRequested(equipment));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EquipmentBloc, EquipmentState>(
      listener: (context, state) {
        if (state is EquipmentSuccess) {
          showAppSnackBar(context, state.message);
          Navigator.pop(context);
        } else if (state is EquipmentFailure) {
          showAppSnackBar(context, state.message, isError: true);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEditing ? 'Edit Alat' : 'Tambah Alat'),
        ),
        body: BlocBuilder<CategoryBloc, CategoryState>(
          builder: (context, catState) {
            if (catState is CategoryLoaded) {
              _categories = catState.categories;
            }

            return BlocBuilder<EquipmentBloc, EquipmentState>(
              builder: (context, state) {
                final isLoading = state is EquipmentLoading;
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(AppDimensions.paddingMedium),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        DropdownButtonFormField<int>(
                          initialValue: _selectedCategoryId,
                          decoration: const InputDecoration(
                            labelText: 'Kategori *',
                            prefixIcon: Icon(Icons.category_outlined),
                          ),
                          items: _categories
                              .map((c) => DropdownMenuItem(
                                    value: c.id,
                                    child: Text(c.namaKategori),
                                  ))
                              .toList(),
                          onChanged: (v) => setState(() => _selectedCategoryId = v),
                          validator: (v) => v == null ? 'Kategori wajib dipilih' : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _kodeController,
                          decoration: const InputDecoration(
                            labelText: 'Kode Alat *',
                            prefixIcon: Icon(Icons.qr_code),
                          ),
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Kode alat wajib diisi' : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _namaController,
                          decoration: const InputDecoration(
                            labelText: 'Nama Alat *',
                            prefixIcon: Icon(Icons.backpack_outlined),
                          ),
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Nama alat wajib diisi' : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _merekController,
                          decoration: const InputDecoration(
                            labelText: 'Merek',
                            prefixIcon: Icon(Icons.business_outlined),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _stokController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Jumlah Stok *',
                            prefixIcon: Icon(Icons.inventory_2_outlined),
                          ),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Stok wajib diisi';
                            if (int.tryParse(v) == null) return 'Stok harus berupa angka';
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _hargaController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Harga Sewa Per Hari *',
                            prefixIcon: Icon(Icons.attach_money),
                          ),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Harga sewa wajib diisi';
                            if (double.tryParse(v) == null) {
                              return 'Harga sewa harus berupa angka';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _lokasiController,
                          decoration: const InputDecoration(
                            labelText: 'Lokasi Penyimpanan',
                            prefixIcon: Icon(Icons.location_on_outlined),
                          ),
                        ),
                        const SizedBox(height: 16),
                        InkWell(
                          onTap: _pickDate,
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'Tanggal Masuk',
                              prefixIcon: Icon(Icons.calendar_today_outlined),
                            ),
                            child: Text(
                              _tanggalMasuk != null
                                  ? '${_tanggalMasuk!.day}/${_tanggalMasuk!.month}/${_tanggalMasuk!.year}'
                                  : 'Pilih tanggal',
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _kondisiController,
                          decoration: const InputDecoration(
                            labelText: 'Kondisi',
                            prefixIcon: Icon(Icons.info_outline),
                          ),
                        ),
                        const SizedBox(height: 16),
                        DropdownButtonFormField<String>(
                          initialValue: _selectedStatus,
                          decoration: const InputDecoration(
                            labelText: 'Status *',
                            prefixIcon: Icon(Icons.flag_outlined),
                          ),
                          items: StatusHelper.options
                              .map((o) => DropdownMenuItem(
                                    value: o['value'],
                                    child: Text(o['label']!),
                                  ))
                              .toList(),
                          onChanged: (v) => setState(() => _selectedStatus = v!),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _deskripsiController,
                          maxLines: 3,
                          decoration: const InputDecoration(
                            labelText: 'Deskripsi',
                            prefixIcon: Icon(Icons.description_outlined),
                            alignLabelWithHint: true,
                          ),
                        ),
                        const SizedBox(height: 32),
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: FilledButton(
                            onPressed: isLoading ? null : _submit,
                            child: isLoading
                                ? const CircularProgressIndicator(color: AppColors.white)
                                : Text(isEditing ? 'Simpan Perubahan' : 'Simpan'),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
