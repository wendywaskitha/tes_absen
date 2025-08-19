import 'package:flutter/material.dart';

class LeaveDetailScreen extends StatelessWidget {
  static const routeName = '/leave-detail';
  const LeaveDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final leave = ModalRoute.of(context)!.settings.arguments as Map?;
    return Scaffold(
      appBar: AppBar(title: Text('Detail Cuti/Izin')),
      body: leave == null
          ? Center(child: Text('Data tidak ditemukan'))
          : Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Tipe: ${leave['type']}', style: TextStyle(fontSize: 18)),
                  Text('Tanggal: ${leave['tgl']}'),
                  Text('Status: ${leave['status']}', style: TextStyle(
                      color: leave['status'] == 'approved'
                          ? Colors.green : Colors.orange,
                  )),
                  SizedBox(height: 24),
                  Text('Detail alasan cuti blm diimplementasi'),
                ],
              ),
            ),
    );
  }
}
