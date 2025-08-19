import 'package:get_it/get_it.dart';
import 'package:presensi_app/core/network/auth_interceptor.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../data/datasources/local/auth_local_data_source.dart';
import '../data/datasources/remote/auth_remote_data_source.dart';
import '../data/datasources/remote/attendance_remote_data_source.dart';
import '../data/datasources/remote/leave_remote_data_source.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../data/repositories/attendance_repository_impl.dart';
import '../data/repositories/leave_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/repositories/attendance_repository.dart';
import '../domain/repositories/leave_repository.dart';
import '../presentation/providers/auth_provider.dart';
import '../presentation/providers/attendance_provider.dart';
import '../presentation/providers/leave_provider.dart';
import 'constants/api_constants.dart';
import 'network/network_info.dart';
import 'network/dio_client.dart';

final getIt = GetIt.instance;

Future<void> setupDependencyInjection() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  // Local data source
  getIt.registerSingleton<AuthLocalDataSourceInterface>(
    AuthLocalDataSourceImpl(sharedPreferences),
  );

  // Dio dengan auth interceptor
  final dio = DioClient.createDio();
  
  // ✅ Tambahkan AuthInterceptor
  dio.interceptors.add(AuthInterceptor(getIt<AuthLocalDataSourceInterface>()));
  
  dio.interceptors.add(
    PrettyDioLogger(
      requestHeader: true,
      requestBody: true,
      responseBody: true,
      responseHeader: false,
      error: true,
      compact: true,
    ),
  );
  
  getIt.registerSingleton<Dio>(dio);
  getIt.registerSingleton<NetworkInfo>(NetworkInfoImpl());

  // Remote data sources
  getIt.registerSingleton<AuthRemoteDataSourceInterface>(
    AuthRemoteDataSourceImpl(getIt<Dio>()),
  );
  getIt.registerSingleton<AttendanceRemoteDataSourceInterface>(
    AttendanceRemoteDataSourceImpl(getIt<Dio>()),
  );
  getIt.registerSingleton<LeaveRemoteDataSourceInterface>(
    LeaveRemoteDataSourceImpl(getIt<Dio>()),
  );

  // Repositories
  getIt.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(
      localDataSource: getIt<AuthLocalDataSourceInterface>(),
      remoteDataSource: getIt<AuthRemoteDataSourceInterface>(),
      networkInfo: getIt<NetworkInfo>(),
    ),
  );
  getIt.registerSingleton<AttendanceRepository>(
    AttendanceRepositoryImpl(
      remoteDataSource: getIt<AttendanceRemoteDataSourceInterface>(),
      networkInfo: getIt<NetworkInfo>(),
    ),
  );
  getIt.registerSingleton<LeaveRepository>(
    LeaveRepositoryImpl(
      remoteDataSource: getIt<LeaveRemoteDataSourceInterface>(),
      networkInfo: getIt<NetworkInfo>(),
    ),
  );

  // Providers
  getIt.registerSingleton<AuthProvider>(
    AuthProvider(getIt<AuthRepository>()),
  );
  getIt.registerSingleton<AttendanceProvider>(
    AttendanceProvider(getIt<AttendanceRepository>()),
  );
  getIt.registerSingleton<LeaveProvider>(
    LeaveProvider(getIt<LeaveRepository>()),
  );
}
