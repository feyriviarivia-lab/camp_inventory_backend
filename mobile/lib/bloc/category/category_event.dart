import 'package:equatable/equatable.dart';
import '../../models/category_model.dart';

/// Event untuk CategoryBloc.
abstract class CategoryEvent extends Equatable {
  const CategoryEvent();

  @override
  List<Object?> get props => [];
}

/// Muat daftar kategori.
class CategoryLoadRequested extends CategoryEvent {
  final String? search;

  const CategoryLoadRequested({this.search});

  @override
  List<Object?> get props => [search];
}

/// Tambah kategori baru.
class CategoryCreateRequested extends CategoryEvent {
  final CategoryModel category;

  const CategoryCreateRequested(this.category);

  @override
  List<Object?> get props => [category];
}

/// Update kategori.
class CategoryUpdateRequested extends CategoryEvent {
  final CategoryModel category;

  const CategoryUpdateRequested(this.category);

  @override
  List<Object?> get props => [category];
}

/// Hapus kategori.
class CategoryDeleteRequested extends CategoryEvent {
  final int id;

  const CategoryDeleteRequested(this.id);

  @override
  List<Object?> get props => [id];
}

/// Muat detail kategori.
class CategoryDetailRequested extends CategoryEvent {
  final int id;

  const CategoryDetailRequested(this.id);

  @override
  List<Object?> get props => [id];
}
