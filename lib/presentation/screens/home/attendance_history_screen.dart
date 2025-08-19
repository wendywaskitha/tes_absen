import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/attendance_provider.dart';

class AttendanceHistoryScreen extends StatelessWidget {
  static const routeName = '/attendance-history';
  const AttendanceHistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AttendanceProvider>();
    return Scaffold(
      appBar: AppBar(title: Text('Riwayat Presensi')),
      body: provider.isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: provider.attendanceHistory.length,
              itemBuilder: (ctx, i) {
                final a = provider.attendanceHistory[i];
                return ListTile(
                  leading: Icon(a.hasCheckedOut ? Icons.done : Icons.timelapse, color: a.hasCheckedOut ? Colors.green : Colors.orange),
                  title: Text('Check-in: ${a.checkInTime ?? "-"}, Check-out: ${a.checkOutTime ?? "-"}'),
                  subtitle: Text('${a.date} (${a.attendanceType?.name ?? ""})'),
                );
              }),
    );
  }
}
