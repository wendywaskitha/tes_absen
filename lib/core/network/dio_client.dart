// lib/core/network/dio_client.dart
import 'package:dio/dio.dart';
import 'auth_interceptor.dart';
import '../../data/datasources/local/auth_local_data_source.dart';
import '../dependency_injection.dart';

class DioClient {
  static Dio createDio() {
    final dio = Dio(BaseOptions(
      baseUrl: 'http://10.0.2.2:8000/api',
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ));

    return dio;
  }
  
  static Dio createAuthenticatedDio() {
    final dio = createDio();
    
    // Tambahkan auth interceptor
    dio.interceptors.add(AuthInterceptor(getIt<AuthLocalDataSourceInterface>()));
    
    return dio;
  }
}
