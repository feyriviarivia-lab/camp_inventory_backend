import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/category/category_bloc.dart';
import '../../bloc/category/category_event.dart';
import '../../bloc/category/category_state.dart';
import '../../constants/app_constants.dart';
import '../../models/category_model.dart';
import '../../widgets/common_widgets.dart';

/// Form tambah/edit kategori alat.
class CategoryFormScreen extends StatefulWidget {
  const CategoryFormScreen({super.key});

  @override
  State<CategoryFormScreen> createState() => _CategoryFormScreenState();
}

class _CategoryFormScreenState extends State<CategoryFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _namaController;
  late TextEditingController _deskripsiController;
  CategoryModel? _editingCategory;
  bool _initialized = false;

  bool get isEditing => _editingCategory != null;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _editingCategory = ModalRoute.of(context)?.settings.arguments as CategoryModel?;
    _namaController = TextEditingController(text: _editingCategory?.namaKategori ?? '');
    _deskripsiController = TextEditingController(text: _editingCategory?.deskripsi ?? '');
  }

  @override
  void dispose() {
    _namaController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final category = CategoryModel(
        id: _editingCategory?.id ?? 0,
        namaKategori: _namaController.text.trim(),
        deskripsi: _deskripsiController.text.trim().isEmpty
            ? null
            : _deskripsiController.text.trim(),
      );

      if (isEditing) {
        context.read<CategoryBloc>().add(CategoryUpdateRequested(category));
      } else {
        context.read<CategoryBloc>().add(CategoryCreateRequested(category));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CategoryBloc, CategoryState>(
      listener: (context, state) {
        if (state is CategorySuccess) {
          showAppSnackBar(context, state.message);
          Navigator.pop(context);
        } else if (state is CategoryFailure) {
          showAppSnackBar(context, state.message, isError: true);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(isEditing ? 'Edit Kategori' : 'Tambah Kategori'),
        ),
        body: BlocBuilder<CategoryBloc, CategoryState>(
          builder: (context, state) {
            final isLoading = state is CategoryLoading;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.paddingMedium),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _namaController,
                      decoration: const InputDecoration(
                        labelText: 'Nama Kategori *',
                        prefixIcon: Icon(Icons.category_outlined),
                      ),
                      validator: (v) =>
                          v == null || v.isEmpty ? 'Nama kategori wajib diisi' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _deskripsiController,
                      maxLines: 4,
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
        ),
      ),
    );
  }
}
