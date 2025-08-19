// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserModel _$UserModelFromJson(Map<String, dynamic> json) {
  return _UserModel.fromJson(json);
}

/// @nodoc
mixin _$UserModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'employee_id')
  String get employeeId => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get position => throw _privateConstructorUsedError;
  String? get department => throw _privateConstructorUsedError;
  @JsonKey(name: 'hire_date')
  String? get hireDate => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_active')
  bool get isActive => throw _privateConstructorUsedError;
  @JsonKey(name: 'avatar_url')
  String? get avatarUrl => throw _privateConstructorUsedError;
  List<RoleModel>? get roles => throw _privateConstructorUsedError;
  @JsonKey(name: 'work_schedule')
  WorkScheduleModel? get workSchedule => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserModelCopyWith<UserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) then) =
      _$UserModelCopyWithImpl<$Res, UserModel>;
  @useResult
  $Res call(
      {int id,
      String name,
      String email,
      @JsonKey(name: 'employee_id') String employeeId,
      String? phone,
      String? position,
      String? department,
      @JsonKey(name: 'hire_date') String? hireDate,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'avatar_url') String? avatarUrl,
      List<RoleModel>? roles,
      @JsonKey(name: 'work_schedule') WorkScheduleModel? workSchedule,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt});

  $WorkScheduleModelCopyWith<$Res>? get workSchedule;
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res, $Val extends UserModel>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? employeeId = null,
    Object? phone = freezed,
    Object? position = freezed,
    Object? department = freezed,
    Object? hireDate = freezed,
    Object? isActive = null,
    Object? avatarUrl = freezed,
    Object? roles = freezed,
    Object? workSchedule = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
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
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      employeeId: null == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as String,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      position: freezed == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as String?,
      department: freezed == department
          ? _value.department
          : department // ignore: cast_nullable_to_non_nullable
              as String?,
      hireDate: freezed == hireDate
          ? _value.hireDate
          : hireDate // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      roles: freezed == roles
          ? _value.roles
          : roles // ignore: cast_nullable_to_non_nullable
              as List<RoleModel>?,
      workSchedule: freezed == workSchedule
          ? _value.workSchedule
          : workSchedule // ignore: cast_nullable_to_non_nullable
              as WorkScheduleModel?,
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

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $WorkScheduleModelCopyWith<$Res>? get workSchedule {
    if (_value.workSchedule == null) {
      return null;
    }

    return $WorkScheduleModelCopyWith<$Res>(_value.workSchedule!, (value) {
      return _then(_value.copyWith(workSchedule: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserModelImplCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$$UserModelImplCopyWith(
          _$UserModelImpl value, $Res Function(_$UserModelImpl) then) =
      __$$UserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      String email,
      @JsonKey(name: 'employee_id') String employeeId,
      String? phone,
      String? position,
      String? department,
      @JsonKey(name: 'hire_date') String? hireDate,
      @JsonKey(name: 'is_active') bool isActive,
      @JsonKey(name: 'avatar_url') String? avatarUrl,
      List<RoleModel>? roles,
      @JsonKey(name: 'work_schedule') WorkScheduleModel? workSchedule,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt});

  @override
  $WorkScheduleModelCopyWith<$Res>? get workSchedule;
}

/// @nodoc
class __$$UserModelImplCopyWithImpl<$Res>
    extends _$UserModelCopyWithImpl<$Res, _$UserModelImpl>
    implements _$$UserModelImplCopyWith<$Res> {
  __$$UserModelImplCopyWithImpl(
      _$UserModelImpl _value, $Res Function(_$UserModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? email = null,
    Object? employeeId = null,
    Object? phone = freezed,
    Object? position = freezed,
    Object? department = freezed,
    Object? hireDate = freezed,
    Object? isActive = null,
    Object? avatarUrl = freezed,
    Object? roles = freezed,
    Object? workSchedule = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$UserModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      employeeId: null == employeeId
          ? _value.employeeId
          : employeeId // ignore: cast_nullable_to_non_nullable
              as String,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      position: freezed == position
          ? _value.position
          : position // ignore: cast_nullable_to_non_nullable
              as String?,
      department: freezed == department
          ? _value.department
          : department // ignore: cast_nullable_to_non_nullable
              as String?,
      hireDate: freezed == hireDate
          ? _value.hireDate
          : hireDate // ignore: cast_nullable_to_non_nullable
              as String?,
      isActive: null == isActive
          ? _value.isActive
          : isActive // ignore: cast_nullable_to_non_nullable
              as bool,
      avatarUrl: freezed == avatarUrl
          ? _value.avatarUrl
          : avatarUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      roles: freezed == roles
          ? _value._roles
          : roles // ignore: cast_nullable_to_non_nullable
              as List<RoleModel>?,
      workSchedule: freezed == workSchedule
          ? _value.workSchedule
          : workSchedule // ignore: cast_nullable_to_non_nullable
              as WorkScheduleModel?,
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
class _$UserModelImpl implements _UserModel {
  _$UserModelImpl(
      {required this.id,
      required this.name,
      required this.email,
      @JsonKey(name: 'employee_id') required this.employeeId,
      this.phone,
      this.position,
      this.department,
      @JsonKey(name: 'hire_date') this.hireDate,
      @JsonKey(name: 'is_active') required this.isActive,
      @JsonKey(name: 'avatar_url') this.avatarUrl,
      final List<RoleModel>? roles,
      @JsonKey(name: 'work_schedule') this.workSchedule,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt})
      : _roles = roles;

  factory _$UserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String email;
  @override
  @JsonKey(name: 'employee_id')
  final String employeeId;
  @override
  final String? phone;
  @override
  final String? position;
  @override
  final String? department;
  @override
  @JsonKey(name: 'hire_date')
  final String? hireDate;
  @override
  @JsonKey(name: 'is_active')
  final bool isActive;
  @override
  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;
  final List<RoleModel>? _roles;
  @override
  List<RoleModel>? get roles {
    final value = _roles;
    if (value == null) return null;
    if (_roles is EqualUnmodifiableListView) return _roles;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  @JsonKey(name: 'work_schedule')
  final WorkScheduleModel? workSchedule;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  @override
  String toString() {
    return 'UserModel(id: $id, name: $name, email: $email, employeeId: $employeeId, phone: $phone, position: $position, department: $department, hireDate: $hireDate, isActive: $isActive, avatarUrl: $avatarUrl, roles: $roles, workSchedule: $workSchedule, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.employeeId, employeeId) ||
                other.employeeId == employeeId) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.position, position) ||
                other.position == position) &&
            (identical(other.department, department) ||
                other.department == department) &&
            (identical(other.hireDate, hireDate) ||
                other.hireDate == hireDate) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.avatarUrl, avatarUrl) ||
                other.avatarUrl == avatarUrl) &&
            const DeepCollectionEquality().equals(other._roles, _roles) &&
            (identical(other.workSchedule, workSchedule) ||
                other.workSchedule == workSchedule) &&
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
      name,
      email,
      employeeId,
      phone,
      position,
      department,
      hireDate,
      isActive,
      avatarUrl,
      const DeepCollectionEquality().hash(_roles),
      workSchedule,
      createdAt,
      updatedAt);

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      __$$UserModelImplCopyWithImpl<_$UserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserModelImplToJson(
      this,
    );
  }
}

