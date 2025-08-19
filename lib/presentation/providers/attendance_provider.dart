import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../domain/entities/attendance.dart';
import '../../domain/repositories/attendance_repository.dart';
import '../../domain/usecases/attendance/check_in_usecase.dart';
import '../../domain/usecases/attendance/check_out_usecase.dart';

enum AttendanceStatus { initial, loading, loaded, error }

class AttendanceProvider with ChangeNotifier {
  final AttendanceRepository _repository;
  late final CheckInUseCase _checkInUseCase;
  late final CheckOutUseCase _checkOutUseCase;

  AttendanceProvider(this._repository) {
    _checkInUseCase = CheckInUseCase(_repository);
    _checkOutUseCase = CheckOutUseCase(_repository);
  }

  // Attendance states
  AttendanceStatus _status = AttendanceStatus.initial;
  Attendance? _todayAttendance;
  List<Attendance> _attendanceHistory = [];
  List<AttendanceType> _attendanceTypes = [];
  List<Office> _offices = [];
  List<RollCallLocation> _rollCallLocations = [];
  String? _errorMessage;
  bool _isLoading = false;
  bool _hasMoreData = true;
  int _currentPage = 1;

  // Location states
  Position? _currentPosition;
  bool _isLoadingLocation = false;
  bool _isLocationInitialized = false;
  String? _locationError;
  int? _selectedAttendanceTypeId = 1;

  // Getters
  AttendanceStatus get status => _status;
  Attendance? get todayAttendance => _todayAttendance;
  List<Attendance> get attendanceHistory => _attendanceHistory;
  List<AttendanceType> get attendanceTypes => _attendanceTypes;
  List<Office> get offices => _offices;
  List<RollCallLocation> get rollCallLocations => _rollCallLocations;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  bool get hasMoreData => _hasMoreData;
  bool get hasCheckedInToday => _todayAttendance?.hasCheckedIn ?? false;
  bool get hasCheckedOutToday => _todayAttendance?.hasCheckedOut ?? false;

  // Location getters
  Position? get currentPosition => _currentPosition;
  bool get isLoadingLocation => _isLoadingLocation;
  bool get isLocationInitialized => _isLocationInitialized;
  String? get locationError => _locationError;
  int? get selectedAttendanceTypeId => _selectedAttendanceTypeId;

  /// Return if checkin button can be enabled
  bool get canCheckIn =>
      !_isLoading &&
      _currentPosition != null &&
      _selectedAttendanceTypeId != null;

  void setSelectedAttendanceType(int? typeId) {
    _selectedAttendanceTypeId = typeId;
    notifyListeners();
  }

  Future<void> initializeLocation() async {
    if (_isLoadingLocation) return;
    print('=== INITIALIZING LOCATION ===');
    _isLoadingLocation = true;
    _locationError = null;
    notifyListeners();

    try {
      // Request permission
      PermissionStatus permission = await Permission.location.request();

      if (permission == PermissionStatus.denied) {
        throw Exception('Location permission denied');
      }
      if (permission == PermissionStatus.permanentlyDenied) {
        openAppSettings();
        throw Exception(
          'Location permission permanently denied. Please enable in settings.',
        );
      }

      // Get current position
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      print('Current position: ${position.latitude}, ${position.longitude}');
      _currentPosition = position;
      _isLocationInitialized = true;
      _locationError = null;
    } catch (e) {
      print('Error getting location: $e');
      _locationError = e.toString();
      _currentPosition = null;
      _isLocationInitialized = false;
    } finally {
      _isLoadingLocation = false;
      notifyListeners();
    }
  }

  /// Reset location states
  void resetLocationState() {
    _currentPosition = null;
    _isLoadingLocation = false;
    _isLocationInitialized = false;
    _locationError = null;
    _selectedAttendanceTypeId = 1;
    notifyListeners();
  }

  /// Attendance logic...
  Future<void> getTodayAttendance() async {
    _setLoading(true);
    _clearError();

    final result = await _repository.getTodayAttendance();
    result.fold(
      (failure) {
        _setError(failure.message);
        _setStatus(AttendanceStatus.error);
      },
      (attendance) {
        _todayAttendance = attendance;
        _setStatus(AttendanceStatus.loaded);
      },
    );
    _setLoading(false);
  }

  Future<void> getAttendanceHistory({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _attendanceHistory.clear();
      _hasMoreData = true;
    }
    if (!_hasMoreData) return;
    _setLoading(true);
    _clearError();

    final result = await _repository.getAttendanceHistory(
      page: _currentPage,
      perPage: 15,
    );
    result.fold(
      (failure) {
        _setError(failure.message);
        _setStatus(AttendanceStatus.error);
      },
      (paginatedData) {
        if (refresh) {
          _attendanceHistory = paginatedData.data;
        } else {
          _attendanceHistory.addAll(paginatedData.data);
        }
        _hasMoreData = paginatedData.hasNextPage;
        _currentPage++;
        _setStatus(AttendanceStatus.loaded);
      },
    );
    _setLoading(false);
  }

