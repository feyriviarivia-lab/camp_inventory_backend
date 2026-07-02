import 'package:equatable/equatable.dart';
import '../../models/category_model.dart';

/// State untuk CategoryBloc.
abstract class CategoryState extends Equatable {
  const CategoryState();

  @override
  List<Object?> get props => [];
}

/// State awal kategori.
class CategoryInitial extends CategoryState {}

/// Sedang memuat kategori.
class CategoryLoading extends CategoryState {}

/// Daftar kategori berhasil dimuat.
class CategoryLoaded extends CategoryState {
  final List<CategoryModel> categories;

  const CategoryLoaded(this.categories);

  @override
  List<Object?> get props => [categories];
}

/// Detail kategori berhasil dimuat.
class CategoryDetailLoaded extends CategoryState {
  final CategoryModel category;

  const CategoryDetailLoaded(this.category);

  @override
  List<Object?> get props => [category];
}

/// Operasi kategori berhasil.
class CategorySuccess extends CategoryState {
  final String message;

  const CategorySuccess(this.message);

  @override
  List<Object?> get props => [message];
}

/// Operasi kategori gagal.
class CategoryFailure extends CategoryState {
  final String message;

  const CategoryFailure(this.message);

  @override
  List<Object?> get props => [message];
}