abstract class _UserModel implements UserModel {
  factory _UserModel(
      {required final int id,
      required final String name,
      required final String email,
      @JsonKey(name: 'employee_id') required final String employeeId,
      final String? phone,
      final String? position,
      final String? department,
      @JsonKey(name: 'hire_date') final String? hireDate,
      @JsonKey(name: 'is_active') required final bool isActive,
      @JsonKey(name: 'avatar_url') final String? avatarUrl,
      final List<RoleModel>? roles,
      @JsonKey(name: 'work_schedule') final WorkScheduleModel? workSchedule,
      @JsonKey(name: 'created_at') final String? createdAt,
      @JsonKey(name: 'updated_at') final String? updatedAt}) = _$UserModelImpl;

  factory _UserModel.fromJson(Map<String, dynamic> json) =
      _$UserModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String get email;
  @override
  @JsonKey(name: 'employee_id')
  String get employeeId;
  @override
  String? get phone;
  @override
  String? get position;
  @override
  String? get department;
  @override
  @JsonKey(name: 'hire_date')
  String? get hireDate;
  @override
  @JsonKey(name: 'is_active')
  bool get isActive;
  @override
  @JsonKey(name: 'avatar_url')
  String? get avatarUrl;
  @override
  List<RoleModel>? get roles;
  @override
  @JsonKey(name: 'work_schedule')
  WorkScheduleModel? get workSchedule;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String? get updatedAt;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

RoleModel _$RoleModelFromJson(Map<String, dynamic> json) {
  return _RoleModel.fromJson(json);
}

/// @nodoc
mixin _$RoleModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;

