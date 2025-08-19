import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';

import '../presentation/providers/auth_provider.dart';
import '../presentation/providers/attendance_provider.dart';
import '../presentation/providers/leave_provider.dart';
import '../presentation/screens/auth/login_screen.dart';
import '../presentation/screens/auth/register_screen.dart';
import '../presentation/screens/home/dashboard_screen.dart';
import '../presentation/screens/profile/profile_screen.dart';
import '../presentation/screens/profile/change_password_screen.dart';
import '../presentation/screens/leave/leave_list_screen.dart';
import '../presentation/screens/leave/leave_request_screen.dart';
import '../presentation/screens/leave/leave_detail_screen.dart';
import '../presentation/screens/attendance/attendance_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Provider sudah didaftarkan di dependency_injection.dart (pakai GetIt).
    // Anda bisa menggunakan MultiProvider jika ingin memanfaatkan hot reload.
    return MultiProvider(
      providers: [
        // Gunakan ChangeNotifierProvider.value untuk GetIt instances
        ChangeNotifierProvider.value(
          value: GetIt.instance<AuthProvider>(),
        ),
        ChangeNotifierProvider.value(
          value: GetIt.instance<AttendanceProvider>(),
        ),
        ChangeNotifierProvider.value(
          value: GetIt.instance<LeaveProvider>(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Aplikasi Presensi',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        initialRoute: LoginScreen.routeName,
        routes: {
          LoginScreen.routeName: (_) => const LoginScreen(),
          RegisterScreen.routeName: (_) => const RegisterScreen(),
          DashboardScreen.routeName: (_) => const DashboardScreen(),
          ProfileScreen.routeName: (_) => const ProfileScreen(),
          ChangePasswordScreen.routeName: (_) => const ChangePasswordScreen(),
          LeaveListScreen.routeName: (_) => const LeaveListScreen(),
          LeaveRequestScreen.routeName: (_) => const LeaveRequestScreen(),
          LeaveDetailScreen.routeName: (_) => const LeaveDetailScreen(),
          AttendanceScreen.routeName: (_) => const AttendanceScreen(),
        },
        // Optionally: onGenerateRoute untuk custom navigasi dynamic
      ),
    );
  }
}
