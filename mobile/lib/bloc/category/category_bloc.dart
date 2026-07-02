import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/category_repository.dart';
import 'category_event.dart';
import 'category_state.dart';

/// BLoC manajemen CRUD kategori alat.
class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  final CategoryRepository _repository;
  String? _lastSearch;

  CategoryBloc(this._repository) : super(CategoryInitial()) {
    on<CategoryLoadRequested>(_onLoad);
    on<CategoryCreateRequested>(_onCreate);
    on<CategoryUpdateRequested>(_onUpdate);
    on<CategoryDeleteRequested>(_onDelete);
    on<CategoryDetailRequested>(_onDetail);
  }

  /// Muat daftar kategori.
  Future<void> _onLoad(
    CategoryLoadRequested event,
    Emitter<CategoryState> emit,
  ) async {
    _lastSearch = event.search;
    emit(CategoryLoading());
    try {
      final categories = await _repository.getCategories(search: event.search);
      emit(CategoryLoaded(categories));
    } catch (e) {
      emit(CategoryFailure(e.toString()));
    }
  }

  /// Tambah kategori baru.
  Future<void> _onCreate(
    CategoryCreateRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    try {
      await _repository.createCategory(event.category);
      emit(const CategorySuccess('Kategori berhasil ditambahkan.'));
      add(CategoryLoadRequested(search: _lastSearch));
    } catch (e) {
      emit(CategoryFailure(e.toString()));
    }
  }

  /// Update kategori.
  Future<void> _onUpdate(
    CategoryUpdateRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    try {
      await _repository.updateCategory(event.category);
      emit(const CategorySuccess('Kategori berhasil diperbarui.'));
      add(CategoryLoadRequested(search: _lastSearch));
    } catch (e) {
      emit(CategoryFailure(e.toString()));
    }
  }

  /// Hapus kategori.
  Future<void> _onDelete(
    CategoryDeleteRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    try {
      await _repository.deleteCategory(event.id);
      emit(const CategorySuccess('Kategori berhasil dihapus.'));
      add(CategoryLoadRequested(search: _lastSearch));
    } catch (e) {
      emit(CategoryFailure(e.toString()));
    }
  }

  /// Muat detail kategori.
  Future<void> _onDetail(
    CategoryDetailRequested event,
    Emitter<CategoryState> emit,
  ) async {
    emit(CategoryLoading());
    try {
      final category = await _repository.getCategory(event.id);
      emit(CategoryDetailLoaded(category));
    } catch (e) {
      emit(CategoryFailure(e.toString()));
    }
  }
}
