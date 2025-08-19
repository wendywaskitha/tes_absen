import 'package:dartz/dartz.dart';

import '../../entities/attendance.dart';
import '../../repositories/attendance_repository.dart';
import '../../../core/errors/failures.dart';
import '../../../core/utils/location_utils.dart';

class CheckInUseCase {
  final AttendanceRepository repository;

  CheckInUseCase(this.repository);

  Future<Either<Failure, Attendance>> call({
    required int attendanceTypeId,
    required double latitude,
    required double longitude,
    int? officeId,
    int? rollCallLocationId,
    String? biometricMethod,
    double? biometricConfidenceScore,
    String? notes,
    Office? selectedOffice,
  }) async {
    // Validasi input
    final validation = await _validateInput(
      attendanceTypeId: attendanceTypeId,
      latitude: latitude,
      longitude: longitude,
      officeId: officeId,
      selectedOffice: selectedOffice,
    );

    if (validation != null) {
      return Left(validation);
    }

    // Validasi radius kantor jika ada
    if (selectedOffice != null && officeId != null) {
      final distance = LocationUtils.calculateDistance(
        lat1: latitude,
        lon1: longitude,
        lat2: selectedOffice.latitude,
        lon2: selectedOffice.longitude,
      );

      if (distance > selectedOffice.radius) {
        return Left(ValidationFailure(
          message: 'Anda berada di luar radius kantor (${distance.toStringAsFixed(0)}m dari ${selectedOffice.radius}m yang diizinkan)',
        ));
      }
    }

    final params = CheckInParams(
      attendanceTypeId: attendanceTypeId,
      latitude: latitude,
      longitude: longitude,
      officeId: officeId,
      rollCallLocationId: rollCallLocationId,
      biometricMethod: biometricMethod,
      biometricConfidenceScore: biometricConfidenceScore,
      notes: notes,
    );

    return await repository.checkIn(params);
  }

  Future<ValidationFailure?> _validateInput({
    required int attendanceTypeId,
    required double latitude,
    required double longitude,
    int? officeId,
    Office? selectedOffice,
  }) async {
    if (attendanceTypeId <= 0) {
      return const ValidationFailure(message: 'Jenis presensi harus dipilih');
    }

    if (latitude == 0.0 || longitude == 0.0) {
      return const ValidationFailure(message: 'Lokasi tidak valid');
    }

    // Cek apakah sudah check-in hari ini
    final todayAttendance = await repository.getTodayAttendance();
    return todayAttendance.fold(
      (failure) => null, // Abaikan error saat cek attendance hari ini
      (attendance) {
        if (attendance != null && attendance.hasCheckedIn) {
          return const ValidationFailure(message: 'Anda sudah melakukan check-in hari ini');
        }
        return null;
      },
    );
  }
}
