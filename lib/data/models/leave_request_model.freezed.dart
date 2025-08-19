// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leave_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LeaveRequestModel _$LeaveRequestModelFromJson(Map<String, dynamic> json) {
  return _LeaveRequestModel.fromJson(json);
}

/// @nodoc
mixin _$LeaveRequestModel {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'leave_type')
  LeaveTypeModel? get leaveType => throw _privateConstructorUsedError;
  @JsonKey(name: 'start_date')
  String get startDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'end_date')
  String get endDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'total_days')
  int get totalDays => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<LeaveDocumentModel>? get documents => throw _privateConstructorUsedError;
  @JsonKey(fromJson: _userFromJson, toJson: _userToJson)
  UserModel? get approver => throw _privateConstructorUsedError;
  @JsonKey(name: 'requested_at')
  String? get requestedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'approved_at')
  String? get approvedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this LeaveRequestModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LeaveRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LeaveRequestModelCopyWith<LeaveRequestModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeaveRequestModelCopyWith<$Res> {
  factory $LeaveRequestModelCopyWith(
          LeaveRequestModel value, $Res Function(LeaveRequestModel) then) =
      _$LeaveRequestModelCopyWithImpl<$Res, LeaveRequestModel>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'leave_type') LeaveTypeModel? leaveType,
      @JsonKey(name: 'start_date') String startDate,
      @JsonKey(name: 'end_date') String endDate,
      @JsonKey(name: 'total_days') int totalDays,
      String reason,
      String status,
      List<LeaveDocumentModel>? documents,
      @JsonKey(fromJson: _userFromJson, toJson: _userToJson)
      UserModel? approver,
      @JsonKey(name: 'requested_at') String? requestedAt,
      @JsonKey(name: 'approved_at') String? approvedAt,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt});

  $LeaveTypeModelCopyWith<$Res>? get leaveType;
  $UserModelCopyWith<$Res>? get approver;
}

/// @nodoc
class _$LeaveRequestModelCopyWithImpl<$Res, $Val extends LeaveRequestModel>
    implements $LeaveRequestModelCopyWith<$Res> {
  _$LeaveRequestModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LeaveRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? leaveType = freezed,
    Object? startDate = null,
    Object? endDate = null,
    Object? totalDays = null,
    Object? reason = null,
    Object? status = null,
    Object? documents = freezed,
    Object? approver = freezed,
    Object? requestedAt = freezed,
    Object? approvedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      leaveType: freezed == leaveType
          ? _value.leaveType
          : leaveType // ignore: cast_nullable_to_non_nullable
              as LeaveTypeModel?,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String,
      totalDays: null == totalDays
          ? _value.totalDays
          : totalDays // ignore: cast_nullable_to_non_nullable
              as int,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      documents: freezed == documents
          ? _value.documents
          : documents // ignore: cast_nullable_to_non_nullable
              as List<LeaveDocumentModel>?,
      approver: freezed == approver
          ? _value.approver
          : approver // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      requestedAt: freezed == requestedAt
          ? _value.requestedAt
          : requestedAt // ignore: cast_nullable_to_non_nullable
              as String?,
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

  /// Create a copy of LeaveRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LeaveTypeModelCopyWith<$Res>? get leaveType {
    if (_value.leaveType == null) {
      return null;
    }

    return $LeaveTypeModelCopyWith<$Res>(_value.leaveType!, (value) {
      return _then(_value.copyWith(leaveType: value) as $Val);
    });
  }

  /// Create a copy of LeaveRequestModel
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
abstract class _$$LeaveRequestModelImplCopyWith<$Res>
    implements $LeaveRequestModelCopyWith<$Res> {
  factory _$$LeaveRequestModelImplCopyWith(_$LeaveRequestModelImpl value,
          $Res Function(_$LeaveRequestModelImpl) then) =
      __$$LeaveRequestModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'leave_type') LeaveTypeModel? leaveType,
      @JsonKey(name: 'start_date') String startDate,
      @JsonKey(name: 'end_date') String endDate,
      @JsonKey(name: 'total_days') int totalDays,
      String reason,
      String status,
      List<LeaveDocumentModel>? documents,
      @JsonKey(fromJson: _userFromJson, toJson: _userToJson)
      UserModel? approver,
      @JsonKey(name: 'requested_at') String? requestedAt,
      @JsonKey(name: 'approved_at') String? approvedAt,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt});

  @override
  $LeaveTypeModelCopyWith<$Res>? get leaveType;
  @override
  $UserModelCopyWith<$Res>? get approver;
}

