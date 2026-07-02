import 'package:dio/dio.dart';
import '../constants/app_constants.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

/// Repository autentikasi dan profil admin.
class AuthRepository {
  final ApiService _apiService;
  final StorageService _storageService;

  AuthRepository(this._apiService, this._storageService);

  /// Login admin dengan email dan password.
  Future<UserModel> login(String email, String password) async {
    try {
      final response = await _apiService.post(
        ApiConstants.login,
        data: {'email': email, 'password': password},
      );

      final data = response.data['data'] as Map<String, dynamic>;
      final token = data['token'] as String;
      final user = UserModel.fromJson(data['user'] as Map<String, dynamic>);

      await _storageService.saveToken(token);
      await _storageService.saveUser(user);

      return user;
    } on DioException catch (e) {
      throw ApiService.getErrorMessage(e);
    }
  }

  /// Logout admin.
  Future<void> logout() async {
    try {
      await _apiService.post(ApiConstants.logout);
    } catch (_) {
      // Tetap clear local meskipun API gagal
    } finally {
      await _storageService.clearAuth();
    }
  }

  /// Ambil profil admin.
  Future<UserModel> getProfile() async {
    try {
      final response = await _apiService.get(ApiConstants.profile);
      final user = UserModel.fromJson(response.data['data'] as Map<String, dynamic>);
      await _storageService.saveUser(user);
      return user;
    } on DioException catch (e) {
      throw ApiService.getErrorMessage(e);
    }
  }

  /// Update profil admin.
  Future<UserModel> updateProfile({
    required String name,
    required String email,
    String? phone,
    String? password,
    String? passwordConfirmation,
  }) async {
    try {
      final data = <String, dynamic>{
        'name': name,
        'email': email,
        'phone': phone,
      };
      if (password != null && password.isNotEmpty) {
        data['password'] = password;
        data['password_confirmation'] = passwordConfirmation;
      }

      final response = await _apiService.put(ApiConstants.profile, data: data);
      final user = UserModel.fromJson(response.data['data'] as Map<String, dynamic>);
      await _storageService.saveUser(user);
      return user;
    } on DioException catch (e) {
      throw ApiService.getErrorMessage(e);
    }
  }

  /// Cek status login dari storage lokal.
  bool isLoggedIn() => _storageService.isLoggedIn();

  /// Ambil user dari storage lokal.
  UserModel? getCachedUser() => _storageService.getUser();
}
