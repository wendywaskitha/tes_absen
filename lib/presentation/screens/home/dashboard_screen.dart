// lib/presentation/screens/dashboard/dashboard_screen.dart
import 'package:flutter/material.dart';
import 'package:presensi_app/presentation/screens/attendance/attendance_screen.dart';
import 'package:provider/provider.dart';
import '../../providers/attendance_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/attendance_card.dart';

class DashboardScreen extends StatelessWidget {
  static const routeName = '/dashboard';
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final attendanceProvider = context.watch<AttendanceProvider>();
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              authProvider.logout();
              Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await attendanceProvider.getTodayAttendance();
          await attendanceProvider.getAttendanceHistory(refresh: true);
        },
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              'Selamat datang, ${user?.name ?? ''}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            AttendanceCard(attendance: attendanceProvider.todayAttendance),
            const SizedBox(height: 24),
            Text('Riwayat Presensi', style: Theme.of(context).textTheme.titleMedium),
            const Divider(),
            // Daftar riwayat presensi
            ...attendanceProvider.attendanceHistory.take(5).map(
              (attendance) => ListTile(
                title: Text(attendance.checkInTime ?? '-'),
                subtitle: Text(attendance.date),
                trailing: Icon(
                  attendance.hasCheckedOut ? Icons.check_circle : Icons.access_time,
                  color: attendance.hasCheckedOut ? Colors.green : Colors.orange,
                ),
              ),
            ),
            if (attendanceProvider.hasMoreData)
              TextButton(
                onPressed: () async {
                  await attendanceProvider.getAttendanceHistory();
                },
                child: const Text('Muat Lebih Banyak'),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Presensi'),
        icon: const Icon(Icons.how_to_reg),
        onPressed: () async {
          print('=== PRESENSI BUTTON CLICKED ===');
          
          // Debug navigation
          try {
            await Navigator.of(context).pushNamed(AttendanceScreen.routeName);
            print('=== NAVIGATION SUCCESS ===');
          } catch (e) {
            print('=== NAVIGATION ERROR: $e ===');
          }
        },
      ),
    );
  }
}