/// @nodoc
class __$$LeaveRequestModelImplCopyWithImpl<$Res>
    extends _$LeaveRequestModelCopyWithImpl<$Res, _$LeaveRequestModelImpl>
    implements _$$LeaveRequestModelImplCopyWith<$Res> {
  __$$LeaveRequestModelImplCopyWithImpl(_$LeaveRequestModelImpl _value,
      $Res Function(_$LeaveRequestModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LeaveRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? leaveType = freezed,
    Object? startDate = null,
    Object? endDate = null,
    Object? totalDays = null,
    Object? reason = null,
    Object? status = null,
    Object? documents = freezed,
    Object? approver = freezed,
    Object? requestedAt = freezed,
    Object? approvedAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$LeaveRequestModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      leaveType: freezed == leaveType
          ? _value.leaveType
          : leaveType // ignore: cast_nullable_to_non_nullable
              as LeaveTypeModel?,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String,
      totalDays: null == totalDays
          ? _value.totalDays
          : totalDays // ignore: cast_nullable_to_non_nullable
              as int,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      documents: freezed == documents
          ? _value._documents
          : documents // ignore: cast_nullable_to_non_nullable
              as List<LeaveDocumentModel>?,
      approver: freezed == approver
          ? _value.approver
          : approver // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      requestedAt: freezed == requestedAt
          ? _value.requestedAt
          : requestedAt // ignore: cast_nullable_to_non_nullable
              as String?,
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
class _$LeaveRequestModelImpl implements _LeaveRequestModel {
  _$LeaveRequestModelImpl(
      {required this.id,
      @JsonKey(name: 'leave_type') this.leaveType,
      @JsonKey(name: 'start_date') required this.startDate,
      @JsonKey(name: 'end_date') required this.endDate,
      @JsonKey(name: 'total_days') required this.totalDays,
      required this.reason,
      required this.status,
      final List<LeaveDocumentModel>? documents,
      @JsonKey(fromJson: _userFromJson, toJson: _userToJson) this.approver,
      @JsonKey(name: 'requested_at') this.requestedAt,
      @JsonKey(name: 'approved_at') this.approvedAt,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt})
      : _documents = documents;

  factory _$LeaveRequestModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LeaveRequestModelImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'leave_type')
  final LeaveTypeModel? leaveType;
  @override
  @JsonKey(name: 'start_date')
  final String startDate;
  @override
  @JsonKey(name: 'end_date')
  final String endDate;
  @override
  @JsonKey(name: 'total_days')
  final int totalDays;
  @override
  final String reason;
  @override
  final String status;
  final List<LeaveDocumentModel>? _documents;
  @override
  List<LeaveDocumentModel>? get documents {
    final value = _documents;
    if (value == null) return null;
    if (_documents is EqualUnmodifiableListView) return _documents;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(fromJson: _userFromJson, toJson: _userToJson)
  final UserModel? approver;
  @override
  @JsonKey(name: 'requested_at')
  final String? requestedAt;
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
    return 'LeaveRequestModel(id: $id, leaveType: $leaveType, startDate: $startDate, endDate: $endDate, totalDays: $totalDays, reason: $reason, status: $status, documents: $documents, approver: $approver, requestedAt: $requestedAt, approvedAt: $approvedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LeaveRequestModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.leaveType, leaveType) ||
                other.leaveType == leaveType) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.totalDays, totalDays) ||
                other.totalDays == totalDays) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._documents, _documents) &&
            (identical(other.approver, approver) ||
                other.approver == approver) &&
            (identical(other.requestedAt, requestedAt) ||
                other.requestedAt == requestedAt) &&
            (identical(other.approvedAt, approvedAt) ||
                other.approvedAt == approvedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      leaveType,
      startDate,
      endDate,
      totalDays,
      reason,
      status,
      const DeepCollectionEquality().hash(_documents),
      approver,
      requestedAt,
      approvedAt,
      createdAt,
      updatedAt);

  /// Create a copy of LeaveRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LeaveRequestModelImplCopyWith<_$LeaveRequestModelImpl> get copyWith =>
      __$$LeaveRequestModelImplCopyWithImpl<_$LeaveRequestModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LeaveRequestModelImplToJson(
      this,
    );
  }
}

