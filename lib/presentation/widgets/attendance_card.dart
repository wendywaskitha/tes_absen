import 'package:flutter/material.dart';
import '../../domain/entities/attendance.dart';

class AttendanceCard extends StatelessWidget {
  final Attendance? attendance;
  const AttendanceCard({Key? key, this.attendance}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (attendance == null) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text('Belum ada data presensi hari ini.'),
        ),
      );
    }

    return Card(
      child: ListTile(
        title: Text(attendance!.attendanceType?.name ?? 'Presensi'),
        subtitle: Text('Check-in: ${attendance!.checkInTime ?? '-'}\n'
            'Check-out: ${attendance!.checkOutTime ?? '-'}'),
        trailing: Icon(
          Icons.assignment_turned_in,
          color: attendance!.hasCheckedOut ? Colors.green : Colors.orange,
        ),
      ),
    );
  }
}
