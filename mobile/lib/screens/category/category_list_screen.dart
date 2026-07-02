import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../bloc/auth/auth_state.dart';
import '../../bloc/category/category_bloc.dart';
import '../../bloc/category/category_event.dart';
import '../../bloc/category/category_state.dart';
import '../../constants/app_constants.dart';
import '../../models/category_model.dart';
import '../../routes/app_routes.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_drawer.dart';
import '../../widgets/common_widgets.dart';

/// Halaman daftar kategori alat dengan CRUD.
class CategoryListScreen extends StatefulWidget {
  const CategoryListScreen({super.key});

  @override
  State<CategoryListScreen> createState() => _CategoryListScreenState();
}

class _CategoryListScreenState extends State<CategoryListScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<CategoryBloc>().add(const CategoryLoadRequested());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch(String query) {
    context.read<CategoryBloc>().add(CategoryLoadRequested(search: query));
  }

  Future<void> _confirmDelete(CategoryModel category) async {
    final confirmed = await showDeleteConfirmation(
      context,
      title: 'Hapus Kategori',
      message: 'Yakin ingin menghapus "${category.namaKategori}"?',
    );
    if (confirmed == true && mounted) {
      context.read<CategoryBloc>().add(CategoryDeleteRequested(category.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CategoryBloc, CategoryState>(
      listener: (context, state) {
        if (state is CategorySuccess) {
          showAppSnackBar(context, state.message);
        } else if (state is CategoryFailure) {
          showAppSnackBar(context, state.message, isError: true);
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(title: const Text('Kategori Alat')),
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
            Navigator.pushNamed(context, AppRoutes.categoryForm);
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
                hint: 'Cari kategori...',
                onChanged: _onSearch,
                onClear: () => _onSearch(''),
              ),
            ),
            Expanded(
              child: BlocBuilder<CategoryBloc, CategoryState>(
                builder: (context, state) {
                  if (state is CategoryLoading) {
                    return const LoadingIndicator();
                  }
                  if (state is CategoryLoaded) {
                    if (state.categories.isEmpty) {
                      return const EmptyStateWidget(
                        icon: Icons.category_outlined,
                        title: 'Belum ada kategori',
                        subtitle: 'Tekan tombol Tambah untuk menambah kategori',
                      );
                    }
                    return RefreshIndicator(
                      color: AppColors.primaryDark,
                      onRefresh: () async {
                        _onSearch(_searchController.text);
                      },
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: state.categories.length,
                        itemBuilder: (context, index) {
                          final category = state.categories[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: AppCard(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryLight.withValues(alpha: 0.15),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: const Icon(
                                          Icons.category,
                                          color: AppColors.primaryDark,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              category.namaKategori,
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                                color: AppColors.primaryDark,
                                              ),
                                            ),
                                            if (category.deskripsi != null &&
                                                category.deskripsi!.isNotEmpty)
                                              Text(
                                                category.deskripsi!,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  color: AppColors.darkGrey,
                                                  fontSize: 13,
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      TextButton.icon(
                                        onPressed: () {
                                          Navigator.pushNamed(
                                            context,
                                            AppRoutes.categoryDetail,
                                            arguments: category.id,
                                          );
                                        },
                                        icon: const Icon(Icons.visibility_outlined, size: 18),
                                        label: const Text('Detail'),
                                      ),
                                      TextButton.icon(
                                        onPressed: () {
                                          Navigator.pushNamed(
                                            context,
                                            AppRoutes.categoryForm,
                                            arguments: category,
                                          );
                                        },
                                        icon: const Icon(Icons.edit_outlined, size: 18),
                                        label: const Text('Edit'),
                                      ),
                                      TextButton.icon(
                                        onPressed: () => _confirmDelete(category),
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
