import 'package:dartz/dartz.dart';

import '../../entities/user.dart';
import '../../repositories/auth_repository.dart';
import '../../../core/errors/failures.dart';

class RegisterUseCase {
  final AuthRepository repository;

  RegisterUseCase(this.repository);

  Future<Either<Failure, AuthResult>> call({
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
    // Validasi input
    final validation = _validateInput(
      name: name,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
      employeeId: employeeId,
    );

    if (validation != null) {
      return Left(validation);
    }

    return await repository.register(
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
  }

  ValidationFailure? _validateInput({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String employeeId,
  }) {
    if (name.isEmpty) {
      return const ValidationFailure(message: 'Nama tidak boleh kosong');
    }

    if (email.isEmpty) {
      return const ValidationFailure(message: 'Email tidak boleh kosong');
    }

    if (!_isValidEmail(email)) {
      return const ValidationFailure(message: 'Format email tidak valid');
    }

    if (password.isEmpty) {
      return const ValidationFailure(message: 'Password tidak boleh kosong');
    }

    if (password.length < 8) {
      return const ValidationFailure(message: 'Password minimal 8 karakter');
    }

    if (password != passwordConfirmation) {
      return const ValidationFailure(message: 'Konfirmasi password tidak sesuai');
    }

    if (employeeId.isEmpty) {
      return const ValidationFailure(message: 'ID Karyawan tidak boleh kosong');
    }

    return null;
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }
}
