// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attendance_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AttendanceModel _$AttendanceModelFromJson(Map<String, dynamic> json) {
  return _AttendanceModel.fromJson(json);
}

/// @nodoc
mixin _$AttendanceModel {
  int get id => throw _privateConstructorUsedError;
  String get date => throw _privateConstructorUsedError;
  @JsonKey(name: 'check_in_time')
  String? get checkInTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'check_out_time')
  String? get checkOutTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'work_duration')
  String? get workDuration => throw _privateConstructorUsedError;
  @JsonKey(name: 'attendance_type')
  AttendanceTypeModel? get attendanceType => throw _privateConstructorUsedError;
  OfficeModel? get office => throw _privateConstructorUsedError;
  @JsonKey(name: 'roll_call_location')
  RollCallLocationModel? get rollCallLocation =>
      throw _privateConstructorUsedError;
  @JsonKey(name: 'latitude_in')
  double? get latitudeIn => throw _privateConstructorUsedError;
  @JsonKey(name: 'longitude_in')
  double? get longitudeIn => throw _privateConstructorUsedError;
  @JsonKey(name: 'latitude_out')
  double? get latitudeOut => throw _privateConstructorUsedError;
  @JsonKey(name: 'longitude_out')
  double? get longitudeOut => throw _privateConstructorUsedError;
  @JsonKey(name: 'biometric_method')
  String? get biometricMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'biometric_confidence_score')
  double? get biometricConfidenceScore => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _userFromJson, toJson: _userToJson)
  UserModel? get approver => throw _privateConstructorUsedError;
  @JsonKey(name: 'approved_at')
  String? get approvedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this AttendanceModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceModelCopyWith<AttendanceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceModelCopyWith<$Res> {
  factory $AttendanceModelCopyWith(
          AttendanceModel value, $Res Function(AttendanceModel) then) =
      _$AttendanceModelCopyWithImpl<$Res, AttendanceModel>;
  @useResult
  $Res call(
      {int id,
      String date,
      @JsonKey(name: 'check_in_time') String? checkInTime,
      @JsonKey(name: 'check_out_time') String? checkOutTime,
      @JsonKey(name: 'work_duration') String? workDuration,
      @JsonKey(name: 'attendance_type') AttendanceTypeModel? attendanceType,
      OfficeModel? office,
      @JsonKey(name: 'roll_call_location')
      RollCallLocationModel? rollCallLocation,
      @JsonKey(name: 'latitude_in') double? latitudeIn,
      @JsonKey(name: 'longitude_in') double? longitudeIn,
      @JsonKey(name: 'latitude_out') double? latitudeOut,
      @JsonKey(name: 'longitude_out') double? longitudeOut,
      @JsonKey(name: 'biometric_method') String? biometricMethod,
      @JsonKey(name: 'biometric_confidence_score')
      double? biometricConfidenceScore,
      String status,
      String? notes,
      @JsonKey(fromJson: _userFromJson, toJson: _userToJson)
      UserModel? approver,
      @JsonKey(name: 'approved_at') String? approvedAt,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt});

  $AttendanceTypeModelCopyWith<$Res>? get attendanceType;
  $OfficeModelCopyWith<$Res>? get office;
  $RollCallLocationModelCopyWith<$Res>? get rollCallLocation;
  $UserModelCopyWith<$Res>? get approver;
}

