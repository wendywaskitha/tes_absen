import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../models/api_response_model.dart';
import '../../models/leave_request_model.dart';

part 'leave_remote_data_source.g.dart';

@RestApi()
abstract class LeaveRemoteDataSource {
  factory LeaveRemoteDataSource(Dio dio, {String baseUrl}) = _LeaveRemoteDataSource;

  @GET('/leave')
  Future<ApiResponse<PaginatedResponse<LeaveRequestModel>>> getLeaveRequests(
    @Query('per_page') int perPage,
    @Query('page') int page,
  );

  @POST('/leave')
  Future<ApiResponse<LeaveRequestModel>> createLeaveRequest(@Body() CreateLeaveRequest request);

  @GET('/leave/{id}')
  Future<ApiResponse<LeaveRequestModel>> getLeaveRequest(@Path('id') int id);

  @DELETE('/leave/{id}')
  Future<ApiResponse<dynamic>> cancelLeaveRequest(@Path('id') int id);

  @GET('/leave/types/list')
  Future<ApiResponse<List<LeaveTypeModel>>> getLeaveTypes();

  @GET('/leave/balance/current')
  Future<ApiResponse<List<LeaveBalanceModel>>> getLeaveBalance();
}

abstract class LeaveRemoteDataSourceInterface {
  Future<PaginatedResponse<LeaveRequestModel>> getLeaveRequests(int perPage, int page);
  Future<LeaveRequestModel> createLeaveRequest(CreateLeaveRequest request);
  Future<LeaveRequestModel> getLeaveRequest(int id);
  Future<void> cancelLeaveRequest(int id);
  Future<List<LeaveTypeModel>> getLeaveTypes();
  Future<List<LeaveBalanceModel>> getLeaveBalance();
}

class LeaveRemoteDataSourceImpl implements LeaveRemoteDataSourceInterface {
  final LeaveRemoteDataSource _apiService;

  LeaveRemoteDataSourceImpl(Dio dio) : _apiService = LeaveRemoteDataSource(dio);

  @override
  Future<PaginatedResponse<LeaveRequestModel>> getLeaveRequests(int perPage, int page) async {
    try {
      final response = await _apiService.getLeaveRequests(perPage, page);
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Failed to get leave requests');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<LeaveRequestModel> createLeaveRequest(CreateLeaveRequest request) async {
    try {
      final response = await _apiService.createLeaveRequest(request);
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Failed to create leave request');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<LeaveRequestModel> getLeaveRequest(int id) async {
    try {
      final response = await _apiService.getLeaveRequest(id);
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Failed to get leave request');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<void> cancelLeaveRequest(int id) async {
    try {
      final response = await _apiService.cancelLeaveRequest(id);
      if (!response.success) {
        throw Exception(response.message ?? 'Failed to cancel leave request');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<List<LeaveTypeModel>> getLeaveTypes() async {
    try {
      final response = await _apiService.getLeaveTypes();
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Failed to get leave types');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<List<LeaveBalanceModel>> getLeaveBalance() async {
    try {
      final response = await _apiService.getLeaveBalance();
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Failed to get leave balance');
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
