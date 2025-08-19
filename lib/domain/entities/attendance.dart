class Attendance {
  final int id;
  final String date;
  final String? checkInTime;
  final String? checkOutTime;
  final String? workDuration;
  final AttendanceType? attendanceType;
  final Office? office;
  final RollCallLocation? rollCallLocation;
  final double? latitudeIn;
  final double? longitudeIn;
  final double? latitudeOut;
  final double? longitudeOut;
  final String? biometricMethod;
  final double? biometricConfidenceScore;
  final String status;
  final String? notes;
  final User? approver;
  final String? approvedAt;
  final String? createdAt;
  final String? updatedAt;

  const Attendance({
    required this.id,
    required this.date,
    this.checkInTime,
    this.checkOutTime,
    this.workDuration,
    this.attendanceType,
    this.office,
    this.rollCallLocation,
    this.latitudeIn,
    this.longitudeIn,
    this.latitudeOut,
    this.longitudeOut,
    this.biometricMethod,
    this.biometricConfidenceScore,
    required this.status,
    this.notes,
    this.approver,
    this.approvedAt,
    this.createdAt,
    this.updatedAt,
  });

  /// Cek apakah sudah check-in
  bool get hasCheckedIn => checkInTime != null;

  /// Cek apakah sudah check-out
  bool get hasCheckedOut => checkOutTime != null;

  /// Cek apakah attendance sudah selesai
  bool get isComplete => hasCheckedIn && hasCheckedOut;

  /// Cek apakah dalam radius kantor
  bool isWithinOfficeRadius({
    required double currentLat,
    required double currentLon,
  }) {
    if (office == null) return true;
    
    // Implementasi perhitungan jarak akan ditambahkan
    return true;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Attendance && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class AttendanceType {
  final int id;
  final String name;
  final String code;
  final String? description;
  final bool requiresLocation;
  final bool autoFillTime;
  final bool isActive;

  const AttendanceType({
    required this.id,
    required this.name,
    required this.code,
    this.description,
    required this.requiresLocation,
    required this.autoFillTime,
    required this.isActive,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AttendanceType && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class Office {
  final int id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final int radius;
  final bool isActive;

  const Office({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.radius,
    required this.isActive,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Office && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class RollCallLocation {
  final int id;
  final String name;
  final String description;
  final int officeId;
  final bool isActive;

  const RollCallLocation({
    required this.id,
    required this.name,
    required this.description,
    required this.officeId,
    required this.isActive,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RollCallLocation && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class CheckInParams {
  final int attendanceTypeId;
  final double latitude;
  final double longitude;
  final int? officeId;
  final int? rollCallLocationId;
  final String? biometricMethod;
  final double? biometricConfidenceScore;
  final String? notes;

  const CheckInParams({
    required this.attendanceTypeId,
    required this.latitude,
    required this.longitude,
    this.officeId,
    this.rollCallLocationId,
    this.biometricMethod,
    this.biometricConfidenceScore,
    this.notes,
  });
}

class CheckOutParams {
  final double latitude;
  final double longitude;
  final String? notes;

  const CheckOutParams({
    required this.latitude,
    required this.longitude,
    this.notes,
  });
}

class PaginatedData<T> {
  final List<T> data;
  final int currentPage;
  final int lastPage;
  final int perPage;
  final int total;

  const PaginatedData({
    required this.data,
    required this.currentPage,
    required this.lastPage,
    required this.perPage,
    required this.total,
  });

  /// Cek apakah ada halaman berikutnya
  bool get hasNextPage => currentPage < lastPage;

  /// Cek apakah ada halaman sebelumnya
  bool get hasPreviousPage => currentPage > 1;
}

class User {
  final int id;
  final String name;
  final String email;

  const User({
    required this.id,
    required this.name,
    required this.email,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
