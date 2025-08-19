// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'leave_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LeaveRequestModelImpl _$$LeaveRequestModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LeaveRequestModelImpl(
      id: (json['id'] as num).toInt(),
      leaveType: json['leave_type'] == null
          ? null
          : LeaveTypeModel.fromJson(json['leave_type'] as Map<String, dynamic>),
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String,
      totalDays: (json['total_days'] as num).toInt(),
      reason: json['reason'] as String,
      status: json['status'] as String,
      documents: (json['documents'] as List<dynamic>?)
          ?.map((e) => LeaveDocumentModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      approver: _userFromJson(json['approver'] as Map<String, dynamic>?),
      requestedAt: json['requested_at'] as String?,
      approvedAt: json['approved_at'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$$LeaveRequestModelImplToJson(
        _$LeaveRequestModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'leave_type': instance.leaveType,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'total_days': instance.totalDays,
      'reason': instance.reason,
      'status': instance.status,
      'documents': instance.documents,
      'approver': _userToJson(instance.approver),
      'requested_at': instance.requestedAt,
      'approved_at': instance.approvedAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

_$LeaveTypeModelImpl _$$LeaveTypeModelImplFromJson(Map<String, dynamic> json) =>
    _$LeaveTypeModelImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      code: json['code'] as String,
      description: json['description'] as String?,
      maxDaysPerYear: (json['max_days_per_year'] as num?)?.toInt(),
      requiresAdvanceDays: (json['requires_advance_days'] as num).toInt(),
      isActive: json['is_active'] as bool,
    );

Map<String, dynamic> _$$LeaveTypeModelImplToJson(
        _$LeaveTypeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'description': instance.description,
      'max_days_per_year': instance.maxDaysPerYear,
      'requires_advance_days': instance.requiresAdvanceDays,
      'is_active': instance.isActive,
    };

_$LeaveDocumentModelImpl _$$LeaveDocumentModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LeaveDocumentModelImpl(
      id: (json['id'] as num).toInt(),
      fileName: json['file_name'] as String,
      filePath: json['file_path'] as String,
      fileType: json['file_type'] as String,
      fileSize: (json['file_size'] as num).toInt(),
      uploadedAt: json['uploaded_at'] as String?,
    );

Map<String, dynamic> _$$LeaveDocumentModelImplToJson(
        _$LeaveDocumentModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'file_name': instance.fileName,
      'file_path': instance.filePath,
      'file_type': instance.fileType,
      'file_size': instance.fileSize,
      'uploaded_at': instance.uploadedAt,
    };

_$CreateLeaveRequestImpl _$$CreateLeaveRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$CreateLeaveRequestImpl(
      leaveTypeId: (json['leave_type_id'] as num).toInt(),
      startDate: json['start_date'] as String,
      endDate: json['end_date'] as String,
      reason: json['reason'] as String,
    );

Map<String, dynamic> _$$CreateLeaveRequestImplToJson(
        _$CreateLeaveRequestImpl instance) =>
    <String, dynamic>{
      'leave_type_id': instance.leaveTypeId,
      'start_date': instance.startDate,
      'end_date': instance.endDate,
      'reason': instance.reason,
    };

_$LeaveBalanceModelImpl _$$LeaveBalanceModelImplFromJson(
        Map<String, dynamic> json) =>
    _$LeaveBalanceModelImpl(
      leaveType:
          LeaveTypeModel.fromJson(json['leave_type'] as Map<String, dynamic>),
      maxDays: (json['max_days'] as num).toInt(),
      usedDays: (json['used_days'] as num).toInt(),
      remainingDays: (json['remaining_days'] as num).toInt(),
    );

Map<String, dynamic> _$$LeaveBalanceModelImplToJson(
        _$LeaveBalanceModelImpl instance) =>
    <String, dynamic>{
      'leave_type': instance.leaveType,
      'max_days': instance.maxDays,
      'used_days': instance.usedDays,
      'remaining_days': instance.remainingDays,
    };