abstract class _LeaveRequestModel implements LeaveRequestModel {
  factory _LeaveRequestModel(
          {required final int id,
          @JsonKey(name: 'leave_type') final LeaveTypeModel? leaveType,
          @JsonKey(name: 'start_date') required final String startDate,
          @JsonKey(name: 'end_date') required final String endDate,
          @JsonKey(name: 'total_days') required final int totalDays,
          required final String reason,
          required final String status,
          final List<LeaveDocumentModel>? documents,
          @JsonKey(fromJson: _userFromJson, toJson: _userToJson)
          final UserModel? approver,
          @JsonKey(name: 'requested_at') final String? requestedAt,
          @JsonKey(name: 'approved_at') final String? approvedAt,
          @JsonKey(name: 'created_at') final String? createdAt,
          @JsonKey(name: 'updated_at') final String? updatedAt}) =
      _$LeaveRequestModelImpl;

  factory _LeaveRequestModel.fromJson(Map<String, dynamic> json) =
      _$LeaveRequestModelImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'leave_type')
  LeaveTypeModel? get leaveType;
  @override
  @JsonKey(name: 'start_date')
  String get startDate;
  @override
  @JsonKey(name: 'end_date')
  String get endDate;
  @override
  @JsonKey(name: 'total_days')
  int get totalDays;
  @override
  String get reason;
  @override
  String get status;
  @override
  List<LeaveDocumentModel>? get documents;
  @override
  @JsonKey(fromJson: _userFromJson, toJson: _userToJson)
  UserModel? get approver;
  @override
  @JsonKey(name: 'requested_at')
  String? get requestedAt;
  @override
  @JsonKey(name: 'approved_at')
  String? get approvedAt;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String? get updatedAt;

  /// Create a copy of LeaveRequestModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LeaveRequestModelImplCopyWith<_$LeaveRequestModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LeaveTypeModel _$LeaveTypeModelFromJson(Map<String, dynamic> json) {
  return _LeaveTypeModel.fromJson(json);
}

