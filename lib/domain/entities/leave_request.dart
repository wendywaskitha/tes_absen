import 'user.dart';

class LeaveRequest {
  final int id;
  final LeaveType? leaveType;
  final String startDate;
  final String endDate;
  final int totalDays;
  final String reason;
  final String status;
  final List<LeaveDocument> documents;
  final User? approver;
  final String? requestedAt;
  final String? approvedAt;
  final String? createdAt;
  final String? updatedAt;

  const LeaveRequest({
    required this.id,
    this.leaveType,
    required this.startDate,
    required this.endDate,
    required this.totalDays,
    required this.reason,
    required this.status,
    this.documents = const [],
    this.approver,
    this.requestedAt,
    this.approvedAt,
    this.createdAt,
    this.updatedAt,
  });

  /// Cek apakah masih bisa dibatalkan (status pending)
  bool get canBeCancelled => status.toLowerCase() == 'pending';

  /// Cek apakah sudah disetujui
  bool get isApproved => status.toLowerCase() == 'approved';

  /// Cek apakah ditolak
  bool get isRejected => status.toLowerCase() == 'rejected';

  /// Cek apakah dalam status pending
  bool get isPending => status.toLowerCase() == 'pending';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LeaveRequest && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class LeaveType {
  final int id;
  final String name;
  final String code;
  final String? description;
  final int? maxDaysPerYear;
  final int requiresAdvanceDays;
  final bool isActive;

  const LeaveType({
    required this.id,
    required this.name,
    required this.code,
    this.description,
    this.maxDaysPerYear,
    required this.requiresAdvanceDays,
    required this.isActive,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LeaveType && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class LeaveDocument {
  final int id;
  final String fileName;
  final String filePath;
  final String fileType;
  final int fileSize;
  final String? uploadedAt;

  const LeaveDocument({
    required this.id,
    required this.fileName,
    required this.filePath,
    required this.fileType,
    required this.fileSize,
    this.uploadedAt,
  });

  /// Get ukuran file dalam format yang mudah dibaca
  String get formattedSize {
    if (fileSize < 1024) {
      return '${fileSize}B';
    } else if (fileSize < 1024 * 1024) {
      return '${(fileSize / 1024).toStringAsFixed(1)}KB';
    } else {
      return '${(fileSize / (1024 * 1024)).toStringAsFixed(1)}MB';
    }
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LeaveDocument && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class CreateLeaveRequestParams {
  final int leaveTypeId;
  final String startDate;
  final String endDate;
  final String reason;

  const CreateLeaveRequestParams({
    required this.leaveTypeId,
    required this.startDate,
    required this.endDate,
    required this.reason,
  });
}

class LeaveBalance {
  final LeaveType leaveType;
  final int maxDays;
  final int usedDays;
  final int remainingDays;

  const LeaveBalance({
    required this.leaveType,
    required this.maxDays,
    required this.usedDays,
    required this.remainingDays,
  });

  /// Persentase cuti yang telah digunakan
  double get usagePercentage {
    if (maxDays == 0) return 0.0;
    return (usedDays / maxDays) * 100;
  }

  /// Cek apakah hampir habis (di atas 80% usage)
  bool get isAlmostExhausted => usagePercentage > 80;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is LeaveBalance && other.leaveType.id == leaveType.id;
  }

  @override
  int get hashCode => leaveType.id.hashCode;
}
