import 'package:dio/dio.dart';
import '../constants/app_constants.dart';
import '../models/category_model.dart';
import '../services/api_service.dart';

/// Repository CRUD kategori alat camping.
class CategoryRepository {
  final ApiService _apiService;

  CategoryRepository(this._apiService);

  /// Ambil daftar kategori dengan opsi pencarian.
  Future<List<CategoryModel>> getCategories({String? search}) async {
    try {
      final response = await _apiService.get(
        ApiConstants.categories,
        queryParameters:
            search != null && search.isNotEmpty ? {'search': search} : null,
      );

      // DEBUG
      print("========================================");
      print("GET CATEGORIES");
      print("STATUS : ${response.statusCode}");
      print("BODY   : ${response.data}");
      print("========================================");

      final list = response.data['data'] as List<dynamic>;

      return list
          .map((e) => CategoryModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      print("========================================");
      print("GET CATEGORIES ERROR");
      print("STATUS : ${e.response?.statusCode}");
      print("BODY   : ${e.response?.data}");
      print("ERROR  : ${e.message}");
      print("========================================");

      throw ApiService.getErrorMessage(e);
    } catch (e) {
      print("========================================");
      print("UNKNOWN ERROR");
      print(e);
      print("========================================");

      rethrow;
    }
  }

  /// Ambil detail kategori.
  Future<CategoryModel> getCategory(int id) async {
    try {
      final response =
          await _apiService.get('${ApiConstants.categories}/$id');

      return CategoryModel.fromJson(
        response.data['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiService.getErrorMessage(e);
    }
  }

  /// Tambah kategori baru.
  Future<CategoryModel> createCategory(CategoryModel category) async {
    try {
      final response = await _apiService.post(
        ApiConstants.categories,
        data: category.toJson(),
      );

      return CategoryModel.fromJson(
        response.data['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiService.getErrorMessage(e);
    }
  }

  /// Update kategori.
  Future<CategoryModel> updateCategory(CategoryModel category) async {
    try {
      final response = await _apiService.put(
        '${ApiConstants.categories}/${category.id}',
        data: category.toJson(),
      );

      return CategoryModel.fromJson(
        response.data['data'] as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiService.getErrorMessage(e);
    }
  }

  /// Hapus kategori.
  Future<void> deleteCategory(int id) async {
    try {
      await _apiService.delete('${ApiConstants.categories}/$id');
    } on DioException catch (e) {
      throw ApiService.getErrorMessage(e);
    }
  }
}