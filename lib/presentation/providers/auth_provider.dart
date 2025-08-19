import 'package:flutter/foundation.dart';

import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/auth/login_usecase.dart';
import '../../domain/usecases/auth/register_usecase.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthProvider with ChangeNotifier {
  final AuthRepository _repository;
  late final LoginUseCase _loginUseCase;
  late final RegisterUseCase _registerUseCase;

  AuthProvider(this._repository) {
    _loginUseCase = LoginUseCase(_repository);
    _registerUseCase = RegisterUseCase(_repository);
    _checkAuthStatus();
  }

  AuthStatus _status = AuthStatus.initial;
  User? _user;
  String? _errorMessage;
  bool _isLoading = false;

  // Getters
  AuthStatus get status => _status;
  User? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  /// Cek status autentikasi saat startup
  Future<void> _checkAuthStatus() async {
    _setLoading(true);

    final isLoggedIn = await _repository.isLoggedIn();
    if (isLoggedIn) {
      final result = await _repository.getProfile();
      result.fold(
        (failure) {
          _setStatus(AuthStatus.unauthenticated);
          _setError(failure.message);
        },
        (user) {
          _setUser(user);
          _setStatus(AuthStatus.authenticated);
        },
      );
    } else {
      _setStatus(AuthStatus.unauthenticated);
    }

    _setLoading(false);
  }

  /// Login dengan email dan password
  Future<bool> login({required String email, required String password}) async {
    _setLoading(true);
    _clearError();

    final result = await _repository.login(email: email, password: password);

    return result.fold(
      (failure) {
        print('=== LOGIN FAILED ===');
        print('Error: ${failure.message}');
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (authResult) {
        print('=== LOGIN SUCCESS IN PROVIDER ===');
        print('User: ${authResult.user.name}');
        print('Token: ${authResult.accessToken}');

        _user = authResult.user;
        _setStatus(AuthStatus.authenticated); // ✅ CRUCIAL!
        _setLoading(false);

        return true; // ✅ CRUCIAL!
      },
    );
  }

  /// Register akun baru
  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String employeeId,
    String? phone,
    String? position,
    String? department,
    String? hireDate,
  }) async {
    _setLoading(true);
    _clearError();

    final result = await _registerUseCase.call(
      name: name,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
      employeeId: employeeId,
      phone: phone,
      position: position,
      department: department,
      hireDate: hireDate,
    );

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setStatus(AuthStatus.error);
        _setLoading(false);
        return false;
      },
      (authResult) {
        _setUser(authResult.user);
        _setStatus(AuthStatus.authenticated);
        _setLoading(false);
        return true;
      },
    );
  }

  /// Logout dari akun
  Future<void> logout() async {
    _setLoading(true);

    await _repository.logout();

    _setUser(null);
    _setStatus(AuthStatus.unauthenticated);
    _setLoading(false);
  }

  /// Update profile user
  Future<bool> updateProfile({required String name, String? phone}) async {
    _setLoading(true);
    _clearError();

    final result = await _repository.updateProfile(name: name, phone: phone);

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (user) {
        _setUser(user);
        _setLoading(false);
        return true;
      },
    );
  }

  /// Ganti password
  Future<bool> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    _setLoading(true);
    _clearError();

    final result = await _repository.changePassword(
      currentPassword: currentPassword,
      newPassword: newPassword,
    );

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (success) {
        // Setelah ganti password, user harus login ulang
        _setUser(null);
        _setStatus(AuthStatus.unauthenticated);
        _setLoading(false);
        return true;
      },
    );
  }

  // Helper methods
  void _setStatus(AuthStatus status) {
    _status = status;
    notifyListeners();
  }

  void _setUser(User? user) {
    _user = user;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  /// Clear error message
  void clearError() {
    _clearError();
  }
}