/// @nodoc
mixin _$LeaveTypeModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get code => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'max_days_per_year')
  int? get maxDaysPerYear => throw _privateConstructorUsedError;
  @JsonKey(name: 'requires_advance_days')
  int get requiresAdvanceDays => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;

  /// Serializes this LeaveTypeModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LeaveTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LeaveTypeModelCopyWith<LeaveTypeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeaveTypeModelCopyWith<$Res> {
  factory $LeaveTypeModelCopyWith(
          LeaveTypeModel value, $Res Function(LeaveTypeModel) then) =
      _$LeaveTypeModelCopyWithImpl<$Res, LeaveTypeModel>;
  @useResult
  $Res call(
      {int id,
      String name,
      String code,
      String? description,
      @JsonKey(name: 'max_days_per_year') int? maxDaysPerYear,
      @JsonKey(name: 'requires_advance_days') int requiresAdvanceDays,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class _$LeaveTypeModelCopyWithImpl<$Res, $Val extends LeaveTypeModel>
    implements $LeaveTypeModelCopyWith<$Res> {
  _$LeaveTypeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LeaveTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? description = freezed,
    Object? maxDaysPerYear = freezed,
    Object? requiresAdvanceDays = null,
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
      maxDaysPerYear: freezed == maxDaysPerYear
          ? _value.maxDaysPerYear
          : maxDaysPerYear // ignore: cast_nullable_to_non_nullable
              as int?,
      requiresAdvanceDays: null == requiresAdvanceDays
          ? _value.requiresAdvanceDays
          : requiresAdvanceDays // ignore: cast_nullable_to_non_nullable
              as int,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LeaveTypeModelImplCopyWith<$Res>
    implements $LeaveTypeModelCopyWith<$Res> {
  factory _$$LeaveTypeModelImplCopyWith(_$LeaveTypeModelImpl value,
          $Res Function(_$LeaveTypeModelImpl) then) =
      __$$LeaveTypeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String code,
      String? description,
      @JsonKey(name: 'max_days_per_year') int? maxDaysPerYear,
      @JsonKey(name: 'requires_advance_days') int requiresAdvanceDays,
      @JsonKey(name: 'is_active') bool isActive});
}

/// @nodoc
class __$$LeaveTypeModelImplCopyWithImpl<$Res>
    extends _$LeaveTypeModelCopyWithImpl<$Res, _$LeaveTypeModelImpl>
    implements _$$LeaveTypeModelImplCopyWith<$Res> {
  __$$LeaveTypeModelImplCopyWithImpl(
      _$LeaveTypeModelImpl _value, $Res Function(_$LeaveTypeModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LeaveTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? code = null,
    Object? description = freezed,
    Object? maxDaysPerYear = freezed,
    Object? requiresAdvanceDays = null,
    Object? isActive = null,
  }) {
    return _then(_$LeaveTypeModelImpl(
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
      maxDaysPerYear: freezed == maxDaysPerYear
          ? _value.maxDaysPerYear
          : maxDaysPerYear // ignore: cast_nullable_to_non_nullable
              as int?,
      requiresAdvanceDays: null == requiresAdvanceDays
          ? _value.requiresAdvanceDays
          : requiresAdvanceDays // ignore: cast_nullable_to_non_nullable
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
class _$LeaveTypeModelImpl implements _LeaveTypeModel {
  _$LeaveTypeModelImpl(
      {required this.id,
      required this.name,
      required this.code,
      this.description,
      @JsonKey(name: 'max_days_per_year') this.maxDaysPerYear,
      @JsonKey(name: 'requires_advance_days') required this.requiresAdvanceDays,
      @JsonKey(name: 'is_active') required this.isActive});

  factory _$LeaveTypeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LeaveTypeModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String code;
  @override
  final String? description;
  @override
  @JsonKey(name: 'max_days_per_year')
  final int? maxDaysPerYear;
  @override
  @JsonKey(name: 'requires_advance_days')
  final int requiresAdvanceDays;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;

  @override
  String toString() {
    return 'LeaveTypeModel(id: $id, name: $name, code: $code, description: $description, maxDaysPerYear: $maxDaysPerYear, requiresAdvanceDays: $requiresAdvanceDays, isActive: $isActive)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LeaveTypeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.maxDaysPerYear, maxDaysPerYear) ||
                other.maxDaysPerYear == maxDaysPerYear) &&
            (identical(other.requiresAdvanceDays, requiresAdvanceDays) ||
                other.requiresAdvanceDays == requiresAdvanceDays) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, code, description,
      maxDaysPerYear, requiresAdvanceDays, isActive);

  /// Create a copy of LeaveTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LeaveTypeModelImplCopyWith<_$LeaveTypeModelImpl> get copyWith =>
      __$$LeaveTypeModelImplCopyWithImpl<_$LeaveTypeModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LeaveTypeModelImplToJson(
      this,
    );
  }
}

abstract class _LeaveTypeModel implements LeaveTypeModel {
  factory _LeaveTypeModel(
          {required final int id,
          required final String name,
          required final String code,
          final String? description,
          @JsonKey(name: 'max_days_per_year') final int? maxDaysPerYear,
          @JsonKey(name: 'requires_advance_days')
          required final int requiresAdvanceDays,
          @JsonKey(name: 'is_active') required final bool isActive}) =
      _$LeaveTypeModelImpl;

  factory _LeaveTypeModel.fromJson(Map<String, dynamic> json) =
      _$LeaveTypeModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get code;
  @override
  String? get description;
  @override
  @JsonKey(name: 'max_days_per_year')
  int? get maxDaysPerYear;
  @override
  @JsonKey(name: 'requires_advance_days')
  int get requiresAdvanceDays;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;

  /// Create a copy of LeaveTypeModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LeaveTypeModelImplCopyWith<_$LeaveTypeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LeaveDocumentModel _$LeaveDocumentModelFromJson(Map<String, dynamic> json) {
  return _LeaveDocumentModel.fromJson(json);
}

/// @nodoc
mixin _$LeaveDocumentModel {
  int get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_name')
  String get fileName => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_path')
  String get filePath => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_type')
  String get fileType => throw _privateConstructorUsedError;
  @JsonKey(name: 'file_size')
  int get fileSize => throw _privateConstructorUsedError;
  @JsonKey(name: 'uploaded_at')
  String? get uploadedAt => throw _privateConstructorUsedError;

  /// Serializes this LeaveDocumentModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LeaveDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LeaveDocumentModelCopyWith<LeaveDocumentModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeaveDocumentModelCopyWith<$Res> {
  factory $LeaveDocumentModelCopyWith(
          LeaveDocumentModel value, $Res Function(LeaveDocumentModel) then) =
      _$LeaveDocumentModelCopyWithImpl<$Res, LeaveDocumentModel>;
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'file_name') String fileName,
      @JsonKey(name: 'file_path') String filePath,
      @JsonKey(name: 'file_type') String fileType,
      @JsonKey(name: 'file_size') int fileSize,
      @JsonKey(name: 'uploaded_at') String? uploadedAt});
}

