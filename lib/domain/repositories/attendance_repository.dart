import 'package:dartz/dartz.dart';

import '../entities/attendance.dart';
import '../../core/errors/failures.dart';

abstract class AttendanceRepository {
  /// Ambil data presensi hari ini
  Future<Either<Failure, Attendance?>> getTodayAttendance();

  /// Ambil riwayat presensi dengan pagination
  Future<Either<Failure, PaginatedData<Attendance>>> getAttendanceHistory({
    int perPage = 15,
    int page = 1,
  });

  /// Check-in presensi
  Future<Either<Failure, Attendance>> checkIn(CheckInParams params);

  /// Check-out presensi
  Future<Either<Failure, Attendance>> checkOut(CheckOutParams params);

  /// Ambil daftar jenis presensi yang tersedia
  Future<Either<Failure, List<AttendanceType>>> getAttendanceTypes();

  /// Ambil daftar kantor yang tersedia
  Future<Either<Failure, List<Office>>> getOffices();

  /// Ambil daftar lokasi absen berdasarkan kantor
  Future<Either<Failure, List<RollCallLocation>>> getRollCallLocations({
    int? officeId,
  });
}
