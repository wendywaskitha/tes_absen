import 'package:flutter/foundation.dart';

import '../../domain/entities/leave_request.dart';
import '../../domain/entities/paginated_data.dart';
import '../../domain/repositories/leave_repository.dart';
import '../../core/errors/failures.dart';

enum LeaveStatus {
  initial,
  loading,
  loaded,
  error,
}

class LeaveProvider with ChangeNotifier {
  final LeaveRepository _repository;

  LeaveProvider(this._repository);

  LeaveStatus _status = LeaveStatus.initial;
  List<LeaveRequest> _leaveRequests = [];
  List<LeaveType> _leaveTypes = [];
  List<LeaveBalance> _leaveBalances = [];
  LeaveRequest? _selectedLeaveRequest;
  String? _errorMessage;
  bool _isLoading = false;
  bool _hasMoreData = true;
  int _currentPage = 1;

  // Getters
  LeaveStatus get status => _status;
  List<LeaveRequest> get leaveRequests => _leaveRequests;
  List<LeaveType> get leaveTypes => _leaveTypes;
  List<LeaveBalance> get leaveBalances => _leaveBalances;
  LeaveRequest? get selectedLeaveRequest => _selectedLeaveRequest;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  bool get hasMoreData => _hasMoreData;

  /// Ambil daftar permohonan cuti dengan pagination
  Future<void> getLeaveRequests({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _leaveRequests.clear();
      _hasMoreData = true;
    }

    if (!_hasMoreData) return;

    _setLoading(true);
    _clearError();

    final result = await _repository.getLeaveRequests(
      page: _currentPage,
      perPage: 15,
    );

    result.fold(
      (failure) {
        _setError(failure.message);
        _setStatus(LeaveStatus.error);
      },
      (paginatedData) {
        if (refresh) {
          _leaveRequests = paginatedData.data;
        } else {
          _leaveRequests.addAll(paginatedData.data);
        }
        
        _hasMoreData = paginatedData.hasNextPage;
        _currentPage++;
        _setStatus(LeaveStatus.loaded);
      },
    );

    _setLoading(false);
  }

  /// Buat permohonan cuti baru
  Future<bool> createLeaveRequest({
    required int leaveTypeId,
    required String startDate,
    required String endDate,
    required String reason,
  }) async {
    _setLoading(true);
    _clearError();

    final params = CreateLeaveRequestParams(
      leaveTypeId: leaveTypeId,
      startDate: startDate,
      endDate: endDate,
      reason: reason,
    );

    final result = await _repository.createLeaveRequest(params);

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (leaveRequest) {
        // Tambahkan ke list local jika berhasil
        _leaveRequests.insert(0, leaveRequest);
        _setLoading(false);
        notifyListeners();
        return true;
      },
    );
  }

  /// Ambil detail permohonan cuti berdasarkan ID
  Future<void> getLeaveRequest(int id) async {
    _setLoading(true);
    _clearError();

    final result = await _repository.getLeaveRequest(id);

    result.fold(
      (failure) {
        _setError(failure.message);
        _setStatus(LeaveStatus.error);
      },
      (leaveRequest) {
        _selectedLeaveRequest = leaveRequest;
        _setStatus(LeaveStatus.loaded);
      },
    );

    _setLoading(false);
  }

  /// Batalkan permohonan cuti (hanya yang berstatus pending)
  Future<bool> cancelLeaveRequest(int id) async {
    _setLoading(true);
    _clearError();

    final result = await _repository.cancelLeaveRequest(id);

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (success) {
        // Hapus dari list local
        _leaveRequests.removeWhere((request) => request.id == id);
        _setLoading(false);
        notifyListeners();
        return true;
      },
    );
  }

  /// Ambil daftar jenis cuti yang tersedia
  Future<void> getLeaveTypes() async {
    _setLoading(true);
    _clearError();

    final result = await _repository.getLeaveTypes();

    result.fold(
      (failure) => _setError(failure.message),
      (types) => _leaveTypes = types,
    );

    _setLoading(false);
  }

  /// Ambil saldo cuti tahun berjalan
  Future<void> getLeaveBalance() async {
    _setLoading(true);
    _clearError();

    final result = await _repository.getLeaveBalance();

    result.fold(
      (failure) => _setError(failure.message),
      (balances) => _leaveBalances = balances,
    );

    _setLoading(false);
  }

  /// Get leave type by id
  LeaveType? getLeaveTypeById(int id) {
    try {
      return _leaveTypes.firstWhere((type) => type.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get leave balance by leave type id
  LeaveBalance? getLeaveBalanceByTypeId(int leaveTypeId) {
    try {
      return _leaveBalances.firstWhere(
        (balance) => balance.leaveType.id == leaveTypeId,
      );
    } catch (e) {
      return null;
    }
  }

  /// Get pending leave requests
  List<LeaveRequest> get pendingLeaveRequests {
    return _leaveRequests.where((request) => request.isPending).toList();
  }

  /// Get approved leave requests
  List<LeaveRequest> get approvedLeaveRequests {
    return _leaveRequests.where((request) => request.isApproved).toList();
  }

  /// Get rejected leave requests
  List<LeaveRequest> get rejectedLeaveRequests {
    return _leaveRequests.where((request) => request.isRejected).toList();
  }

  /// Get total remaining leave days for all types
  int get totalRemainingDays {
    return _leaveBalances.fold(
      0,
      (sum, balance) => sum + balance.remainingDays,
    );
  }

  /// Check if user can request leave for specific type and days
  bool canRequestLeave(int leaveTypeId, int requestedDays) {
    final balance = getLeaveBalanceByTypeId(leaveTypeId);
    if (balance == null) return false;
    return balance.remainingDays >= requestedDays;
  }

  // Helper methods
  void _setStatus(LeaveStatus status) {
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

  /// Clear error message
  void clearError() {
    _clearError();
  }

  /// Clear selected leave request
  void clearSelectedLeaveRequest() {
    _selectedLeaveRequest = null;
    notifyListeners();
  }

  /// Reset provider state
  void reset() {
    _status = LeaveStatus.initial;
    _leaveRequests.clear();
    _leaveTypes.clear();
    _leaveBalances.clear();
    _selectedLeaveRequest = null;
    _errorMessage = null;
    _isLoading = false;
    _hasMoreData = true;
    _currentPage = 1;
    notifyListeners();
  }

  /// Refresh all data
  Future<void> refreshAll() async {
    await Future.wait([
      getLeaveRequests(refresh: true),
      getLeaveTypes(),
      getLeaveBalance(),
    ]);
  }

  /// Filter leave requests by status
  List<LeaveRequest> getLeaveRequestsByStatus(String status) {
    return _leaveRequests
        .where((request) => request.status.toLowerCase() == status.toLowerCase())
        .toList();
  }

  /// Get leave requests for current month
  List<LeaveRequest> get currentMonthRequests {
    final now = DateTime.now();
    final currentMonth = now.month;
    final currentYear = now.year;
    
    return _leaveRequests.where((request) {
      try {
        final startDate = DateTime.parse(request.startDate);
        return startDate.month == currentMonth && startDate.year == currentYear;
      } catch (e) {
        return false;
      }
    }).toList();
  }
}