/// @nodoc
class _$LeaveDocumentModelCopyWithImpl<$Res, $Val extends LeaveDocumentModel>
    implements $LeaveDocumentModelCopyWith<$Res> {
  _$LeaveDocumentModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LeaveDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fileName = null,
    Object? filePath = null,
    Object? fileType = null,
    Object? fileSize = null,
    Object? uploadedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
      filePath: null == filePath
          ? _value.filePath
          : filePath // ignore: cast_nullable_to_non_nullable
              as String,
      fileType: null == fileType
          ? _value.fileType
          : fileType // ignore: cast_nullable_to_non_nullable
              as String,
      fileSize: null == fileSize
          ? _value.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int,
      uploadedAt: freezed == uploadedAt
          ? _value.uploadedAt
          : uploadedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LeaveDocumentModelImplCopyWith<$Res>
    implements $LeaveDocumentModelCopyWith<$Res> {
  factory _$$LeaveDocumentModelImplCopyWith(_$LeaveDocumentModelImpl value,
          $Res Function(_$LeaveDocumentModelImpl) then) =
      __$$LeaveDocumentModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      @JsonKey(name: 'file_name') String fileName,
      @JsonKey(name: 'file_path') String filePath,
      @JsonKey(name: 'file_type') String fileType,
      @JsonKey(name: 'file_size') int fileSize,
      @JsonKey(name: 'uploaded_at') String? uploadedAt});
}

/// @nodoc
class __$$LeaveDocumentModelImplCopyWithImpl<$Res>
    extends _$LeaveDocumentModelCopyWithImpl<$Res, _$LeaveDocumentModelImpl>
    implements _$$LeaveDocumentModelImplCopyWith<$Res> {
  __$$LeaveDocumentModelImplCopyWithImpl(_$LeaveDocumentModelImpl _value,
      $Res Function(_$LeaveDocumentModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LeaveDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fileName = null,
    Object? filePath = null,
    Object? fileType = null,
    Object? fileSize = null,
    Object? uploadedAt = freezed,
  }) {
    return _then(_$LeaveDocumentModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      fileName: null == fileName
          ? _value.fileName
          : fileName // ignore: cast_nullable_to_non_nullable
              as String,
      filePath: null == filePath
          ? _value.filePath
          : filePath // ignore: cast_nullable_to_non_nullable
              as String,
      fileType: null == fileType
          ? _value.fileType
          : fileType // ignore: cast_nullable_to_non_nullable
              as String,
      fileSize: null == fileSize
          ? _value.fileSize
          : fileSize // ignore: cast_nullable_to_non_nullable
              as int,
      uploadedAt: freezed == uploadedAt
          ? _value.uploadedAt
          : uploadedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LeaveDocumentModelImpl implements _LeaveDocumentModel {
  _$LeaveDocumentModelImpl(
      {required this.id,
      @JsonKey(name: 'file_name') required this.fileName,
      @JsonKey(name: 'file_path') required this.filePath,
      @JsonKey(name: 'file_type') required this.fileType,
      @JsonKey(name: 'file_size') required this.fileSize,
      @JsonKey(name: 'uploaded_at') this.uploadedAt});

  factory _$LeaveDocumentModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LeaveDocumentModelImplFromJson(json);

  @override
  final int id;
  @override
  @JsonKey(name: 'file_name')
  final String fileName;
  @override
  @JsonKey(name: 'file_path')
  final String filePath;
  @override
  @JsonKey(name: 'file_type')
  final String fileType;
  @override
  @JsonKey(name: 'file_size')
  final int fileSize;
  @override
  @JsonKey(name: 'uploaded_at')
  final String? uploadedAt;

  @override
  String toString() {
    return 'LeaveDocumentModel(id: $id, fileName: $fileName, filePath: $filePath, fileType: $fileType, fileSize: $fileSize, uploadedAt: $uploadedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LeaveDocumentModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.filePath, filePath) ||
                other.filePath == filePath) &&
            (identical(other.fileType, fileType) ||
                other.fileType == fileType) &&
            (identical(other.fileSize, fileSize) ||
                other.fileSize == fileSize) &&
            (identical(other.uploadedAt, uploadedAt) ||
                other.uploadedAt == uploadedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, fileName, filePath, fileType, fileSize, uploadedAt);

  /// Create a copy of LeaveDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LeaveDocumentModelImplCopyWith<_$LeaveDocumentModelImpl> get copyWith =>
      __$$LeaveDocumentModelImplCopyWithImpl<_$LeaveDocumentModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LeaveDocumentModelImplToJson(
      this,
    );
  }
}

abstract class _LeaveDocumentModel implements LeaveDocumentModel {
  factory _LeaveDocumentModel(
          {required final int id,
          @JsonKey(name: 'file_name') required final String fileName,
          @JsonKey(name: 'file_path') required final String filePath,
          @JsonKey(name: 'file_type') required final String fileType,
          @JsonKey(name: 'file_size') required final int fileSize,
          @JsonKey(name: 'uploaded_at') final String? uploadedAt}) =
      _$LeaveDocumentModelImpl;

  factory _LeaveDocumentModel.fromJson(Map<String, dynamic> json) =
      _$LeaveDocumentModelImpl.fromJson;

  @override
  int get id;
  @override
  @JsonKey(name: 'file_name')
  String get fileName;
  @override
  @JsonKey(name: 'file_path')
  String get filePath;
  @override
  @JsonKey(name: 'file_type')
  String get fileType;
  @override
  @JsonKey(name: 'file_size')
  int get fileSize;
  @override
  @JsonKey(name: 'uploaded_at')
  String? get uploadedAt;

  /// Create a copy of LeaveDocumentModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LeaveDocumentModelImplCopyWith<_$LeaveDocumentModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateLeaveRequest _$CreateLeaveRequestFromJson(Map<String, dynamic> json) {
  return _CreateLeaveRequest.fromJson(json);
}

/// @nodoc
mixin _$CreateLeaveRequest {
  @JsonKey(name: 'leave_type_id')
  int get leaveTypeId => throw _privateConstructorUsedError;
  @JsonKey(name: 'start_date')
  String get startDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'end_date')
  String get endDate => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;

  /// Serializes this CreateLeaveRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateLeaveRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateLeaveRequestCopyWith<CreateLeaveRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateLeaveRequestCopyWith<$Res> {
  factory $CreateLeaveRequestCopyWith(
          CreateLeaveRequest value, $Res Function(CreateLeaveRequest) then) =
      _$CreateLeaveRequestCopyWithImpl<$Res, CreateLeaveRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'leave_type_id') int leaveTypeId,
      @JsonKey(name: 'start_date') String startDate,
      @JsonKey(name: 'end_date') String endDate,
      String reason});
}

