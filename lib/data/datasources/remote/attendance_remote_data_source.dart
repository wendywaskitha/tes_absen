import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../models/api_response_model.dart';
import '../../models/attendance_model.dart';

part 'attendance_remote_data_source.g.dart';

@RestApi()
abstract class AttendanceRemoteDataSource {
  factory AttendanceRemoteDataSource(Dio dio, {String baseUrl}) = _AttendanceRemoteDataSource;

  @GET('/attendance/today')
  Future<ApiResponse<AttendanceModel?>> getTodayAttendance();

  @GET('/attendance/history')
  Future<ApiResponse<PaginatedResponse<AttendanceModel>>> getAttendanceHistory(
    @Query('per_page') int perPage,
    @Query('page') int page,
  );

  @POST('/attendance/check-in')
  Future<ApiResponse<AttendanceModel>> checkIn(@Body() CheckInRequest request);

  @POST('/attendance/check-out')
  Future<ApiResponse<AttendanceModel>> checkOut(@Body() CheckOutRequest request);

  @GET('/attendance/types')
  Future<ApiResponse<List<AttendanceTypeModel>>> getAttendanceTypes();

  @GET('/attendance/offices')
  Future<ApiResponse<List<OfficeModel>>> getOffices();

  @GET('/attendance/roll-call-locations')
  Future<ApiResponse<List<RollCallLocationModel>>> getRollCallLocations(
    @Query('office_id') int? officeId,
  );
}

abstract class AttendanceRemoteDataSourceInterface {
  Future<AttendanceModel?> getTodayAttendance();
  Future<PaginatedResponse<AttendanceModel>> getAttendanceHistory(int perPage, int page);
  Future<AttendanceModel> checkIn(CheckInRequest request);
  Future<AttendanceModel> checkOut(CheckOutRequest request);
  Future<List<AttendanceTypeModel>> getAttendanceTypes();
  Future<List<OfficeModel>> getOffices();
  Future<List<RollCallLocationModel>> getRollCallLocations(int? officeId);
}

class AttendanceRemoteDataSourceImpl implements AttendanceRemoteDataSourceInterface {
  final AttendanceRemoteDataSource _apiService;

  AttendanceRemoteDataSourceImpl(Dio dio) : _apiService = AttendanceRemoteDataSource(dio);

  @override
  Future<AttendanceModel?> getTodayAttendance() async {
    try {
      final response = await _apiService.getTodayAttendance();
      if (response.success) {
        return response.data;
      } else {
        throw Exception(response.message ?? 'Failed to get today attendance');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<PaginatedResponse<AttendanceModel>> getAttendanceHistory(int perPage, int page) async {
    try {
      final response = await _apiService.getAttendanceHistory(perPage, page);
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Failed to get attendance history');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<AttendanceModel> checkIn(CheckInRequest request) async {
    try {
      final response = await _apiService.checkIn(request);
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Check-in failed');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<AttendanceModel> checkOut(CheckOutRequest request) async {
    try {
      final response = await _apiService.checkOut(request);
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Check-out failed');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<List<AttendanceTypeModel>> getAttendanceTypes() async {
    try {
      final response = await _apiService.getAttendanceTypes();
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Failed to get attendance types');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<List<OfficeModel>> getOffices() async {
    try {
      final response = await _apiService.getOffices();
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Failed to get offices');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<List<RollCallLocationModel>> getRollCallLocations(int? officeId) async {
    try {
      final response = await _apiService.getRollCallLocations(officeId);
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Failed to get roll call locations');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Exception _handleDioError(DioException error) {
    if (error.response?.statusCode == 401) {
      return Exception('Unauthorized access');
    } else if (error.response?.statusCode == 422) {
      final data = error.response?.data;
      return Exception(data?['message'] ?? 'Validation failed');
    } else {
      return Exception(error.message ?? 'Network error occurred');
    }
  }
}