/// @nodoc
class _$AttendanceModelCopyWithImpl<$Res, $Val extends AttendanceModel>
    implements $AttendanceModelCopyWith<$Res> {
  _$AttendanceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? checkInTime = freezed,
    Object? checkOutTime = freezed,
    Object? workDuration = freezed,
    Object? attendanceType = freezed,
    Object? office = freezed,
    Object? rollCallLocation = freezed,
    Object? latitudeIn = freezed,
    Object? longitudeIn = freezed,
    Object? latitudeOut = freezed,
    Object? longitudeOut = freezed,
    Object? biometricMethod = freezed,
    Object? biometricConfidenceScore = freezed,
    Object? status = null,
    Object? notes = freezed,
    Object? approver = freezed,
    Object? approvedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      checkInTime: freezed == checkInTime
          ? _value.checkInTime
          : checkInTime // ignore: cast_nullable_to_non_nullable
              as String?,
      checkOutTime: freezed == checkOutTime
          ? _value.checkOutTime
          : checkOutTime // ignore: cast_nullable_to_non_nullable
              as String?,
      workDuration: freezed == workDuration
          ? _value.workDuration
          : workDuration // ignore: cast_nullable_to_non_nullable
              as String?,
      attendanceType: freezed == attendanceType
          ? _value.attendanceType
          : attendanceType // ignore: cast_nullable_to_non_nullable
              as AttendanceTypeModel?,
      office: freezed == office
          ? _value.office
          : office // ignore: cast_nullable_to_non_nullable
              as OfficeModel?,
      rollCallLocation: freezed == rollCallLocation
          ? _value.rollCallLocation
          : rollCallLocation // ignore: cast_nullable_to_non_nullable
              as RollCallLocationModel?,
      latitudeIn: freezed == latitudeIn
          ? _value.latitudeIn
          : latitudeIn // ignore: cast_nullable_to_non_nullable
              as double?,
      longitudeIn: freezed == longitudeIn
          ? _value.longitudeIn
          : longitudeIn // ignore: cast_nullable_to_non_nullable
              as double?,
      latitudeOut: freezed == latitudeOut
          ? _value.latitudeOut
          : latitudeOut // ignore: cast_nullable_to_non_nullable
              as double?,
      longitudeOut: freezed == longitudeOut
          ? _value.longitudeOut
          : longitudeOut // ignore: cast_nullable_to_non_nullable
              as double?,
      biometricMethod: freezed == biometricMethod
          ? _value.biometricMethod
          : biometricMethod // ignore: cast_nullable_to_non_nullable
              as String?,
      biometricConfidenceScore: freezed == biometricConfidenceScore
          ? _value.biometricConfidenceScore
          : biometricConfidenceScore // ignore: cast_nullable_to_non_nullable
              as double?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      approver: freezed == approver
          ? _value.approver
          : approver // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      approvedAt: freezed == approvedAt
          ? _value.approvedAt
          : approvedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of AttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AttendanceTypeModelCopyWith<$Res>? get attendanceType {
    if (_value.attendanceType == null) {
      return null;
    }

    return $AttendanceTypeModelCopyWith<$Res>(_value.attendanceType!, (value) {
      return _then(_value.copyWith(attendanceType: value) as $Val);
    });
  }

  /// Create a copy of AttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OfficeModelCopyWith<$Res>? get office {
    if (_value.office == null) {
      return null;
    }

    return $OfficeModelCopyWith<$Res>(_value.office!, (value) {
      return _then(_value.copyWith(office: value) as $Val);
    });
  }

  /// Create a copy of AttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RollCallLocationModelCopyWith<$Res>? get rollCallLocation {
    if (_value.rollCallLocation == null) {
      return null;
    }

    return $RollCallLocationModelCopyWith<$Res>(_value.rollCallLocation!,
        (value) {
      return _then(_value.copyWith(rollCallLocation: value) as $Val);
    });
  }

  /// Create a copy of AttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res>? get approver {
    if (_value.approver == null) {
      return null;
    }

    return $UserModelCopyWith<$Res>(_value.approver!, (value) {
      return _then(_value.copyWith(approver: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AttendanceModelImplCopyWith<$Res>
    implements $AttendanceModelCopyWith<$Res> {
  factory _$$AttendanceModelImplCopyWith(_$AttendanceModelImpl value,
          $Res Function(_$AttendanceModelImpl) then) =
      __$$AttendanceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String date,
      @JsonKey(name: 'check_in_time') String? checkInTime,
      @JsonKey(name: 'check_out_time') String? checkOutTime,
      @JsonKey(name: 'work_duration') String? workDuration,
      @JsonKey(name: 'attendance_type') AttendanceTypeModel? attendanceType,
      OfficeModel? office,
      @JsonKey(name: 'roll_call_location')
      RollCallLocationModel? rollCallLocation,
      @JsonKey(name: 'latitude_in') double? latitudeIn,
      @JsonKey(name: 'longitude_in') double? longitudeIn,
      @JsonKey(name: 'latitude_out') double? latitudeOut,
      @JsonKey(name: 'longitude_out') double? longitudeOut,
      @JsonKey(name: 'biometric_method') String? biometricMethod,
      @JsonKey(name: 'biometric_confidence_score')
      double? biometricConfidenceScore,
      String status,
      String? notes,
      @JsonKey(fromJson: _userFromJson, toJson: _userToJson)
      UserModel? approver,
      @JsonKey(name: 'approved_at') String? approvedAt,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt});

  @override
  $AttendanceTypeModelCopyWith<$Res>? get attendanceType;
  @override
  $OfficeModelCopyWith<$Res>? get office;
  @override
  $RollCallLocationModelCopyWith<$Res>? get rollCallLocation;
  @override
  $UserModelCopyWith<$Res>? get approver;
}

/// @nodoc
class __$$AttendanceModelImplCopyWithImpl<$Res>
    extends _$AttendanceModelCopyWithImpl<$Res, _$AttendanceModelImpl>
    implements _$$AttendanceModelImplCopyWith<$Res> {
  __$$AttendanceModelImplCopyWithImpl(
      _$AttendanceModelImpl _value, $Res Function(_$AttendanceModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of AttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? checkInTime = freezed,
    Object? checkOutTime = freezed,
    Object? workDuration = freezed,
    Object? attendanceType = freezed,
    Object? office = freezed,
    Object? rollCallLocation = freezed,
    Object? latitudeIn = freezed,
    Object? longitudeIn = freezed,
    Object? latitudeOut = freezed,
    Object? longitudeOut = freezed,
    Object? biometricMethod = freezed,
    Object? biometricConfidenceScore = freezed,
    Object? status = null,
    Object? notes = freezed,
    Object? approver = freezed,
    Object? approvedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$AttendanceModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String,
      checkInTime: freezed == checkInTime
          ? _value.checkInTime
          : checkInTime // ignore: cast_nullable_to_non_nullable
              as String?,
      checkOutTime: freezed == checkOutTime
          ? _value.checkOutTime
          : checkOutTime // ignore: cast_nullable_to_non_nullable
              as String?,
      workDuration: freezed == workDuration
          ? _value.workDuration
          : workDuration // ignore: cast_nullable_to_non_nullable
              as String?,
      attendanceType: freezed == attendanceType
          ? _value.attendanceType
          : attendanceType // ignore: cast_nullable_to_non_nullable
              as AttendanceTypeModel?,
      office: freezed == office
          ? _value.office
          : office // ignore: cast_nullable_to_non_nullable
              as OfficeModel?,
      rollCallLocation: freezed == rollCallLocation
          ? _value.rollCallLocation
          : rollCallLocation // ignore: cast_nullable_to_non_nullable
              as RollCallLocationModel?,
      latitudeIn: freezed == latitudeIn
          ? _value.latitudeIn
          : latitudeIn // ignore: cast_nullable_to_non_nullable
              as double?,
      longitudeIn: freezed == longitudeIn
          ? _value.longitudeIn
          : longitudeIn // ignore: cast_nullable_to_non_nullable
              as double?,
      latitudeOut: freezed == latitudeOut
          ? _value.latitudeOut
          : latitudeOut // ignore: cast_nullable_to_non_nullable
              as double?,
      longitudeOut: freezed == longitudeOut
          ? _value.longitudeOut
          : longitudeOut // ignore: cast_nullable_to_non_nullable
              as double?,
      biometricMethod: freezed == biometricMethod
          ? _value.biometricMethod
          : biometricMethod // ignore: cast_nullable_to_non_nullable
              as String?,
      biometricConfidenceScore: freezed == biometricConfidenceScore
          ? _value.biometricConfidenceScore
          : biometricConfidenceScore // ignore: cast_nullable_to_non_nullable
              as double?,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      approver: freezed == approver
          ? _value.approver
          : approver // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      approvedAt: freezed == approvedAt
          ? _value.approvedAt
          : approvedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceModelImpl implements _AttendanceModel {
  _$AttendanceModelImpl(
      {required this.id,
      required this.date,
      @JsonKey(name: 'check_in_time') this.checkInTime,
      @JsonKey(name: 'check_out_time') this.checkOutTime,
      @JsonKey(name: 'work_duration') this.workDuration,
      @JsonKey(name: 'attendance_type') this.attendanceType,
      this.office,
      @JsonKey(name: 'roll_call_location') this.rollCallLocation,
      @JsonKey(name: 'latitude_in') this.latitudeIn,
      @JsonKey(name: 'longitude_in') this.longitudeIn,
      @JsonKey(name: 'latitude_out') this.latitudeOut,
      @JsonKey(name: 'longitude_out') this.longitudeOut,
      @JsonKey(name: 'biometric_method') this.biometricMethod,
      @JsonKey(name: 'biometric_confidence_score')
      this.biometricConfidenceScore,
      required this.status,
      this.notes,
      @JsonKey(fromJson: _userFromJson, toJson: _userToJson) this.approver,
      @JsonKey(name: 'approved_at') this.approvedAt,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$AttendanceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttendanceModelImplFromJson(json);

  @override
  final int id;
  @override
  final String date;
  @override
  @JsonKey(name: 'check_in_time')
  final String? checkInTime;
  @override
  @JsonKey(name: 'check_out_time')
  final String? checkOutTime;
  @override
  @JsonKey(name: 'work_duration')
  final String? workDuration;
  @override
  @JsonKey(name: 'attendance_type')
  final AttendanceTypeModel? attendanceType;
  @override
  final OfficeModel? office;
  @override
  @JsonKey(name: 'roll_call_location')
  final RollCallLocationModel? rollCallLocation;
  @override
  @JsonKey(name: 'latitude_in')
  final double? latitudeIn;
  @override
  @JsonKey(name: 'longitude_in')
  final double? longitudeIn;
  @override
  @JsonKey(name: 'latitude_out')
  final double? latitudeOut;
  @override
  @JsonKey(name: 'longitude_out')
  final double? longitudeOut;
  @override
  @JsonKey(name: 'biometric_method')
  final String? biometricMethod;
  @override
  @JsonKey(name: 'biometric_confidence_score')
  final double? biometricConfidenceScore;
  @override
  final String status;
  @override
  final String? notes;
  @override
  @JsonKey(fromJson: _userFromJson, toJson: _userToJson)
  final UserModel? approver;
  @override
  @JsonKey(name: 'approved_at')
  final String? approvedAt;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  @override
  String toString() {
    return 'AttendanceModel(id: $id, date: $date, checkInTime: $checkInTime, checkOutTime: $checkOutTime, workDuration: $workDuration, attendanceType: $attendanceType, office: $office, rollCallLocation: $rollCallLocation, latitudeIn: $latitudeIn, longitudeIn: $longitudeIn, latitudeOut: $latitudeOut, longitudeOut: $longitudeOut, biometricMethod: $biometricMethod, biometricConfidenceScore: $biometricConfidenceScore, status: $status, notes: $notes, approver: $approver, approvedAt: $approvedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendanceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.checkInTime, checkInTime) ||
                other.checkInTime == checkInTime) &&
            (identical(other.checkOutTime, checkOutTime) ||
                other.checkOutTime == checkOutTime) &&
            (identical(other.workDuration, workDuration) ||
                other.workDuration == workDuration) &&
            (identical(other.attendanceType, attendanceType) ||
                other.attendanceType == attendanceType) &&
            (identical(other.office, office) || other.office == office) &&
            (identical(other.rollCallLocation, rollCallLocation) ||
                other.rollCallLocation == rollCallLocation) &&
            (identical(other.latitudeIn, latitudeIn) ||
                other.latitudeIn == latitudeIn) &&
            (identical(other.longitudeIn, longitudeIn) ||
                other.longitudeIn == longitudeIn) &&
            (identical(other.latitudeOut, latitudeOut) ||
                other.latitudeOut == latitudeOut) &&
            (identical(other.longitudeOut, longitudeOut) ||
                other.longitudeOut == longitudeOut) &&
            (identical(other.biometricMethod, biometricMethod) ||
                other.biometricMethod == biometricMethod) &&
            (identical(
                    other.biometricConfidenceScore, biometricConfidenceScore) ||
                other.biometricConfidenceScore == biometricConfidenceScore) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.approver, approver) ||
                other.approver == approver) &&
            (identical(other.approvedAt, approvedAt) ||
                other.approvedAt == approvedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        date,
        checkInTime,
        checkOutTime,
        workDuration,
        attendanceType,
        office,
        rollCallLocation,
        latitudeIn,
        longitudeIn,
        latitudeOut,
        longitudeOut,
        biometricMethod,
        biometricConfidenceScore,
        status,
        notes,
        approver,
        approvedAt,
        createdAt,
        updatedAt
      ]);

  /// Create a copy of AttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceModelImplCopyWith<_$AttendanceModelImpl> get copyWith =>
      __$$AttendanceModelImplCopyWithImpl<_$AttendanceModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendanceModelImplToJson(
      this,
    );
  }
}

abstract class _AttendanceModel implements AttendanceModel {
  factory _AttendanceModel(
          {required final int id,
          required final String date,
          @JsonKey(name: 'check_in_time') final String? checkInTime,
          @JsonKey(name: 'check_out_time') final String? checkOutTime,
          @JsonKey(name: 'work_duration') final String? workDuration,
          @JsonKey(name: 'attendance_type')
          final AttendanceTypeModel? attendanceType,
          final OfficeModel? office,
          @JsonKey(name: 'roll_call_location')
          final RollCallLocationModel? rollCallLocation,
          @JsonKey(name: 'latitude_in') final double? latitudeIn,
          @JsonKey(name: 'longitude_in') final double? longitudeIn,
          @JsonKey(name: 'latitude_out') final double? latitudeOut,
          @JsonKey(name: 'longitude_out') final double? longitudeOut,
          @JsonKey(name: 'biometric_method') final String? biometricMethod,
          @JsonKey(name: 'biometric_confidence_score')
          final double? biometricConfidenceScore,
          required final String status,
          final String? notes,
          @JsonKey(fromJson: _userFromJson, toJson: _userToJson)
          final UserModel? approver,
          @JsonKey(name: 'approved_at') final String? approvedAt,
          @JsonKey(name: 'created_at') final String? createdAt,
          @JsonKey(name: 'updated_at') final String? updatedAt}) =
      _$AttendanceModelImpl;

  factory _AttendanceModel.fromJson(Map<String, dynamic> json) =
      _$AttendanceModelImpl.fromJson;

  @override
  int get id;
  @override
  String get date;
  @override
  @JsonKey(name: 'check_in_time')
  String? get checkInTime;
  @override
  @JsonKey(name: 'check_out_time')
  String? get checkOutTime;
  @override
  @JsonKey(name: 'work_duration')
  String? get workDuration;
  @override
  @JsonKey(name: 'attendance_type')
  AttendanceTypeModel? get attendanceType;
  @override
  OfficeModel? get office;
  @override
  @JsonKey(name: 'roll_call_location')
  RollCallLocationModel? get rollCallLocation;
  @override
  @JsonKey(name: 'latitude_in')
  double? get latitudeIn;
  @override
  @JsonKey(name: 'longitude_in')
  double? get longitudeIn;
  @override
  @JsonKey(name: 'latitude_out')
  double? get latitudeOut;
  @override
  @JsonKey(name: 'longitude_out')
  double? get longitudeOut;
  @override
  @JsonKey(name: 'biometric_method')
  String? get biometricMethod;
  @override
  @JsonKey(name: 'biometric_confidence_score')
  double? get biometricConfidenceScore;
  @override
  String get status;
  @override
  String? get notes;
  @override
  @JsonKey(fromJson: _userFromJson, toJson: _userToJson)
  UserModel? get approver;
  @override
  @JsonKey(name: 'approved_at')
  String? get approvedAt;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String? get updatedAt;

  /// Create a copy of AttendanceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceModelImplCopyWith<_$AttendanceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AttendanceTypeModel _$AttendanceTypeModelFromJson(Map<String, dynamic> json) {
  return _AttendanceTypeModel.fromJson(json);
}

/// @nodoc
mixin _$AttendanceTypeModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'requires_location')
  bool get requiresLocation => throw _privateConstructorUsedError;
  @JsonKey(name: 'auto_fill_time')
  bool get autoFillTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this AttendanceTypeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AttendanceTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AttendanceTypeModelCopyWith<AttendanceTypeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AttendanceTypeModelCopyWith<$Res> {
  factory $AttendanceTypeModelCopyWith(
          AttendanceTypeModel value, $Res Function(AttendanceTypeModel) then) =
      _$AttendanceTypeModelCopyWithImpl<$Res, AttendanceTypeModel>;
  @useResult
  $Res call(
      {int id,
      String name,
      String code,
      String? description,
      @JsonKey(name: 'requires_location') bool requiresLocation,
      @JsonKey(name: 'auto_fill_time') bool autoFillTime,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class _$AttendanceTypeModelCopyWithImpl<$Res, $Val extends AttendanceTypeModel>
    implements $AttendanceTypeModelCopyWith<$Res> {
  _$AttendanceTypeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AttendanceTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? description = freezed,
    Object? requiresLocation = null,
    Object? autoFillTime = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      requiresLocation: null == requiresLocation
          ? _value.requiresLocation
          : requiresLocation // ignore: cast_nullable_to_non_nullable
              as bool,
      autoFillTime: null == autoFillTime
          ? _value.autoFillTime
          : autoFillTime // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AttendanceTypeModelImplCopyWith<$Res>
    implements $AttendanceTypeModelCopyWith<$Res> {
  factory _$$AttendanceTypeModelImplCopyWith(_$AttendanceTypeModelImpl value,
          $Res Function(_$AttendanceTypeModelImpl) then) =
      __$$AttendanceTypeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String code,
      String? description,
      @JsonKey(name: 'requires_location') bool requiresLocation,
      @JsonKey(name: 'auto_fill_time') bool autoFillTime,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class __$$AttendanceTypeModelImplCopyWithImpl<$Res>
    extends _$AttendanceTypeModelCopyWithImpl<$Res, _$AttendanceTypeModelImpl>
    implements _$$AttendanceTypeModelImplCopyWith<$Res> {
  __$$AttendanceTypeModelImplCopyWithImpl(_$AttendanceTypeModelImpl _value,
      $Res Function(_$AttendanceTypeModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of AttendanceTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? description = freezed,
    Object? requiresLocation = null,
    Object? autoFillTime = null,
    Object? isActive = null,
  }) {
    return _then(_$AttendanceTypeModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      code: null == code
          ? _value.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      requiresLocation: null == requiresLocation
          ? _value.requiresLocation
          : requiresLocation // ignore: cast_nullable_to_non_nullable
              as bool,
      autoFillTime: null == autoFillTime
          ? _value.autoFillTime
          : autoFillTime // ignore: cast_nullable_to_non_nullable
              as bool,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AttendanceTypeModelImpl implements _AttendanceTypeModel {
  _$AttendanceTypeModelImpl(
      {required this.id,
      required this.name,
      required this.code,
      this.description,
      @JsonKey(name: 'requires_location') required this.requiresLocation,
      @JsonKey(name: 'auto_fill_time') required this.autoFillTime,
      @JsonKey(name: 'is_active') required this.isActive});

  factory _$AttendanceTypeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AttendanceTypeModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String code;
  @override
  final String? description;
  @override
  @JsonKey(name: 'requires_location')
  final bool requiresLocation;
  @override
  @JsonKey(name: 'auto_fill_time')
  final bool autoFillTime;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;

  @override
  String toString() {
    return 'AttendanceTypeModel(id: $id, name: $name, code: $code, description: $description, requiresLocation: $requiresLocation, autoFillTime: $autoFillTime, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AttendanceTypeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.requiresLocation, requiresLocation) ||
                other.requiresLocation == requiresLocation) &&
            (identical(other.autoFillTime, autoFillTime) ||
                other.autoFillTime == autoFillTime) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, code, description,
      requiresLocation, autoFillTime, isActive);

  /// Create a copy of AttendanceTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AttendanceTypeModelImplCopyWith<_$AttendanceTypeModelImpl> get copyWith =>
      __$$AttendanceTypeModelImplCopyWithImpl<_$AttendanceTypeModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AttendanceTypeModelImplToJson(
      this,
    );
  }
}

abstract class _AttendanceTypeModel implements AttendanceTypeModel {
  factory _AttendanceTypeModel(
      {required final int id,
      required final String name,
      required final String code,
      final String? description,
      @JsonKey(name: 'requires_location') required final bool requiresLocation,
      @JsonKey(name: 'auto_fill_time') required final bool autoFillTime,
      @JsonKey(name: 'is_active')
      required final bool isActive}) = _$AttendanceTypeModelImpl;

  factory _AttendanceTypeModel.fromJson(Map<String, dynamic> json) =
      _$AttendanceTypeModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get code;
  @override
  String? get description;
  @override
  @JsonKey(name: 'requires_location')
  bool get requiresLocation;
  @override
  @JsonKey(name: 'auto_fill_time')
  bool get autoFillTime;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;

  /// Create a copy of AttendanceTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AttendanceTypeModelImplCopyWith<_$AttendanceTypeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

OfficeModel _$OfficeModelFromJson(Map<String, dynamic> json) {
  return _OfficeModel.fromJson(json);
}

/// @nodoc
mixin _$OfficeModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  int get radius => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this OfficeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of OfficeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $OfficeModelCopyWith<OfficeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $OfficeModelCopyWith<$Res> {
  factory $OfficeModelCopyWith(
          OfficeModel value, $Res Function(OfficeModel) then) =
      _$OfficeModelCopyWithImpl<$Res, OfficeModel>;
  @useResult
  $Res call(
      {int id,
      String name,
      String address,
      double latitude,
      double longitude,
      int radius,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class _$OfficeModelCopyWithImpl<$Res, $Val extends OfficeModel>
    implements $OfficeModelCopyWith<$Res> {
  _$OfficeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of OfficeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? radius = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      radius: null == radius
          ? _value.radius
          : radius // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$OfficeModelImplCopyWith<$Res>
    implements $OfficeModelCopyWith<$Res> {
  factory _$$OfficeModelImplCopyWith(
          _$OfficeModelImpl value, $Res Function(_$OfficeModelImpl) then) =
      __$$OfficeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String address,
      double latitude,
      double longitude,
      int radius,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class __$$OfficeModelImplCopyWithImpl<$Res>
    extends _$OfficeModelCopyWithImpl<$Res, _$OfficeModelImpl>
    implements _$$OfficeModelImplCopyWith<$Res> {
  __$$OfficeModelImplCopyWithImpl(
      _$OfficeModelImpl _value, $Res Function(_$OfficeModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of OfficeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? radius = null,
    Object? isActive = null,
  }) {
    return _then(_$OfficeModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      address: null == address
          ? _value.address
          : address // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      radius: null == radius
          ? _value.radius
          : radius // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$OfficeModelImpl implements _OfficeModel {
  _$OfficeModelImpl(
      {required this.id,
      required this.name,
      required this.address,
      required this.latitude,
      required this.longitude,
      required this.radius,
      @JsonKey(name: 'is_active') required this.isActive});

  factory _$OfficeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$OfficeModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String address;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final int radius;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;

  @override
  String toString() {
    return 'OfficeModel(id: $id, name: $name, address: $address, latitude: $latitude, longitude: $longitude, radius: $radius, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$OfficeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.radius, radius) || other.radius == radius) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, name, address, latitude, longitude, radius, isActive);

  /// Create a copy of OfficeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$OfficeModelImplCopyWith<_$OfficeModelImpl> get copyWith =>
      __$$OfficeModelImplCopyWithImpl<_$OfficeModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$OfficeModelImplToJson(
      this,
    );
  }
}

abstract class _OfficeModel implements OfficeModel {
  factory _OfficeModel(
          {required final int id,
          required final String name,
          required final String address,
          required final double latitude,
          required final double longitude,
          required final int radius,
          @JsonKey(name: 'is_active') required final bool isActive}) =
      _$OfficeModelImpl;

  factory _OfficeModel.fromJson(Map<String, dynamic> json) =
      _$OfficeModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get address;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  int get radius;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;

  /// Create a copy of OfficeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$OfficeModelImplCopyWith<_$OfficeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RollCallLocationModel _$RollCallLocationModelFromJson(
    Map<String, dynamic> json) {
  return _RollCallLocationModel.fromJson(json);
}

/// @nodoc
mixin _$RollCallLocationModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'office_id')
  int get officeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this RollCallLocationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RollCallLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RollCallLocationModelCopyWith<RollCallLocationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RollCallLocationModelCopyWith<$Res> {
  factory $RollCallLocationModelCopyWith(RollCallLocationModel value,
          $Res Function(RollCallLocationModel) then) =
      _$RollCallLocationModelCopyWithImpl<$Res, RollCallLocationModel>;
  @useResult
  $Res call(
      {int id,
      String name,
      String description,
      @JsonKey(name: 'office_id') int officeId,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class _$RollCallLocationModelCopyWithImpl<$Res,
        $Val extends RollCallLocationModel>
    implements $RollCallLocationModelCopyWith<$Res> {
  _$RollCallLocationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RollCallLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? officeId = null,
    Object? isActive = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      officeId: null == officeId
          ? _value.officeId
          : officeId // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RollCallLocationModelImplCopyWith<$Res>
    implements $RollCallLocationModelCopyWith<$Res> {
  factory _$$RollCallLocationModelImplCopyWith(
          _$RollCallLocationModelImpl value,
          $Res Function(_$RollCallLocationModelImpl) then) =
      __$$RollCallLocationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String description,
      @JsonKey(name: 'office_id') int officeId,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class __$$RollCallLocationModelImplCopyWithImpl<$Res>
    extends _$RollCallLocationModelCopyWithImpl<$Res,
        _$RollCallLocationModelImpl>
    implements _$$RollCallLocationModelImplCopyWith<$Res> {
  __$$RollCallLocationModelImplCopyWithImpl(_$RollCallLocationModelImpl _value,
      $Res Function(_$RollCallLocationModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RollCallLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? officeId = null,
    Object? isActive = null,
  }) {
    return _then(_$RollCallLocationModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      officeId: null == officeId
          ? _value.officeId
          : officeId // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RollCallLocationModelImpl implements _RollCallLocationModel {
  _$RollCallLocationModelImpl(
      {required this.id,
      required this.name,
      required this.description,
      @JsonKey(name: 'office_id') required this.officeId,
      @JsonKey(name: 'is_active') required this.isActive});

  factory _$RollCallLocationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RollCallLocationModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String description;
  @override
  @JsonKey(name: 'office_id')
  final int officeId;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;

  @override
  String toString() {
    return 'RollCallLocationModel(id: $id, name: $name, description: $description, officeId: $officeId, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RollCallLocationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.officeId, officeId) ||
                other.officeId == officeId) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, description, officeId, isActive);

  /// Create a copy of RollCallLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RollCallLocationModelImplCopyWith<_$RollCallLocationModelImpl>
      get copyWith => __$$RollCallLocationModelImplCopyWithImpl<
          _$RollCallLocationModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RollCallLocationModelImplToJson(
      this,
    );
  }
}

abstract class _RollCallLocationModel implements RollCallLocationModel {
  factory _RollCallLocationModel(
          {required final int id,
          required final String name,
          required final String description,
          @JsonKey(name: 'office_id') required final int officeId,
          @JsonKey(name: 'is_active') required final bool isActive}) =
      _$RollCallLocationModelImpl;

  factory _RollCallLocationModel.fromJson(Map<String, dynamic> json) =
      _$RollCallLocationModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get description;
  @override
  @JsonKey(name: 'office_id')
  int get officeId;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;

  /// Create a copy of RollCallLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RollCallLocationModelImplCopyWith<_$RollCallLocationModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}

CheckInRequest _$CheckInRequestFromJson(Map<String, dynamic> json) {
  return _CheckInRequest.fromJson(json);
}

/// @nodoc
mixin _$CheckInRequest {
  @JsonKey(name: 'attendance_type_id')
  int get attendanceTypeId => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  @JsonKey(name: 'office_id')
  int? get officeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'roll_call_location_id')
  int? get rollCallLocationId => throw _privateConstructorUsedError;
  @JsonKey(name: 'biometric_method')
  String? get biometricMethod => throw _privateConstructorUsedError;
  @JsonKey(name: 'biometric_confidence_score')
  double? get biometricConfidenceScore => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this CheckInRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CheckInRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CheckInRequestCopyWith<CheckInRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckInRequestCopyWith<$Res> {
  factory $CheckInRequestCopyWith(
          CheckInRequest value, $Res Function(CheckInRequest) then) =
      _$CheckInRequestCopyWithImpl<$Res, CheckInRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'attendance_type_id') int attendanceTypeId,
      double latitude,
      double longitude,
      @JsonKey(name: 'office_id') int? officeId,
      @JsonKey(name: 'roll_call_location_id') int? rollCallLocationId,
      @JsonKey(name: 'biometric_method') String? biometricMethod,
      @JsonKey(name: 'biometric_confidence_score')
      double? biometricConfidenceScore,
      String? notes});
}

/// @nodoc
class _$CheckInRequestCopyWithImpl<$Res, $Val extends CheckInRequest>
    implements $CheckInRequestCopyWith<$Res> {
  _$CheckInRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CheckInRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attendanceTypeId = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? officeId = freezed,
    Object? rollCallLocationId = freezed,
    Object? biometricMethod = freezed,
    Object? biometricConfidenceScore = freezed,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      attendanceTypeId: null == attendanceTypeId
          ? _value.attendanceTypeId
          : attendanceTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      officeId: freezed == officeId
          ? _value.officeId
          : officeId // ignore: cast_nullable_to_non_nullable
              as int?,
      rollCallLocationId: freezed == rollCallLocationId
          ? _value.rollCallLocationId
          : rollCallLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      biometricMethod: freezed == biometricMethod
          ? _value.biometricMethod
          : biometricMethod // ignore: cast_nullable_to_non_nullable
              as String?,
      biometricConfidenceScore: freezed == biometricConfidenceScore
          ? _value.biometricConfidenceScore
          : biometricConfidenceScore // ignore: cast_nullable_to_non_nullable
              as double?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CheckInRequestImplCopyWith<$Res>
    implements $CheckInRequestCopyWith<$Res> {
  factory _$$CheckInRequestImplCopyWith(_$CheckInRequestImpl value,
          $Res Function(_$CheckInRequestImpl) then) =
      __$$CheckInRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'attendance_type_id') int attendanceTypeId,
      double latitude,
      double longitude,
      @JsonKey(name: 'office_id') int? officeId,
      @JsonKey(name: 'roll_call_location_id') int? rollCallLocationId,
      @JsonKey(name: 'biometric_method') String? biometricMethod,
      @JsonKey(name: 'biometric_confidence_score')
      double? biometricConfidenceScore,
      String? notes});
}

/// @nodoc
class __$$CheckInRequestImplCopyWithImpl<$Res>
    extends _$CheckInRequestCopyWithImpl<$Res, _$CheckInRequestImpl>
    implements _$$CheckInRequestImplCopyWith<$Res> {
  __$$CheckInRequestImplCopyWithImpl(
      _$CheckInRequestImpl _value, $Res Function(_$CheckInRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of CheckInRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attendanceTypeId = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? officeId = freezed,
    Object? rollCallLocationId = freezed,
    Object? biometricMethod = freezed,
    Object? biometricConfidenceScore = freezed,
    Object? notes = freezed,
  }) {
    return _then(_$CheckInRequestImpl(
      attendanceTypeId: null == attendanceTypeId
          ? _value.attendanceTypeId
          : attendanceTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      officeId: freezed == officeId
          ? _value.officeId
          : officeId // ignore: cast_nullable_to_non_nullable
              as int?,
      rollCallLocationId: freezed == rollCallLocationId
          ? _value.rollCallLocationId
          : rollCallLocationId // ignore: cast_nullable_to_non_nullable
              as int?,
      biometricMethod: freezed == biometricMethod
          ? _value.biometricMethod
          : biometricMethod // ignore: cast_nullable_to_non_nullable
              as String?,
      biometricConfidenceScore: freezed == biometricConfidenceScore
          ? _value.biometricConfidenceScore
          : biometricConfidenceScore // ignore: cast_nullable_to_non_nullable
              as double?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckInRequestImpl implements _CheckInRequest {
  _$CheckInRequestImpl(
      {@JsonKey(name: 'attendance_type_id') required this.attendanceTypeId,
      required this.latitude,
      required this.longitude,
      @JsonKey(name: 'office_id') this.officeId,
      @JsonKey(name: 'roll_call_location_id') this.rollCallLocationId,
      @JsonKey(name: 'biometric_method') this.biometricMethod,
      @JsonKey(name: 'biometric_confidence_score')
      this.biometricConfidenceScore,
      this.notes});

  factory _$CheckInRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckInRequestImplFromJson(json);

  @override
  @JsonKey(name: 'attendance_type_id')
  final int attendanceTypeId;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  @JsonKey(name: 'office_id')
  final int? officeId;
  @override
  @JsonKey(name: 'roll_call_location_id')
  final int? rollCallLocationId;
  @override
  @JsonKey(name: 'biometric_method')
  final String? biometricMethod;
  @override
  @JsonKey(name: 'biometric_confidence_score')
  final double? biometricConfidenceScore;
  @override
  final String? notes;

  @override
  String toString() {
    return 'CheckInRequest(attendanceTypeId: $attendanceTypeId, latitude: $latitude, longitude: $longitude, officeId: $officeId, rollCallLocationId: $rollCallLocationId, biometricMethod: $biometricMethod, biometricConfidenceScore: $biometricConfidenceScore, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckInRequestImpl &&
            (identical(other.attendanceTypeId, attendanceTypeId) ||
                other.attendanceTypeId == attendanceTypeId) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.officeId, officeId) ||
                other.officeId == officeId) &&
            (identical(other.rollCallLocationId, rollCallLocationId) ||
                other.rollCallLocationId == rollCallLocationId) &&
            (identical(other.biometricMethod, biometricMethod) ||
                other.biometricMethod == biometricMethod) &&
            (identical(
                    other.biometricConfidenceScore, biometricConfidenceScore) ||
                other.biometricConfidenceScore == biometricConfidenceScore) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      attendanceTypeId,
      latitude,
      longitude,
      officeId,
      rollCallLocationId,
      biometricMethod,
      biometricConfidenceScore,
      notes);

  /// Create a copy of CheckInRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckInRequestImplCopyWith<_$CheckInRequestImpl> get copyWith =>
      __$$CheckInRequestImplCopyWithImpl<_$CheckInRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckInRequestImplToJson(
      this,
    );
  }
}

abstract class _CheckInRequest implements CheckInRequest {
  factory _CheckInRequest(
      {@JsonKey(name: 'attendance_type_id') required final int attendanceTypeId,
      required final double latitude,
      required final double longitude,
      @JsonKey(name: 'office_id') final int? officeId,
      @JsonKey(name: 'roll_call_location_id') final int? rollCallLocationId,
      @JsonKey(name: 'biometric_method') final String? biometricMethod,
      @JsonKey(name: 'biometric_confidence_score')
      final double? biometricConfidenceScore,
      final String? notes}) = _$CheckInRequestImpl;

  factory _CheckInRequest.fromJson(Map<String, dynamic> json) =
      _$CheckInRequestImpl.fromJson;

  @override
  @JsonKey(name: 'attendance_type_id')
  int get attendanceTypeId;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  @JsonKey(name: 'office_id')
  int? get officeId;
  @override
  @JsonKey(name: 'roll_call_location_id')
  int? get rollCallLocationId;
  @override
  @JsonKey(name: 'biometric_method')
  String? get biometricMethod;
  @override
  @JsonKey(name: 'biometric_confidence_score')
  double? get biometricConfidenceScore;
  @override
  String? get notes;

  /// Create a copy of CheckInRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckInRequestImplCopyWith<_$CheckInRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CheckOutRequest _$CheckOutRequestFromJson(Map<String, dynamic> json) {
  return _CheckOutRequest.fromJson(json);
}

/// @nodoc
mixin _$CheckOutRequest {
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// Serializes this CheckOutRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CheckOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CheckOutRequestCopyWith<CheckOutRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CheckOutRequestCopyWith<$Res> {
  factory $CheckOutRequestCopyWith(
          CheckOutRequest value, $Res Function(CheckOutRequest) then) =
      _$CheckOutRequestCopyWithImpl<$Res, CheckOutRequest>;
  @useResult
  $Res call({double latitude, double longitude, String? notes});
}

/// @nodoc
class _$CheckOutRequestCopyWithImpl<$Res, $Val extends CheckOutRequest>
    implements $CheckOutRequestCopyWith<$Res> {
  _$CheckOutRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CheckOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? notes = freezed,
  }) {
    return _then(_value.copyWith(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CheckOutRequestImplCopyWith<$Res>
    implements $CheckOutRequestCopyWith<$Res> {
  factory _$$CheckOutRequestImplCopyWith(_$CheckOutRequestImpl value,
          $Res Function(_$CheckOutRequestImpl) then) =
      __$$CheckOutRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double latitude, double longitude, String? notes});
}

/// @nodoc
class __$$CheckOutRequestImplCopyWithImpl<$Res>
    extends _$CheckOutRequestCopyWithImpl<$Res, _$CheckOutRequestImpl>
    implements _$$CheckOutRequestImplCopyWith<$Res> {
  __$$CheckOutRequestImplCopyWithImpl(
      _$CheckOutRequestImpl _value, $Res Function(_$CheckOutRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of CheckOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? notes = freezed,
  }) {
    return _then(_$CheckOutRequestImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CheckOutRequestImpl implements _CheckOutRequest {
  _$CheckOutRequestImpl(
      {required this.latitude, required this.longitude, this.notes});

  factory _$CheckOutRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CheckOutRequestImplFromJson(json);

  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final String? notes;

  @override
  String toString() {
    return 'CheckOutRequest(latitude: $latitude, longitude: $longitude, notes: $notes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CheckOutRequestImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude, notes);

  /// Create a copy of CheckOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CheckOutRequestImplCopyWith<_$CheckOutRequestImpl> get copyWith =>
      __$$CheckOutRequestImplCopyWithImpl<_$CheckOutRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CheckOutRequestImplToJson(
      this,
    );
  }
}

abstract class _CheckOutRequest implements CheckOutRequest {
  factory _CheckOutRequest(
      {required final double latitude,
      required final double longitude,
      final String? notes}) = _$CheckOutRequestImpl;

  factory _CheckOutRequest.fromJson(Map<String, dynamic> json) =
      _$CheckOutRequestImpl.fromJson;

  @override
  double get latitude;
  @override
  double get longitude;
  @override
  String? get notes;

  /// Create a copy of CheckOutRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CheckOutRequestImplCopyWith<_$CheckOutRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
