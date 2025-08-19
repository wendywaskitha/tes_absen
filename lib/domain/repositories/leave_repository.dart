import 'package:dartz/dartz.dart';

import '../entities/leave_request.dart';
import '../entities/paginated_data.dart';
import '../../core/errors/failures.dart';

abstract class LeaveRepository {
  /// Ambil daftar permohonan cuti dengan pagination
  Future<Either<Failure, PaginatedData<LeaveRequest>>> getLeaveRequests({
    int perPage = 15,
    int page = 1,
  });

  /// Buat permohonan cuti baru
  Future<Either<Failure, LeaveRequest>> createLeaveRequest(CreateLeaveRequestParams params);

  /// Ambil detail permohonan cuti berdasarkan ID
  Future<Either<Failure, LeaveRequest>> getLeaveRequest(int id);

  /// Batalkan permohonan cuti (hanya yang berstatus pending)
  Future<Either<Failure, void>> cancelLeaveRequest(int id);

  /// Ambil daftar jenis cuti yang tersedia
  Future<Either<Failure, List<LeaveType>>> getLeaveTypes();

  /// Ambil saldo cuti tahun berjalan
  Future<Either<Failure, List<LeaveBalance>>> getLeaveBalance();
}