/// @nodoc
class _$CreateLeaveRequestCopyWithImpl<$Res, $Val extends CreateLeaveRequest>
    implements $CreateLeaveRequestCopyWith<$Res> {
  _$CreateLeaveRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateLeaveRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leaveTypeId = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? reason = null,
  }) {
    return _then(_value.copyWith(
      leaveTypeId: null == leaveTypeId
          ? _value.leaveTypeId
          : leaveTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateLeaveRequestImplCopyWith<$Res>
    implements $CreateLeaveRequestCopyWith<$Res> {
  factory _$$CreateLeaveRequestImplCopyWith(_$CreateLeaveRequestImpl value,
          $Res Function(_$CreateLeaveRequestImpl) then) =
      __$$CreateLeaveRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'leave_type_id') int leaveTypeId,
      @JsonKey(name: 'start_date') String startDate,
      @JsonKey(name: 'end_date') String endDate,
      String reason});
}

/// @nodoc
class __$$CreateLeaveRequestImplCopyWithImpl<$Res>
    extends _$CreateLeaveRequestCopyWithImpl<$Res, _$CreateLeaveRequestImpl>
    implements _$$CreateLeaveRequestImplCopyWith<$Res> {
  __$$CreateLeaveRequestImplCopyWithImpl(_$CreateLeaveRequestImpl _value,
      $Res Function(_$CreateLeaveRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateLeaveRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leaveTypeId = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? reason = null,
  }) {
    return _then(_$CreateLeaveRequestImpl(
      leaveTypeId: null == leaveTypeId
          ? _value.leaveTypeId
          : leaveTypeId // ignore: cast_nullable_to_non_nullable
              as int,
      startDate: null == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as String,
      endDate: null == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as String,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateLeaveRequestImpl implements _CreateLeaveRequest {
  _$CreateLeaveRequestImpl(
      {@JsonKey(name: 'leave_type_id') required this.leaveTypeId,
      @JsonKey(name: 'start_date') required this.startDate,
      @JsonKey(name: 'end_date') required this.endDate,
      required this.reason});

  factory _$CreateLeaveRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateLeaveRequestImplFromJson(json);

  @override
  @JsonKey(name: 'leave_type_id')
  final int leaveTypeId;
  @override
  @JsonKey(name: 'start_date')
  final String startDate;
  @override
  @JsonKey(name: 'end_date')
  final String endDate;
  @override
  final String reason;

  @override
  String toString() {
    return 'CreateLeaveRequest(leaveTypeId: $leaveTypeId, startDate: $startDate, endDate: $endDate, reason: $reason)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateLeaveRequestImpl &&
            (identical(other.leaveTypeId, leaveTypeId) ||
                other.leaveTypeId == leaveTypeId) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, leaveTypeId, startDate, endDate, reason);

  /// Create a copy of CreateLeaveRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateLeaveRequestImplCopyWith<_$CreateLeaveRequestImpl> get copyWith =>
      __$$CreateLeaveRequestImplCopyWithImpl<_$CreateLeaveRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateLeaveRequestImplToJson(
      this,
    );
  }
}

abstract class _CreateLeaveRequest implements CreateLeaveRequest {
  factory _CreateLeaveRequest(
      {@JsonKey(name: 'leave_type_id') required final int leaveTypeId,
      @JsonKey(name: 'start_date') required final String startDate,
      @JsonKey(name: 'end_date') required final String endDate,
      required final String reason}) = _$CreateLeaveRequestImpl;

  factory _CreateLeaveRequest.fromJson(Map<String, dynamic> json) =
      _$CreateLeaveRequestImpl.fromJson;

  @override
  @JsonKey(name: 'leave_type_id')
  int get leaveTypeId;
  @override
  @JsonKey(name: 'start_date')
  String get startDate;
  @override
  @JsonKey(name: 'end_date')
  String get endDate;
  @override
  String get reason;

  /// Create a copy of CreateLeaveRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateLeaveRequestImplCopyWith<_$CreateLeaveRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LeaveBalanceModel _$LeaveBalanceModelFromJson(Map<String, dynamic> json) {
  return _LeaveBalanceModel.fromJson(json);
}

/// @nodoc
mixin _$LeaveBalanceModel {
  @JsonKey(name: 'leave_type')
  LeaveTypeModel get leaveType => throw _privateConstructorUsedError;
  @JsonKey(name: 'max_days')
  int get maxDays => throw _privateConstructorUsedError;
  @JsonKey(name: 'used_days')
  int get usedDays => throw _privateConstructorUsedError;
  @JsonKey(name: 'remaining_days')
  int get remainingDays => throw _privateConstructorUsedError;

  /// Serializes this LeaveBalanceModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LeaveBalanceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LeaveBalanceModelCopyWith<LeaveBalanceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LeaveBalanceModelCopyWith<$Res> {
  factory $LeaveBalanceModelCopyWith(
          LeaveBalanceModel value, $Res Function(LeaveBalanceModel) then) =
      _$LeaveBalanceModelCopyWithImpl<$Res, LeaveBalanceModel>;
  @useResult
  $Res call(
      {@JsonKey(name: 'leave_type') LeaveTypeModel leaveType,
      @JsonKey(name: 'max_days') int maxDays,
      @JsonKey(name: 'used_days') int usedDays,
      @JsonKey(name: 'remaining_days') int remainingDays});

  $LeaveTypeModelCopyWith<$Res> get leaveType;
}

/// @nodoc
class _$LeaveBalanceModelCopyWithImpl<$Res, $Val extends LeaveBalanceModel>
    implements $LeaveBalanceModelCopyWith<$Res> {
  _$LeaveBalanceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LeaveBalanceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leaveType = null,
    Object? maxDays = null,
    Object? usedDays = null,
    Object? remainingDays = null,
  }) {
    return _then(_value.copyWith(
      leaveType: null == leaveType
          ? _value.leaveType
          : leaveType // ignore: cast_nullable_to_non_nullable
              as LeaveTypeModel,
      maxDays: null == maxDays
          ? _value.maxDays
          : maxDays // ignore: cast_nullable_to_non_nullable
              as int,
      usedDays: null == usedDays
          ? _value.usedDays
          : usedDays // ignore: cast_nullable_to_non_nullable
              as int,
      remainingDays: null == remainingDays
          ? _value.remainingDays
          : remainingDays // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }

  /// Create a copy of LeaveBalanceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LeaveTypeModelCopyWith<$Res> get leaveType {
    return $LeaveTypeModelCopyWith<$Res>(_value.leaveType, (value) {
      return _then(_value.copyWith(leaveType: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LeaveBalanceModelImplCopyWith<$Res>
    implements $LeaveBalanceModelCopyWith<$Res> {
  factory _$$LeaveBalanceModelImplCopyWith(_$LeaveBalanceModelImpl value,
          $Res Function(_$LeaveBalanceModelImpl) then) =
      __$$LeaveBalanceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'leave_type') LeaveTypeModel leaveType,
      @JsonKey(name: 'max_days') int maxDays,
      @JsonKey(name: 'used_days') int usedDays,
      @JsonKey(name: 'remaining_days') int remainingDays});

  @override
  $LeaveTypeModelCopyWith<$Res> get leaveType;
}

/// @nodoc
class __$$LeaveBalanceModelImplCopyWithImpl<$Res>
    extends _$LeaveBalanceModelCopyWithImpl<$Res, _$LeaveBalanceModelImpl>
    implements _$$LeaveBalanceModelImplCopyWith<$Res> {
  __$$LeaveBalanceModelImplCopyWithImpl(_$LeaveBalanceModelImpl _value,
      $Res Function(_$LeaveBalanceModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LeaveBalanceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? leaveType = null,
    Object? maxDays = null,
    Object? usedDays = null,
    Object? remainingDays = null,
  }) {
    return _then(_$LeaveBalanceModelImpl(
      leaveType: null == leaveType
          ? _value.leaveType
          : leaveType // ignore: cast_nullable_to_non_nullable
              as LeaveTypeModel,
      maxDays: null == maxDays
          ? _value.maxDays
          : maxDays // ignore: cast_nullable_to_non_nullable
              as int,
      usedDays: null == usedDays
          ? _value.usedDays
          : usedDays // ignore: cast_nullable_to_non_nullable
              as int,
      remainingDays: null == remainingDays
          ? _value.remainingDays
          : remainingDays // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LeaveBalanceModelImpl implements _LeaveBalanceModel {
  _$LeaveBalanceModelImpl(
      {@JsonKey(name: 'leave_type') required this.leaveType,
      @JsonKey(name: 'max_days') required this.maxDays,
      @JsonKey(name: 'used_days') required this.usedDays,
      @JsonKey(name: 'remaining_days') required this.remainingDays});

  factory _$LeaveBalanceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LeaveBalanceModelImplFromJson(json);

  @override
  @JsonKey(name: 'leave_type')
  final LeaveTypeModel leaveType;
  @override
  @JsonKey(name: 'max_days')
  final int maxDays;
  @override
  @JsonKey(name: 'used_days')
  final int usedDays;
  @override
  @JsonKey(name: 'remaining_days')
  final int remainingDays;

  @override
  String toString() {
    return 'LeaveBalanceModel(leaveType: $leaveType, maxDays: $maxDays, usedDays: $usedDays, remainingDays: $remainingDays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LeaveBalanceModelImpl &&
            (identical(other.leaveType, leaveType) ||
                other.leaveType == leaveType) &&
            (identical(other.maxDays, maxDays) || other.maxDays == maxDays) &&
            (identical(other.usedDays, usedDays) ||
                other.usedDays == usedDays) &&
            (identical(other.remainingDays, remainingDays) ||
                other.remainingDays == remainingDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, leaveType, maxDays, usedDays, remainingDays);

  /// Create a copy of LeaveBalanceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LeaveBalanceModelImplCopyWith<_$LeaveBalanceModelImpl> get copyWith =>
      __$$LeaveBalanceModelImplCopyWithImpl<_$LeaveBalanceModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LeaveBalanceModelImplToJson(
      this,
    );
  }
}

abstract class _LeaveBalanceModel implements LeaveBalanceModel {
  factory _LeaveBalanceModel(
          {@JsonKey(name: 'leave_type') required final LeaveTypeModel leaveType,
          @JsonKey(name: 'max_days') required final int maxDays,
          @JsonKey(name: 'used_days') required final int usedDays,
          @JsonKey(name: 'remaining_days') required final int remainingDays}) =
      _$LeaveBalanceModelImpl;

  factory _LeaveBalanceModel.fromJson(Map<String, dynamic> json) =
      _$LeaveBalanceModelImpl.fromJson;

  @override
  @JsonKey(name: 'leave_type')
  LeaveTypeModel get leaveType;
  @override
  @JsonKey(name: 'max_days')
  int get maxDays;
  @override
  @JsonKey(name: 'used_days')
  int get usedDays;
  @override
  @JsonKey(name: 'remaining_days')
  int get remainingDays;

  /// Create a copy of LeaveBalanceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LeaveBalanceModelImplCopyWith<_$LeaveBalanceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
