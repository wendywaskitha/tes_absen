// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AttendanceModelImpl _$$AttendanceModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AttendanceModelImpl(
      id: (json['id'] as num).toInt(),
      date: json['date'] as String,
      checkInTime: json['check_in_time'] as String?,
      checkOutTime: json['check_out_time'] as String?,
      workDuration: json['work_duration'] as String?,
      attendanceType: json['attendance_type'] == null
          ? null
          : AttendanceTypeModel.fromJson(
              json['attendance_type'] as Map<String, dynamic>),
      office: json['office'] == null
          ? null
          : OfficeModel.fromJson(json['office'] as Map<String, dynamic>),
      rollCallLocation: json['roll_call_location'] == null
          ? null
          : RollCallLocationModel.fromJson(
              json['roll_call_location'] as Map<String, dynamic>),
      latitudeIn: (json['latitude_in'] as num?)?.toDouble(),
      longitudeIn: (json['longitude_in'] as num?)?.toDouble(),
      latitudeOut: (json['latitude_out'] as num?)?.toDouble(),
      longitudeOut: (json['longitude_out'] as num?)?.toDouble(),
      biometricMethod: json['biometric_method'] as String?,
      biometricConfidenceScore:
          (json['biometric_confidence_score'] as num?)?.toDouble(),
      status: json['status'] as String,
      notes: json['notes'] as String?,
      approver: _userFromJson(json['approver'] as Map<String, dynamic>?),
      approvedAt: json['approved_at'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$$AttendanceModelImplToJson(
        _$AttendanceModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'check_in_time': instance.checkInTime,
      'check_out_time': instance.checkOutTime,
      'work_duration': instance.workDuration,
      'attendance_type': instance.attendanceType,
      'office': instance.office,
      'roll_call_location': instance.rollCallLocation,
      'latitude_in': instance.latitudeIn,
      'longitude_in': instance.longitudeIn,
      'latitude_out': instance.latitudeOut,
      'longitude_out': instance.longitudeOut,
      'biometric_method': instance.biometricMethod,
      'biometric_confidence_score': instance.biometricConfidenceScore,
      'status': instance.status,
      'notes': instance.notes,
      'approver': _userToJson(instance.approver),
      'approved_at': instance.approvedAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

_$AttendanceTypeModelImpl _$$AttendanceTypeModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AttendanceTypeModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      code: json['code'] as String,
      description: json['description'] as String?,
      requiresLocation: json['requires_location'] as bool,
      autoFillTime: json['auto_fill_time'] as bool,
      isActive: json['is_active'] as bool,
    );

Map<String, dynamic> _$$AttendanceTypeModelImplToJson(
        _$AttendanceTypeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'description': instance.description,
      'requires_location': instance.requiresLocation,
      'auto_fill_time': instance.autoFillTime,
      'is_active': instance.isActive,
    };

_$OfficeModelImpl _$$OfficeModelImplFromJson(Map<String, dynamic> json) =>
    _$OfficeModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      address: json['address'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      radius: (json['radius'] as num).toInt(),
      isActive: json['is_active'] as bool,
    );

Map<String, dynamic> _$$OfficeModelImplToJson(_$OfficeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'radius': instance.radius,
      'is_active': instance.isActive,
    };

_$RollCallLocationModelImpl _$$RollCallLocationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$RollCallLocationModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      officeId: (json['office_id'] as num).toInt(),
      isActive: json['is_active'] as bool,
    );

Map<String, dynamic> _$$RollCallLocationModelImplToJson(
        _$RollCallLocationModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'office_id': instance.officeId,
      'is_active': instance.isActive,
    };

_$CheckInRequestImpl _$$CheckInRequestImplFromJson(Map<String, dynamic> json) =>
    _$CheckInRequestImpl(
      attendanceTypeId: (json['attendance_type_id'] as num).toInt(),
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      officeId: (json['office_id'] as num?)?.toInt(),
      rollCallLocationId: (json['roll_call_location_id'] as num?)?.toInt(),
      biometricMethod: json['biometric_method'] as String?,
      biometricConfidenceScore:
          (json['biometric_confidence_score'] as num?)?.toDouble(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$CheckInRequestImplToJson(
        _$CheckInRequestImpl instance) =>
    <String, dynamic>{
      'attendance_type_id': instance.attendanceTypeId,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'office_id': instance.officeId,
      'roll_call_location_id': instance.rollCallLocationId,
      'biometric_method': instance.biometricMethod,
      'biometric_confidence_score': instance.biometricConfidenceScore,
      'notes': instance.notes,
    };

_$CheckOutRequestImpl _$$CheckOutRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$CheckOutRequestImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$CheckOutRequestImplToJson(
        _$CheckOutRequestImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'notes': instance.notes,
    };
