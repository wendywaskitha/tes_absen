import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../models/api_response_model.dart';
import '../../models/user_model.dart';

part 'auth_remote_data_source.g.dart';

@RestApi()
abstract class AuthRemoteDataSource {
  factory AuthRemoteDataSource(Dio dio, {String baseUrl}) =
      _AuthRemoteDataSource;

  @POST('/auth/register')
  Future<ApiResponse<AuthResponse>> register(@Body() RegisterRequest request);

  @POST('/auth/login')
  Future<ApiResponse<AuthResponse>> login(@Body() LoginRequest request);

  @POST('/auth/logout')
  Future<ApiResponse<dynamic>> logout();

  @POST('/auth/logout-all')
  Future<ApiResponse<dynamic>> logoutAll();

  @GET('/auth/profile')
  Future<ApiResponse<UserModel>> getProfile();

  @PUT('/auth/profile')
  Future<ApiResponse<UserModel>> updateProfile(
    @Body() Map<String, dynamic> request,
  );

  @POST('/auth/change-password')
  Future<ApiResponse<dynamic>> changePassword(
    @Body() Map<String, dynamic> request,
  );
}

abstract class AuthRemoteDataSourceInterface {
  Future<AuthResponse> register(RegisterRequest request);
  Future<AuthResponse> login(LoginRequest request);
  Future<void> logout();
  Future<void> logoutAll();
  Future<UserModel> getProfile();
  Future<UserModel> updateProfile(String name, String? phone);
  Future<void> changePassword(String currentPassword, String newPassword);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSourceInterface {
  final AuthRemoteDataSource _apiService;

  AuthRemoteDataSourceImpl(Dio dio) : _apiService = AuthRemoteDataSource(dio);

  @override
  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final response = await _apiService.register(request);
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Registration failed');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await _apiService.login(request);
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Login failed');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<void> logout() async {
    try {
      final response = await _apiService.logout();
      if (!response.success) {
        throw Exception(response.message ?? 'Logout failed');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<void> logoutAll() async {
    try {
      final response = await _apiService.logoutAll();
      if (!response.success) {
        throw Exception(response.message ?? 'Logout failed');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<UserModel> getProfile() async {
    try {
      final response = await _apiService.getProfile();
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Failed to get profile');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<UserModel> updateProfile(String name, String? phone) async {
    try {
      final response = await _apiService.updateProfile({
        'name': name,
        'phone': phone,
      });
      if (response.success && response.data != null) {
        return response.data!;
      } else {
        throw Exception(response.message ?? 'Failed to update profile');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  @override
  Future<void> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    try {
      final response = await _apiService.changePassword({
        'current_password': currentPassword,
        'password': newPassword,
        'password_confirmation': newPassword,
      });
      if (!response.success) {
        throw Exception(response.message ?? 'Failed to change password');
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
      if (data != null && data['errors'] != null) {
        final errors = data['errors'] as Map<String, dynamic>;
        final firstError = errors.values.first;
        if (firstError is List && firstError.isNotEmpty) {
          return Exception(firstError.first.toString());
        }
      }
      return Exception(data?['message'] ?? 'Validation failed');
    } else {
      return Exception(error.message ?? 'Network error occurred');
    }
  }
}
