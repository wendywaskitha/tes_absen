import 'package:dartz/dartz.dart';

import '../../entities/attendance.dart';
import '../../repositories/attendance_repository.dart';
import '../../../core/errors/failures.dart';

class CheckOutUseCase {
  final AttendanceRepository repository;

  CheckOutUseCase(this.repository);

  Future<Either<Failure, Attendance>> call({
    required double latitude,
    required double longitude,
    String? notes,
  }) async {
    // Validasi input
    final validation = await _validateInput(latitude, longitude);

    if (validation != null) {
      return Left(validation);
    }

    final params = CheckOutParams(
      latitude: latitude,
      longitude: longitude,
      notes: notes,
    );

    return await repository.checkOut(params);
  }

  Future<ValidationFailure?> _validateInput(double latitude, double longitude) async {
    if (latitude == 0.0 || longitude == 0.0) {
      return const ValidationFailure(message: 'Lokasi tidak valid');
    }

    // Cek apakah sudah check-in hari ini
    final todayAttendance = await repository.getTodayAttendance();
    return todayAttendance.fold(
      (failure) => const ValidationFailure(message: 'Gagal memvalidasi attendance hari ini'),
      (attendance) {
        if (attendance == null || !attendance.hasCheckedIn) {
          return const ValidationFailure(message: 'Anda belum melakukan check-in hari ini');
        }
        
        if (attendance.hasCheckedOut) {
          return const ValidationFailure(message: 'Anda sudah melakukan check-out hari ini');
        }
        
        return null;
      },
    );
  }
}
