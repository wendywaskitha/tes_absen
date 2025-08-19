import 'package:dartz/dartz.dart';

import '../../entities/user.dart';
import '../../repositories/auth_repository.dart';
import '../../../core/errors/failures.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Either<Failure, AuthResult>> call({
    required String email,
    required String password,
  }) async {
    // Validasi input
    if (email.isEmpty) {
      return const Left(ValidationFailure(message: 'Email tidak boleh kosong'));
    }
    
    if (password.isEmpty) {
      return const Left(ValidationFailure(message: 'Password tidak boleh kosong'));
    }

    // Validasi format email sederhana
    if (!_isValidEmail(email)) {
      return const Left(ValidationFailure(message: 'Format email tidak valid'));
    }

    if (password.length < 6) {
      return const Left(ValidationFailure(message: 'Password minimal 6 karakter'));
    }

    return await repository.login(email: email, password: password);
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}
