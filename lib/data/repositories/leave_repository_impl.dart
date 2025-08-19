import 'package:dartz/dartz.dart';

import '../../domain/entities/leave_request.dart';
import '../../domain/entities/paginated_data.dart';
import '../../domain/repositories/leave_repository.dart';
import '../../core/errors/failures.dart';
import '../../core/network/network_info.dart';
import '../datasources/remote/leave_remote_data_source.dart';
import '../models/leave_request_model.dart';
import '../models/api_response_model.dart';

class LeaveRepositoryImpl implements LeaveRepository {
  final LeaveRemoteDataSourceInterface remoteDataSource;
  final NetworkInfo networkInfo;

  LeaveRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, PaginatedData<LeaveRequest>>> getLeaveRequests({
    int perPage = 15,
    int page = 1,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getLeaveRequests(perPage, page);
        return Right(PaginatedData<LeaveRequest>(
          data: result.data.map(_leaveRequestModelToEntity).toList(),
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
  Future<Either<Failure, LeaveRequest>> createLeaveRequest(
    CreateLeaveRequestParams params,
  ) async {
    if (await networkInfo.isConnected) {
      try {
        final request = CreateLeaveRequest(
          leaveTypeId: params.leaveTypeId,
          startDate: params.startDate,
          endDate: params.endDate,
          reason: params.reason,
        );
        
        final result = await remoteDataSource.createLeaveRequest(request);
        return Right(_leaveRequestModelToEntity(result));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, LeaveRequest>> getLeaveRequest(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getLeaveRequest(id);
        return Right(_leaveRequestModelToEntity(result));
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, void>> cancelLeaveRequest(int id) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.cancelLeaveRequest(id);
        return const Right(null);
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, List<LeaveType>>> getLeaveTypes() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getLeaveTypes();
        return Right(result.map(_leaveTypeModelToEntity).toList());
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  @override
  Future<Either<Failure, List<LeaveBalance>>> getLeaveBalance() async {
    if (await networkInfo.isConnected) {
      try {
        final result = await remoteDataSource.getLeaveBalance();
        return Right(result.map(_leaveBalanceModelToEntity).toList());
      } catch (e) {
        return Left(ServerFailure(message: e.toString()));
      }
    } else {
      return const Left(NetworkFailure(message: 'Tidak ada koneksi internet'));
    }
  }

  /// Konversi LeaveRequestModel ke LeaveRequest Entity
  LeaveRequest _leaveRequestModelToEntity(LeaveRequestModel model) {
    return LeaveRequest(
      id: model.id,
      leaveType: model.leaveType != null 
          ? _leaveTypeModelToEntity(model.leaveType!)
          : null,
      startDate: model.startDate,
      endDate: model.endDate,
      totalDays: model.totalDays,
      reason: model.reason,
      status: model.status,
      documents: model.documents?.map(_leaveDocumentModelToEntity).toList() ?? [],
      requestedAt: model.requestedAt,
      approvedAt: model.approvedAt,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  LeaveType _leaveTypeModelToEntity(LeaveTypeModel model) {
    return LeaveType(
      id: model.id,
      name: model.name,
      code: model.code,
      description: model.description,
      maxDaysPerYear: model.maxDaysPerYear,
      requiresAdvanceDays: model.requiresAdvanceDays,
      isActive: model.isActive,
    );
  }

  LeaveDocument _leaveDocumentModelToEntity(LeaveDocumentModel model) {
    return LeaveDocument(
      id: model.id,
      fileName: model.fileName,
      filePath: model.filePath,
      fileType: model.fileType,
      fileSize: model.fileSize,
      uploadedAt: model.uploadedAt,
    );
  }

  LeaveBalance _leaveBalanceModelToEntity(LeaveBalanceModel model) {
    return LeaveBalance(
      leaveType: _leaveTypeModelToEntity(model.leaveType),
      maxDays: model.maxDays,
      usedDays: model.usedDays,
      remainingDays: model.remainingDays,
    );
  }
}
