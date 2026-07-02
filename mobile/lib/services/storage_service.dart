import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';
import '../models/user_model.dart';

/// Service penyimpanan lokal menggunakan SharedPreferences.
class StorageService {
  final SharedPreferences _prefs;

  StorageService(this._prefs);

  /// Simpan JWT token.
  Future<void> saveToken(String token) async {
    await _prefs.setString(StorageKeys.token, token);
  }

  /// Ambil JWT token.
  String? getToken() => _prefs.getString(StorageKeys.token);

  /// Hapus JWT token.
  Future<void> removeToken() async {
    await _prefs.remove(StorageKeys.token);
  }

  /// Simpan data user.
  Future<void> saveUser(UserModel user) async {
    await _prefs.setString(StorageKeys.user, jsonEncode(user.toJson()));
  }

  /// Ambil data user.
  UserModel? getUser() {
    final data = _prefs.getString(StorageKeys.user);
    if (data == null) return null;
    return UserModel.fromJson(jsonDecode(data) as Map<String, dynamic>);
  }

  /// Hapus data user.
  Future<void> removeUser() async {
    await _prefs.remove(StorageKeys.user);
  }

  /// Cek apakah user sudah login.
  bool isLoggedIn() {
    final token = getToken();
    return token != null && token.isNotEmpty;
  }

  /// Clear semua data auth.
  Future<void> clearAuth() async {
    await removeToken();
    await removeUser();
  }
}
