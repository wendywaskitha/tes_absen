// lib/core/network/auth_interceptor.dart
import 'package:dio/dio.dart';
import '../../data/datasources/local/auth_local_data_source.dart';

class AuthInterceptor extends Interceptor {
  final AuthLocalDataSourceInterface _localDataSource;

  AuthInterceptor(this._localDataSource);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    print('=== AUTH INTERCEPTOR ===');
    print('Request URL: ${options.uri}');

    final token = await _localDataSource.getToken();
    print(
      'Token from storage: ${token != null ? "EXISTS (${token!.length} chars)" : "NULL"}',
    );

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
      print('✅ Authorization header added');
    } else {
      print('❌ No token found in storage - request will be unauthenticated');
    }

    print('Request headers: ${options.headers}');
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('=== DIO ERROR INTERCEPTOR ===');
    print('Status Code: ${err.response?.statusCode}');

    if (err.response?.statusCode == 401) {
      print('❌ 401 Unauthorized - Token invalid/expired');

      // Clear invalid token
      _localDataSource.removeToken();

      // Optional: Emit global logout event atau navigate ke login
      // EventBus.instance.fire(LogoutEvent());
    }

    super.onError(err, handler);
  }
}
