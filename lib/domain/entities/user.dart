class User {
  final int id;
  final String name;
  final String email;
  final String employeeId;
  final String? phone;
  final String? position;
  final String? department;
  final String? hireDate;
  final bool isActive;
  final String? avatarUrl;
  final List<Role> roles;
  final WorkSchedule? workSchedule;
  final String? createdAt;
  final String? updatedAt;

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.employeeId,
    this.phone,
    this.position,
    this.department,
    this.hireDate,
    required this.isActive,
    this.avatarUrl,
    this.roles = const [],
    this.workSchedule,
    this.createdAt,
    this.updatedAt,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}

class Role {
  final int id;
  final String name;
  final String? description;

  const Role({
    required this.id,
    required this.name,
    this.description,
  });
}

class WorkSchedule {
  final int id;
  final String name;
  final List<WorkScheduleDay> workScheduleDays;

  const WorkSchedule({
    required this.id,
    required this.name,
    this.workScheduleDays = const [],
  });
}

class WorkScheduleDay {
  final int id;
  final String day;
  final String startTime;
  final String endTime;
  final bool isOff;

  const WorkScheduleDay({
    required this.id,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.isOff,
  });
}
