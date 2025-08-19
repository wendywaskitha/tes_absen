import 'package:freezed_annotation/freezed_annotation.dart';
import 'user_model.dart';

part 'leave_request_model.freezed.dart';
part 'leave_request_model.g.dart';

// Helper functions outside the class
UserModel? _userFromJson(Map<String, dynamic>? json) =>
    json == null ? null : UserModel.fromJson(json);

Map<String, dynamic>? _userToJson(UserModel? user) =>
    user?.toJson();

@freezed
class LeaveRequestModel with _$LeaveRequestModel {
  factory LeaveRequestModel({
    required int id,
    @JsonKey(name: 'leave_type') LeaveTypeModel? leaveType,
    @JsonKey(name: 'start_date') required String startDate,
    @JsonKey(name: 'end_date') required String endDate,
    @JsonKey(name: 'total_days') required int totalDays,
    required String reason,
    required String status,
    List<LeaveDocumentModel>? documents,
    @JsonKey(fromJson: _userFromJson, toJson: _userToJson) UserModel? approver,
    @JsonKey(name: 'requested_at') String? requestedAt,
    @JsonKey(name: 'approved_at') String? approvedAt,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _LeaveRequestModel;

  factory LeaveRequestModel.fromJson(Map<String, dynamic> json) =>
      _$LeaveRequestModelFromJson(json);
}

@freezed
class LeaveTypeModel with _$LeaveTypeModel {
  factory LeaveTypeModel({
    required int id,
    required String name,
    required String code,
    String? description,
    @JsonKey(name: 'max_days_per_year') int? maxDaysPerYear,
    @JsonKey(name: 'requires_advance_days') required int requiresAdvanceDays,
    @JsonKey(name: 'is_active') required bool isActive,
  }) = _LeaveTypeModel;

  factory LeaveTypeModel.fromJson(Map<String, dynamic> json) =>
      _$LeaveTypeModelFromJson(json);
}

@freezed
class LeaveDocumentModel with _$LeaveDocumentModel {
  factory LeaveDocumentModel({
    required int id,
    @JsonKey(name: 'file_name') required String fileName,
    @JsonKey(name: 'file_path') required String filePath,
    @JsonKey(name: 'file_type') required String fileType,
    @JsonKey(name: 'file_size') required int fileSize,
    @JsonKey(name: 'uploaded_at') String? uploadedAt,
  }) = _LeaveDocumentModel;

  factory LeaveDocumentModel.fromJson(Map<String, dynamic> json) =>
      _$LeaveDocumentModelFromJson(json);
}

@freezed
class CreateLeaveRequest with _$CreateLeaveRequest {
  factory CreateLeaveRequest({
    @JsonKey(name: 'leave_type_id') required int leaveTypeId,
    @JsonKey(name: 'start_date') required String startDate,
    @JsonKey(name: 'end_date') required String endDate,
    required String reason,
  }) = _CreateLeaveRequest;

  factory CreateLeaveRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateLeaveRequestFromJson(json);
}

@freezed
class LeaveBalanceModel with _$LeaveBalanceModel {
  factory LeaveBalanceModel({
    @JsonKey(name: 'leave_type') required LeaveTypeModel leaveType,
    @JsonKey(name: 'max_days') required int maxDays,
    @JsonKey(name: 'used_days') required int usedDays,
    @JsonKey(name: 'remaining_days') required int remainingDays,
  }) = _LeaveBalanceModel;

  factory LeaveBalanceModel.fromJson(Map<String, dynamic> json) =>
      _$LeaveBalanceModelFromJson(json);
}
