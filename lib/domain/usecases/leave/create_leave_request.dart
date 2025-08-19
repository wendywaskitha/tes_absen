import 'package:dartz/dartz.dart';
import '../../entities/leave_request.dart';
import '../../repositories/leave_repository.dart';
import '../../../core/errors/failures.dart';

class CreateLeaveRequestUseCase {
  final LeaveRepository repository;

  CreateLeaveRequestUseCase(this.repository);

  Future<Either<Failure, LeaveRequest>> call({
    required int leaveTypeId,
    required String startDate,
    required String endDate,
    required String reason,
  }) async {
    // Validasi input
    if (reason.trim().isEmpty) {
      return const Left(ValidationFailure(message: 'Alasan cuti tidak boleh kosong'));
    }

    if (startDate.isEmpty || endDate.isEmpty) {
      return const Left(ValidationFailure(message: 'Tanggal mulai dan selesai harus diisi'));
    }

    try {
      final start = DateTime.parse(startDate);
      final end = DateTime.parse(endDate);
      
      if (end.isBefore(start)) {
        return const Left(ValidationFailure(message: 'Tanggal selesai tidak boleh lebih awal dari tanggal mulai'));
      }

      if (start.isBefore(DateTime.now().subtract(const Duration(days: 1)))) {
        return const Left(ValidationFailure(message: 'Tanggal mulai tidak boleh di masa lalu'));
      }

    } catch (e) {
      return const Left(ValidationFailure(message: 'Format tanggal tidak valid'));
    }

    final params = CreateLeaveRequestParams(
      leaveTypeId: leaveTypeId,
      startDate: startDate,
      endDate: endDate,
      reason: reason,
    );

    return await repository.createLeaveRequest(params);
  }
}
