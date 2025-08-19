import 'package:dartz/dartz.dart';

import '../../domain/entities/attendance.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../../core/errors/failures.dart';
import '../../core/network/network_info.dart';
import '../datasources/remote/attendance_remote_data_source.dart';
import '../models/attendance_model.dart';
import '../models/api_response_model.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  final AttendanceRemoteDataSourceInterface remoteDataSource;
  final NetworkInfo networkInfo;

  AttendanceRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, Attendance?>> getTodayAttendance() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getTodayAttendance();
        return Right(result != null ? _attendanceModelToEntity(result) : null);
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, PaginatedData<Attendance>>> getAttendanceHistory({
    int perPage = 15,
    int page = 1,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getAttendanceHistory(perPage, page);
        return Right(PaginatedData<Attendance>(
          data: result.data.map(_attendanceModelToEntity).toList(),
          currentPage: result.currentPage,
          lastPage: result.lastPage,
          perPage: result.perPage,
          total: result.total,
        ));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, Attendance>> checkIn(CheckInParams params) async {
    if (await networkInfo.isConnected) {
      try {
        final request = CheckInRequest(
          attendanceTypeId: params.attendanceTypeId,
          latitude: params.latitude,
          longitude: params.longitude,
          officeId: params.officeId,
          rollCallLocationId: params.rollCallLocationId,
          biometricMethod: params.biometricMethod,
          biometricConfidenceScore: params.biometricConfidenceScore,
          notes: params.notes,
        );
        
        final result = await remoteDataSource.checkIn(request);
        return Right(_attendanceModelToEntity(result));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, Attendance>> checkOut(CheckOutParams params) async {
    if (await networkInfo.isConnected) {
      try {
        final request = CheckOutRequest(
          latitude: params.latitude,
          longitude: params.longitude,
          notes: params.notes,
        );
        
        final result = await remoteDataSource.checkOut(request);
        return Right(_attendanceModelToEntity(result));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, List<AttendanceType>>> getAttendanceTypes() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getAttendanceTypes();
        return Right(result.map(_attendanceTypeModelToEntity).toList());
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, List<Office>>> getOffices() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getOffices();
        return Right(result.map(_officeModelToEntity).toList());
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, List<RollCallLocation>>> getRollCallLocations({
    int? officeId,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getRollCallLocations(officeId);
        return Right(result.map(_rollCallLocationModelToEntity).toList());
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  /// Konversi AttendanceModel ke Attendance Entity
  Attendance _attendanceModelToEntity(AttendanceModel model) {
    return Attendance(
      id: model.id,
      date: model.date,
      checkInTime: model.checkInTime,
      checkOutTime: model.checkOutTime,
      workDuration: model.workDuration,
      attendanceType: model.attendanceType != null 
          ? _attendanceTypeModelToEntity(model.attendanceType!)
          : null,
      office: model.office != null 
          ? _officeModelToEntity(model.office!)
          : null,
      rollCallLocation: model.rollCallLocation != null 
          ? _rollCallLocationModelToEntity(model.rollCallLocation!)
          : null,
      latitudeIn: model.latitudeIn,
      longitudeIn: model.longitudeIn,
      latitudeOut: model.latitudeOut,
      longitudeOut: model.longitudeOut,
      biometricMethod: model.biometricMethod,
      biometricConfidenceScore: model.biometricConfidenceScore,
      status: model.status,
      notes: model.notes,
      approvedAt: model.approvedAt,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  AttendanceType _attendanceTypeModelToEntity(AttendanceTypeModel model) {
    return AttendanceType(
      id: model.id,
      name: model.name,
      code: model.code,
      description: model.description,
      requiresLocation: model.requiresLocation,
      autoFillTime: model.autoFillTime,
      isActive: model.isActive,
    );
  }

  Office _officeModelToEntity(OfficeModel model) {
    return Office(
      id: model.id,
      name: model.name,
      address: model.address,
      latitude: model.latitude,
      longitude: model.longitude,
      radius: model.radius,
      isActive: model.isActive,
    );
  }

  RollCallLocation _rollCallLocationModelToEntity(RollCallLocationModel model) {
    return RollCallLocation(
      id: model.id,
      name: model.name,
      description: model.description,
      officeId: model.officeId,
      isActive: model.isActive,
    );
  }
}
