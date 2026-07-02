import 'package:dio/dio.dart';
import '../constants/app_constants.dart';
import '../models/dashboard_model.dart';
import '../services/api_service.dart';

/// Repository data dashboard.
class DashboardRepository {
  final ApiService _apiService;

  DashboardRepository(this._apiService);

  /// Ambil statistik dan alat terbaru dashboard.
  Future<DashboardModel> getDashboard() async {
    try {
      final response = await _apiService.get(ApiConstants.dashboard);
      return DashboardModel.fromJson(response.data['data'] as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiService.getErrorMessage(e);
    }
  }
}
