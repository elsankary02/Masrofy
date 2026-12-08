import 'dart:convert';

import '../../../../core/services/shared_preferences.dart';
import '../user_model.dart';

abstract class AuthLocalDataSource {
  bool isLoggedIn();
  UserModel? getSavedUser();
  Future<UserModel> saveLocalUser(UserModel user);
  Future<void> clearSession();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  static const _userKey = 'masrofy_local_user';
  static const _isLoggedInKey = 'masrofy_is_logged_in';

  @override
  bool isLoggedIn() {
    return SPService.getBool(_isLoggedInKey) ?? false;
  }

  @override
  UserModel? getSavedUser() {
    final raw = SPService.getString(_userKey);
    if (raw == null || raw.trim().isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return UserModel.fromMap(decoded);
      }
      if (decoded is Map) {
        return UserModel.fromMap(Map<String, dynamic>.from(decoded));
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<UserModel> saveLocalUser(UserModel user) async {
    await SPService.setString(_userKey, jsonEncode(user.toMap()));
    await SPService.setBool(_isLoggedInKey, true);
    return user;
  }

  @override
  Future<void> clearSession() async {
    await SPService.setBool(_isLoggedInKey, false);
    await SPService.remove(_userKey);
  }
}
