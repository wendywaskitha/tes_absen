// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      email: json['email'] as String,
      employeeId: json['employee_id'] as String,
      phone: json['phone'] as String?,
      position: json['position'] as String?,
      department: json['department'] as String?,
      hireDate: json['hire_date'] as String?,
      isActive: json['is_active'] as bool,
      avatarUrl: json['avatar_url'] as String?,
      roles: (json['roles'] as List<dynamic>?)
          ?.map((e) => RoleModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      workSchedule: json['work_schedule'] == null
          ? null
          : WorkScheduleModel.fromJson(
              json['work_schedule'] as Map<String, dynamic>),
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'employee_id': instance.employeeId,
      'phone': instance.phone,
      'position': instance.position,
      'department': instance.department,
      'hire_date': instance.hireDate,
      'is_active': instance.isActive,
      'avatar_url': instance.avatarUrl,
      'roles': instance.roles,
      'work_schedule': instance.workSchedule,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

_$RoleModelImpl _$$RoleModelImplFromJson(Map<String, dynamic> json) =>
    _$RoleModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$RoleModelImplToJson(_$RoleModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
    };

_$WorkScheduleModelImpl _$$WorkScheduleModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkScheduleModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      workScheduleDays: (json['work_schedule_days'] as List<dynamic>?)
          ?.map((e) => WorkScheduleDayModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$WorkScheduleModelImplToJson(
        _$WorkScheduleModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'work_schedule_days': instance.workScheduleDays,
    };

_$WorkScheduleDayModelImpl _$$WorkScheduleDayModelImplFromJson(
        Map<String, dynamic> json) =>
    _$WorkScheduleDayModelImpl(
      id: (json['id'] as num).toInt(),
      day: json['day'] as String,
      startTime: json['start_time'] as String,
      endTime: json['end_time'] as String,
      isOff: json['is_off'] as bool,
    );

Map<String, dynamic> _$$WorkScheduleDayModelImplToJson(
        _$WorkScheduleDayModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'day': instance.day,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
      'is_off': instance.isOff,
    };
