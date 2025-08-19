import 'package:freezed_annotation/freezed_annotation.dart';
import 'user_model.dart';

part 'attendance_model.freezed.dart';
part 'attendance_model.g.dart';

// Helper functions outside the class
UserModel? _userFromJson(Map<String, dynamic>? json) =>
    json == null ? null : UserModel.fromJson(json);

Map<String, dynamic>? _userToJson(UserModel? user) =>
    user?.toJson();

@freezed
class AttendanceModel with _$AttendanceModel {
  factory AttendanceModel({
    required int id,
    required String date,
    @JsonKey(name: 'check_in_time') String? checkInTime,
    @JsonKey(name: 'check_out_time') String? checkOutTime,
    @JsonKey(name: 'work_duration') String? workDuration,
    @JsonKey(name: 'attendance_type') AttendanceTypeModel? attendanceType,
    OfficeModel? office,
    @JsonKey(name: 'roll_call_location') RollCallLocationModel? rollCallLocation,
    @JsonKey(name: 'latitude_in') double? latitudeIn,
    @JsonKey(name: 'longitude_in') double? longitudeIn,
    @JsonKey(name: 'latitude_out') double? latitudeOut,
    @JsonKey(name: 'longitude_out') double? longitudeOut,
    @JsonKey(name: 'biometric_method') String? biometricMethod,
    @JsonKey(name: 'biometric_confidence_score') double? biometricConfidenceScore,
    required String status,
    String? notes,
    @JsonKey(fromJson: _userFromJson, toJson: _userToJson) UserModel? approver,
    @JsonKey(name: 'approved_at') String? approvedAt,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _AttendanceModel;

  factory AttendanceModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceModelFromJson(json);
}

@freezed
class AttendanceTypeModel with _$AttendanceTypeModel {
  factory AttendanceTypeModel({
    required int id,
    required String name,
    required String code,
    String? description,
    @JsonKey(name: 'requires_location') required bool requiresLocation,
    @JsonKey(name: 'auto_fill_time') required bool autoFillTime,
    @JsonKey(name: 'is_active') required bool isActive,
  }) = _AttendanceTypeModel;

  factory AttendanceTypeModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceTypeModelFromJson(json);
}

@freezed
class OfficeModel with _$OfficeModel {
  factory OfficeModel({
    required int id,
    required String name,
    required String address,
    required double latitude,
    required double longitude,
    required int radius,
    @JsonKey(name: 'is_active') required bool isActive,
  }) = _OfficeModel;

  factory OfficeModel.fromJson(Map<String, dynamic> json) =>
      _$OfficeModelFromJson(json);
}

@freezed
class RollCallLocationModel with _$RollCallLocationModel {
  factory RollCallLocationModel({
    required int id,
    required String name,
    required String description,
    @JsonKey(name: 'office_id') required int officeId,
    @JsonKey(name: 'is_active') required bool isActive,
  }) = _RollCallLocationModel;

  factory RollCallLocationModel.fromJson(Map<String, dynamic> json) =>
      _$RollCallLocationModelFromJson(json);
}

@freezed
class CheckInRequest with _$CheckInRequest {
  factory CheckInRequest({
    @JsonKey(name: 'attendance_type_id') required int attendanceTypeId,
    required double latitude,
    required double longitude,
    @JsonKey(name: 'office_id') int? officeId,
    @JsonKey(name: 'roll_call_location_id') int? rollCallLocationId,
    @JsonKey(name: 'biometric_method') String? biometricMethod,
    @JsonKey(name: 'biometric_confidence_score') double? biometricConfidenceScore,
    String? notes,
  }) = _CheckInRequest;

  factory CheckInRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckInRequestFromJson(json);
}

@freezed
class CheckOutRequest with _$CheckOutRequest {
  factory CheckOutRequest({
    required double latitude,
    required double longitude,
    String? notes,
  }) = _CheckOutRequest;

  factory CheckOutRequest.fromJson(Map<String, dynamic> json) =>
      _$CheckOutRequestFromJson(json);
}
