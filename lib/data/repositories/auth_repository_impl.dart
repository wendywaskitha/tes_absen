import 'package:dartz/dartz.dart';

import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../core/errors/failures.dart';
import '../../core/network/network_info.dart';
import '../datasources/local/auth_local_data_source.dart';
import '../datasources/remote/auth_remote_data_source.dart';
import '../models/api_response_model.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSourceInterface localDataSource;
  final AuthRemoteDataSourceInterface remoteDataSource;
  final NetworkInfo networkInfo;

  AuthRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, AuthResult>> login({
    required String email,
    required String password,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.login(
          LoginRequest(email: email, password: password),
        );
        
        // Simpan token dan user data ke local storage
        await localDataSource.saveToken(result.accessToken);
        await localDataSource.saveUser(result.user);
        
        return Right(AuthResult(
          accessToken: result.accessToken,
          tokenType: result.tokenType,
          user: _userModelToEntity(result.user),
        ));
      } catch (e) {
        return Left(AuthFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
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
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.register(
          RegisterRequest(
            name: name,
            email: email,
            password: password,
            passwordConfirmation: passwordConfirmation,
            employeeId: employeeId,
            phone: phone,
            position: position,
            department: department,
            hireDate: hireDate,
          ),
        );
        
        // Simpan token dan user data ke local storage
        await localDataSource.saveToken(result.accessToken);
        await localDataSource.saveUser(result.user);
        
        return Right(AuthResult(
          accessToken: result.accessToken,
          tokenType: result.tokenType,
          user: _userModelToEntity(result.user),
        ));
      } catch (e) {
        return Left(AuthFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.logout();
        await localDataSource.clearAll();
        return const Right(null);
      } catch (e) {
        // Tetap hapus data local meskipun request ke server gagal
        await localDataSource.clearAll();
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      // Jika tidak ada internet, tetap hapus data local
      await localDataSource.clearAll();
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, void>> logoutAll() async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.logoutAll();
        await localDataSource.clearAll();
        return const Right(null);
      } catch (e) {
        // Tetap hapus data local meskipun request ke server gagal
        await localDataSource.clearAll();
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      // Jika tidak ada internet, tetap hapus data local
      await localDataSource.clearAll();
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, User>> getProfile() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getProfile();
        await localDataSource.saveUser(result);
        return Right(_userModelToEntity(result));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, User>> updateProfile({
    required String name,
    String? phone,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.updateProfile(name, phone);
        await localDataSource.saveUser(result);
        return Right(_userModelToEntity(result));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.changePassword(currentPassword, newPassword);
        // Hapus token local karena server akan revoke semua token
        await localDataSource.removeToken();
        return const Right(null);
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      final token = await localDataSource.getToken();
      return token != null && token.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<String?> getToken() async {
    try {
      return await localDataSource.getToken();
    } catch (e) {
      return null;
    }
  }

  @override
  Future<Either<Failure, void>> clearLocalData() async {
    try {
      await localDataSource.clearAll();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  /// Konversi UserModel ke User Entity
  User _userModelToEntity(UserModel model) {
    return User(
      id: model.id,
      name: model.name,
      email: model.email,
      employeeId: model.employeeId,
      phone: model.phone,
      position: model.position,
      department: model.department,
      hireDate: model.hireDate,
      isActive: model.isActive,
      avatarUrl: model.avatarUrl,
      roles: model.roles?.map(_roleModelToEntity).toList() ?? [],
      workSchedule: model.workSchedule != null 
          ? _workScheduleModelToEntity(model.workSchedule!)
          : null,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  Role _roleModelToEntity(RoleModel model) {
    return Role(
      id: model.id,
      name: model.name,
      description: model.description,
    );
  }

  WorkSchedule _workScheduleModelToEntity(WorkScheduleModel model) {
    return WorkSchedule(
      id: model.id,
      name: model.name,
      workScheduleDays: model.workScheduleDays
          ?.map(_workScheduleDayModelToEntity)
          .toList() ?? [],
    );
  }

  WorkScheduleDay _workScheduleDayModelToEntity(WorkScheduleDayModel model) {
    return WorkScheduleDay(
      id: model.id,
      day: model.day,
      startTime: model.startTime,
      endTime: model.endTime,
      isOff: model.isOff,
    );
  }
}
