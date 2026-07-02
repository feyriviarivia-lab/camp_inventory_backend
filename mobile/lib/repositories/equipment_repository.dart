import 'package:dio/dio.dart';
import '../constants/app_constants.dart';
import '../models/equipment_model.dart';
import '../services/api_service.dart';

/// Repository CRUD alat camping.
class EquipmentRepository {
  final ApiService _apiService;

  EquipmentRepository(this._apiService);

  /// Ambil daftar alat dengan opsi pencarian.
  Future<List<EquipmentModel>> getEquipments({String? search, String? status}) async {
    try {
      final params = <String, dynamic>{};
      if (search != null && search.isNotEmpty) params['search'] = search;
      if (status != null && status.isNotEmpty) params['status'] = status;

      final response = await _apiService.get(
        ApiConstants.equipments,
        queryParameters: params.isNotEmpty ? params : null,
      );
      final list = response.data['data'] as List<dynamic>;
      return list.map((e) => EquipmentModel.fromJson(e as Map<String, dynamic>)).toList();
    } on DioException catch (e) {
      throw ApiService.getErrorMessage(e);
    }
  }

  /// Ambil detail alat.
  Future<EquipmentModel> getEquipment(int id) async {
    try {
      final response = await _apiService.get('${ApiConstants.equipments}/$id');
      return EquipmentModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiService.getErrorMessage(e);
    }
  }

  /// Tambah alat baru.
  Future<EquipmentModel> createEquipment(EquipmentModel equipment) async {
    try {
      final response = await _apiService.post(
        ApiConstants.equipments,
        data: equipment.toJson(),
      );
      return EquipmentModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiService.getErrorMessage(e);
    }
  }

  /// Update alat.
  Future<EquipmentModel> updateEquipment(EquipmentModel equipment) async {
    try {
      final response = await _apiService.put(
        '${ApiConstants.equipments}/${equipment.id}',
        data: equipment.toJson(),
      );
      return EquipmentModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiService.getErrorMessage(e);
    }
  }

  /// Hapus alat.
  Future<void> deleteEquipment(int id) async {
    try {
      await _apiService.delete('${ApiConstants.equipments}/$id');
    } on DioException catch (e) {
      throw ApiService.getErrorMessage(e);
    }
  }
}
