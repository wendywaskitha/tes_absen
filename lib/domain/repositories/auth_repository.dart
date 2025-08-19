import 'package:dartz/dartz.dart';

import '../entities/user.dart';
import '../../core/errors/failures.dart';

abstract class AuthRepository {
  /// Login dengan email dan password
  Future<Either<Failure, AuthResult>> login({
    required String email,
    required String password,
  });

  /// Register akun baru
  Future<Either<Failure, AuthResult>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String employeeId,
    String? phone,
    String? position,
    String? department,
    String? hireDate,
  });

  /// Logout dari perangkat saat ini
  Future<Either<Failure, void>> logout();

  /// Logout dari semua perangkat
  Future<Either<Failure, void>> logoutAll();

  /// Ambil profile user yang sedang login
  Future<Either<Failure, User>> getProfile();

  /// Update profile user
  Future<Either<Failure, User>> updateProfile({
    required String name,
    String? phone,
  });

  /// Ganti password
  Future<Either<Failure, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  /// Cek apakah user sudah login (ada token tersimpan)
  Future<bool> isLoggedIn();

  /// Ambil token yang tersimpan
  Future<String?> getToken();

  /// Hapus data login local
  Future<Either<Failure, void>> clearLocalData();
}

class AuthResult {
  final String accessToken;
  final String tokenType;
  final User user;

  const AuthResult({
    required this.accessToken,
    required this.tokenType,
    required this.user,
  });
}