  /// Serializes this RoleModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RoleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RoleModelCopyWith<RoleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RoleModelCopyWith<$Res> {
  factory $RoleModelCopyWith(RoleModel value, $Res Function(RoleModel) then) =
      _$RoleModelCopyWithImpl<$Res, RoleModel>;
  @useResult
  $Res call({int id, String name, String? description});
}

/// @nodoc
class _$RoleModelCopyWithImpl<$Res, $Val extends RoleModel>
    implements $RoleModelCopyWith<$Res> {
  _$RoleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RoleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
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
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RoleModelImplCopyWith<$Res>
    implements $RoleModelCopyWith<$Res> {
  factory _$$RoleModelImplCopyWith(
          _$RoleModelImpl value, $Res Function(_$RoleModelImpl) then) =
      __$$RoleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String? description});
}

/// @nodoc
class __$$RoleModelImplCopyWithImpl<$Res>
    extends _$RoleModelCopyWithImpl<$Res, _$RoleModelImpl>
    implements _$$RoleModelImplCopyWith<$Res> {
  __$$RoleModelImplCopyWithImpl(
      _$RoleModelImpl _value, $Res Function(_$RoleModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of RoleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = freezed,
  }) {
    return _then(_$RoleModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RoleModelImpl implements _RoleModel {
  _$RoleModelImpl({required this.id, required this.name, this.description});

  factory _$RoleModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$RoleModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String? description;

  @override
  String toString() {
    return 'RoleModel(id: $id, name: $name, description: $description)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RoleModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, description);

  /// Create a copy of RoleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RoleModelImplCopyWith<_$RoleModelImpl> get copyWith =>
      __$$RoleModelImplCopyWithImpl<_$RoleModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RoleModelImplToJson(
      this,
    );
  }
}

abstract class _RoleModel implements RoleModel {
  factory _RoleModel(
      {required final int id,
      required final String name,
      final String? description}) = _$RoleModelImpl;

  factory _RoleModel.fromJson(Map<String, dynamic> json) =
      _$RoleModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String? get description;

  /// Create a copy of RoleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RoleModelImplCopyWith<_$RoleModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkScheduleModel _$WorkScheduleModelFromJson(Map<String, dynamic> json) {
  return _WorkScheduleModel.fromJson(json);
}

/// @nodoc
mixin _$WorkScheduleModel {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'work_schedule_days')
  List<WorkScheduleDayModel>? get workScheduleDays =>
      throw _privateConstructorUsedError;

  /// Serializes this WorkScheduleModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkScheduleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkScheduleModelCopyWith<WorkScheduleModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkScheduleModelCopyWith<$Res> {
  factory $WorkScheduleModelCopyWith(
          WorkScheduleModel value, $Res Function(WorkScheduleModel) then) =
      _$WorkScheduleModelCopyWithImpl<$Res, WorkScheduleModel>;
  @useResult
  $Res call(
      {int id,
      String name,
      @JsonKey(name: 'work_schedule_days')
      List<WorkScheduleDayModel>? workScheduleDays});
}

/// @nodoc
class _$WorkScheduleModelCopyWithImpl<$Res, $Val extends WorkScheduleModel>
    implements $WorkScheduleModelCopyWith<$Res> {
  _$WorkScheduleModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkScheduleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? workScheduleDays = freezed,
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
      workScheduleDays: freezed == workScheduleDays
          ? _value.workScheduleDays
          : workScheduleDays // ignore: cast_nullable_to_non_nullable
              as List<WorkScheduleDayModel>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkScheduleModelImplCopyWith<$Res>
    implements $WorkScheduleModelCopyWith<$Res> {
  factory _$$WorkScheduleModelImplCopyWith(_$WorkScheduleModelImpl value,
          $Res Function(_$WorkScheduleModelImpl) then) =
      __$$WorkScheduleModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      @JsonKey(name: 'work_schedule_days')
      List<WorkScheduleDayModel>? workScheduleDays});
}

/// @nodoc
class __$$WorkScheduleModelImplCopyWithImpl<$Res>
    extends _$WorkScheduleModelCopyWithImpl<$Res, _$WorkScheduleModelImpl>
    implements _$$WorkScheduleModelImplCopyWith<$Res> {
  __$$WorkScheduleModelImplCopyWithImpl(_$WorkScheduleModelImpl _value,
      $Res Function(_$WorkScheduleModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkScheduleModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? workScheduleDays = freezed,
  }) {
    return _then(_$WorkScheduleModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      workScheduleDays: freezed == workScheduleDays
          ? _value._workScheduleDays
          : workScheduleDays // ignore: cast_nullable_to_non_nullable
              as List<WorkScheduleDayModel>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkScheduleModelImpl implements _WorkScheduleModel {
  _$WorkScheduleModelImpl(
      {required this.id,
      required this.name,
      @JsonKey(name: 'work_schedule_days')
      final List<WorkScheduleDayModel>? workScheduleDays})
      : _workScheduleDays = workScheduleDays;

  factory _$WorkScheduleModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkScheduleModelImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  final List<WorkScheduleDayModel>? _workScheduleDays;
  @override
  @JsonKey(name: 'work_schedule_days')
  List<WorkScheduleDayModel>? get workScheduleDays {
    final value = _workScheduleDays;
    if (value == null) return null;
    if (_workScheduleDays is EqualUnmodifiableListView)
      return _workScheduleDays;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'WorkScheduleModel(id: $id, name: $name, workScheduleDays: $workScheduleDays)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkScheduleModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality()
                .equals(other._workScheduleDays, _workScheduleDays));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name,
      const DeepCollectionEquality().hash(_workScheduleDays));

  /// Create a copy of WorkScheduleModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkScheduleModelImplCopyWith<_$WorkScheduleModelImpl> get copyWith =>
      __$$WorkScheduleModelImplCopyWithImpl<_$WorkScheduleModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkScheduleModelImplToJson(
      this,
    );
  }
}

abstract class _WorkScheduleModel implements WorkScheduleModel {
  factory _WorkScheduleModel(
          {required final int id,
          required final String name,
          @JsonKey(name: 'work_schedule_days')
          final List<WorkScheduleDayModel>? workScheduleDays}) =
      _$WorkScheduleModelImpl;

  factory _WorkScheduleModel.fromJson(Map<String, dynamic> json) =
      _$WorkScheduleModelImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  @JsonKey(name: 'work_schedule_days')
  List<WorkScheduleDayModel>? get workScheduleDays;

  /// Create a copy of WorkScheduleModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkScheduleModelImplCopyWith<_$WorkScheduleModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

WorkScheduleDayModel _$WorkScheduleDayModelFromJson(Map<String, dynamic> json) {
  return _WorkScheduleDayModel.fromJson(json);
}

/// @nodoc
mixin _$WorkScheduleDayModel {
  int get id => throw _privateConstructorUsedError;
  String get day => throw _privateConstructorUsedError;
  @JsonKey(name: 'start_time')
  String get startTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'end_time')
  String get endTime => throw _privateConstructorUsedError;
  @JsonKey(name: 'is_off')
  bool get isOff => throw _privateConstructorUsedError;

  /// Serializes this WorkScheduleDayModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WorkScheduleDayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WorkScheduleDayModelCopyWith<WorkScheduleDayModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WorkScheduleDayModelCopyWith<$Res> {
  factory $WorkScheduleDayModelCopyWith(WorkScheduleDayModel value,
          $Res Function(WorkScheduleDayModel) then) =
      _$WorkScheduleDayModelCopyWithImpl<$Res, WorkScheduleDayModel>;
  @useResult
  $Res call(
      {int id,
      String day,
      @JsonKey(name: 'start_time') String startTime,
      @JsonKey(name: 'end_time') String endTime,
      @JsonKey(name: 'is_off') bool isOff});
}

/// @nodoc
class _$WorkScheduleDayModelCopyWithImpl<$Res,
        $Val extends WorkScheduleDayModel>
    implements $WorkScheduleDayModelCopyWith<$Res> {
  _$WorkScheduleDayModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WorkScheduleDayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? day = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? isOff = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as String,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String,
      isOff: null == isOff
          ? _value.isOff
          : isOff // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WorkScheduleDayModelImplCopyWith<$Res>
    implements $WorkScheduleDayModelCopyWith<$Res> {
  factory _$$WorkScheduleDayModelImplCopyWith(_$WorkScheduleDayModelImpl value,
          $Res Function(_$WorkScheduleDayModelImpl) then) =
      __$$WorkScheduleDayModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String day,
      @JsonKey(name: 'start_time') String startTime,
      @JsonKey(name: 'end_time') String endTime,
      @JsonKey(name: 'is_off') bool isOff});
}

/// @nodoc
class __$$WorkScheduleDayModelImplCopyWithImpl<$Res>
    extends _$WorkScheduleDayModelCopyWithImpl<$Res, _$WorkScheduleDayModelImpl>
    implements _$$WorkScheduleDayModelImplCopyWith<$Res> {
  __$$WorkScheduleDayModelImplCopyWithImpl(_$WorkScheduleDayModelImpl _value,
      $Res Function(_$WorkScheduleDayModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of WorkScheduleDayModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? day = null,
    Object? startTime = null,
    Object? endTime = null,
    Object? isOff = null,
  }) {
    return _then(_$WorkScheduleDayModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as String,
      startTime: null == startTime
          ? _value.startTime
          : startTime // ignore: cast_nullable_to_non_nullable
              as String,
      endTime: null == endTime
          ? _value.endTime
          : endTime // ignore: cast_nullable_to_non_nullable
              as String,
      isOff: null == isOff
          ? _value.isOff
          : isOff // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WorkScheduleDayModelImpl implements _WorkScheduleDayModel {
  _$WorkScheduleDayModelImpl(
      {required this.id,
      required this.day,
      @JsonKey(name: 'start_time') required this.startTime,
      @JsonKey(name: 'end_time') required this.endTime,
      @JsonKey(name: 'is_off') required this.isOff});

  factory _$WorkScheduleDayModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$WorkScheduleDayModelImplFromJson(json);

  @override
  final int id;
  @override
  final String day;
  @override
  @JsonKey(name: 'start_time')
  final String startTime;
  @override
  @JsonKey(name: 'end_time')
  final String endTime;
  @override
  @JsonKey(name: 'is_off')
  final bool isOff;

  @override
  String toString() {
    return 'WorkScheduleDayModel(id: $id, day: $day, startTime: $startTime, endTime: $endTime, isOff: $isOff)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WorkScheduleDayModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.startTime, startTime) ||
                other.startTime == startTime) &&
            (identical(other.endTime, endTime) || other.endTime == endTime) &&
            (identical(other.isOff, isOff) || other.isOff == isOff));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, day, startTime, endTime, isOff);

  /// Create a copy of WorkScheduleDayModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WorkScheduleDayModelImplCopyWith<_$WorkScheduleDayModelImpl>
      get copyWith =>
          __$$WorkScheduleDayModelImplCopyWithImpl<_$WorkScheduleDayModelImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WorkScheduleDayModelImplToJson(
      this,
    );
  }
}

abstract class _WorkScheduleDayModel implements WorkScheduleDayModel {
  factory _WorkScheduleDayModel(
          {required final int id,
          required final String day,
          @JsonKey(name: 'start_time') required final String startTime,
          @JsonKey(name: 'end_time') required final String endTime,
          @JsonKey(name: 'is_off') required final bool isOff}) =
      _$WorkScheduleDayModelImpl;

  factory _WorkScheduleDayModel.fromJson(Map<String, dynamic> json) =
      _$WorkScheduleDayModelImpl.fromJson;

  @override
  int get id;
  @override
  String get day;
  @override
  @JsonKey(name: 'start_time')
  String get startTime;
  @override
  @JsonKey(name: 'end_time')
  String get endTime;
  @override
  @JsonKey(name: 'is_off')
  bool get isOff;

  /// Create a copy of WorkScheduleDayModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WorkScheduleDayModelImplCopyWith<_$WorkScheduleDayModelImpl>
      get copyWith => throw _privateConstructorUsedError;
}
