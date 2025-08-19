import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/user_model.dart';
import '../../../core/errors/failures.dart';

abstract class AuthLocalDataSourceInterface {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> removeToken();
  Future<void> saveUser(UserModel user);
  Future<UserModel?> getUser();
  Future<void> removeUser();
  Future<void> clearAll();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSourceInterface {
  final SharedPreferences sharedPreferences;

  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'user_data';

  AuthLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<void> saveToken(String token) async {
    try {
      await sharedPreferences.setString(_tokenKey, token);
      print('[AuthLocal] Token saved: $token');
    } catch (e) {
      print('[AuthLocal] ERROR saveToken: $e');
      throw const CacheFailure(message: 'Failed to save token');
    }
  }

  @override
  Future<String?> getToken() async {
    try {
      final token = sharedPreferences.getString(_tokenKey);
      print('[AuthLocal] Token fetched: $token');
      return token;
    } catch (e) {
      print('[AuthLocal] ERROR getToken: $e');
      throw const CacheFailure(message: 'Failed to get token');
    }
  }

  @override
  Future<void> removeToken() async {
    try {
      await sharedPreferences.remove(_tokenKey);
      print('[AuthLocal] Token removed');
    } catch (e) {
      print('[AuthLocal] ERROR removeToken: $e');
      throw const CacheFailure(message: 'Failed to remove token');
    }
  }

  @override
  Future<void> saveUser(UserModel user) async {
    try {
      final userJson = jsonEncode(user.toJson());
      await sharedPreferences.setString(_userKey, userJson);
      print('[AuthLocal] User saved');
    } catch (e) {
      print('[AuthLocal] ERROR saveUser: $e');
      throw const CacheFailure(message: 'Failed to save user data');
    }
  }

  @override
  Future<UserModel?> getUser() async {
    try {
      final userString = sharedPreferences.getString(_userKey);
      if (userString != null) {
        final jsonData = jsonDecode(userString);
        return UserModel.fromJson(jsonData);
      }
      return null;
    } catch (e) {
      print('[AuthLocal] ERROR getUser: $e');
      throw const CacheFailure(message: 'Failed to get user data');
    }
  }

  @override
  Future<void> removeUser() async {
    try {
      await sharedPreferences.remove(_userKey);
      print('[AuthLocal] User removed');
    } catch (e) {
      print('[AuthLocal] ERROR removeUser: $e');
      throw const CacheFailure(message: 'Failed to remove user data');
    }
  }

  @override
  Future<void> clearAll() async {
    try {
      await Future.wait([
        removeToken(),
        removeUser(),
      ]);
      print('[AuthLocal] Local data cleared');
    } catch (e) {
      print('[AuthLocal] ERROR clearAll: $e');
      throw const CacheFailure(message: 'Failed to clear local data');
    }
  }
}