  Future<bool> checkIn({
    required int attendanceTypeId,
    required double latitude,
    required double longitude,
    int? officeId,
    int? rollCallLocationId,
    String? biometricMethod,
    double? biometricConfidenceScore,
    String? notes,
  }) async {
    _setLoading(true);
    _clearError();

    print('=== CHECK-IN PROCESS STARTED ===');
    print('AttendanceTypeId: $attendanceTypeId');
    print('Latitude: $latitude, Longitude: $longitude');
    print('OfficeId: $officeId');

    try {
      Office? selectedOffice;
      if (officeId != null) {
        try {
          selectedOffice = _offices.firstWhere(
            (office) => office.id == officeId,
          );
          print('Selected office: ${selectedOffice.name}');
        } catch (e) {
          print('Office not found with ID: $officeId');
          // Office not found - continue without office selection
        }
      }

      print('=== CALLING CHECK-IN USE CASE ===');
      final result = await _checkInUseCase.call(
        attendanceTypeId: attendanceTypeId,
        latitude: latitude,
        longitude: longitude,
        officeId: officeId,
        rollCallLocationId: rollCallLocationId,
        biometricMethod: biometricMethod,
        biometricConfidenceScore: biometricConfidenceScore,
        notes: notes,
        selectedOffice: selectedOffice,
      );

      return result.fold(
        (failure) {
          print('=== CHECK-IN FAILED ===');
          print('Error: ${failure.message}');

          // Handle specific error types
          if (failure.message.contains('Unauthorized') ||
              failure.message.contains('401') ||
              failure.message.contains('Unauthenticated')) {
            _setError('Session expired. Please login again.');
            print('❌ Authentication error detected');

            // Optionally, you can emit a logout event here
            // or navigate to login screen
          } else if (failure.message.contains('Location')) {
            _setError('Location error: ${failure.message}');
          } else if (failure.message.contains('radius')) {
            _setError(
              'You are outside the office radius. Please move closer to the office.',
            );
          } else if (failure.message.contains('sudah melakukan presensi')) {
            _setError('You have already checked in today.');
          } else {
            _setError(failure.message);
          }

          _setLoading(false);
          return false;
        },
        (attendance) {
          print('=== CHECK-IN SUCCESS ===');
          print('Attendance ID: ${attendance.id}');
          print('Check-in time: ${attendance.checkInTime}');

          _todayAttendance = attendance;
          _setLoading(false);
          _setStatus(AttendanceStatus.loaded);

          return true;
        },
      );
    } catch (e) {
      print('=== UNEXPECTED ERROR IN CHECK-IN ===');
      print('Exception: $e');

      _setError('Check-in failed: ${e.toString()}');
      _setLoading(false);
      return false;
    }
  }

  Future<bool> checkOut({
    required double latitude,
    required double longitude,
    String? notes,
  }) async {
    _setLoading(true);
    _clearError();

    final result = await _checkOutUseCase.call(
      latitude: latitude,
      longitude: longitude,
      notes: notes,
    );
    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (attendance) {
        _todayAttendance = attendance;
        _setLoading(false);
        return true;
      },
    );
  }

  Future<void> getAttendanceTypes() async {
    _setLoading(true);
    _clearError();
    final result = await _repository.getAttendanceTypes();
    result.fold(
      (failure) => _setError(failure.message),
      (types) => _attendanceTypes = types,
    );
    _setLoading(false);
  }

  Future<void> getOffices() async {
    _setLoading(true);
    _clearError();
    final result = await _repository.getOffices();
    result.fold(
      (failure) => _setError(failure.message),
      (offices) => _offices = offices,
    );
    _setLoading(false);
  }

  Future<void> getRollCallLocations({int? officeId}) async {
    _setLoading(true);
    _clearError();
    final result = await _repository.getRollCallLocations(officeId: officeId);
    result.fold(
      (failure) => _setError(failure.message),
      (locations) => _rollCallLocations = locations,
    );
    _setLoading(false);
  }

  // Helper methods
  void _setStatus(AttendanceStatus status) {
    _status = status;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void clearError() => _clearError();

  void reset() {
    _status = AttendanceStatus.initial;
    _todayAttendance = null;
    _attendanceHistory.clear();
    _attendanceTypes.clear();
    _offices.clear();
    _rollCallLocations.clear();
    _errorMessage = null;
    _isLoading = false;
    _hasMoreData = true;
    _currentPage = 1;
    resetLocationState(); // reset lokasi juga!
    notifyListeners();
  }
}
