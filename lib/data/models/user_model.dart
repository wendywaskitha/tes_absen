import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  factory UserModel({
    required int id,
    required String name,
    required String email,
    @JsonKey(name: 'employee_id') required String employeeId,
    String? phone,
    String? position,
    String? department,
    @JsonKey(name: 'hire_date') String? hireDate,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'avatar_url') String? avatarUrl,
    List<RoleModel>? roles,
    @JsonKey(name: 'work_schedule') WorkScheduleModel? workSchedule,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

@freezed
class RoleModel with _$RoleModel {
  factory RoleModel({
    required int id,
    required String name,
    String? description,
  }) = _RoleModel;

  factory RoleModel.fromJson(Map<String, dynamic> json) =>
      _$RoleModelFromJson(json);
}

@freezed
class WorkScheduleModel with _$WorkScheduleModel {
  factory WorkScheduleModel({
    required int id,
    required String name,
    @JsonKey(name: 'work_schedule_days') List<WorkScheduleDayModel>? workScheduleDays,
  }) = _WorkScheduleModel;

  factory WorkScheduleModel.fromJson(Map<String, dynamic> json) =>
      _$WorkScheduleModelFromJson(json);
}

@freezed
class WorkScheduleDayModel with _$WorkScheduleDayModel {
  factory WorkScheduleDayModel({
    required int id,
    required String day,
    @JsonKey(name: 'start_time') required String startTime,
    @JsonKey(name: 'end_time') required String endTime,
    @JsonKey(name: 'is_off') required bool isOff,
  }) = _WorkScheduleDayModel;

  factory WorkScheduleDayModel.fromJson(Map<String, dynamic> json) =>
      _$WorkScheduleDayModelFromJson(json);
}
