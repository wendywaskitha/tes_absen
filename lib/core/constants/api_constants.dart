class ApiConstants {
  static const String baseUrl = 'http://10.0.2.2:8000/api'; // Gunakan ini di emulator Android

  // Auth endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String logoutAll = '/auth/logout-all';
  static const String profile = '/auth/profile';
  static const String updateProfile = '/auth/profile';
  static const String changePassword = '/auth/change-password';
  
  // Attendance endpoints
  static const String attendanceToday = '/attendance/today';
  static const String attendanceHistory = '/attendance/history';
  static const String attendanceCheckIn = '/attendance/check-in';
  static const String attendanceCheckOut = '/attendance/check-out';
  static const String attendanceTypes = '/attendance/types';
  static const String offices = '/attendance/offices';
  static const String rollCallLocations = '/attendance/roll-call-locations';
  
  // Leave endpoints
  static const String leaveRequests = '/leave';
  static const String leaveTypes = '/leave/types/list';
  static const String leaveBalance = '/leave/balance/current';
  
  // (Optional) Notification endpoints
  static const String notifications = '/notifications';
}
