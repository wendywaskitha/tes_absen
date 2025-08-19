import 'package:flutter/material.dart';

class LeaveListScreen extends StatelessWidget {
  static const routeName = '/leave-list';
  const LeaveListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Dummy list, seharusnya connect ke provider leave
    final dummyList = [
      {'type': 'Cuti Tahunan', 'status': 'approved', 'tgl': '2025-08-01'},
      {'type': 'Sakit', 'status': 'pending', 'tgl': '2025-07-25'},
    ];
    return Scaffold(
      appBar: AppBar(title: Text('Riwayat Cuti/Izin')),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () =>
            Navigator.pushNamed(context, '/leave-request'),
      ),
      body: ListView.builder(
        itemCount: dummyList.length,
        itemBuilder: (c, i) => ListTile(
          title: Text(dummyList[i]['type'] ?? '-'),
          subtitle: Text(dummyList[i]['tgl'] ?? '-'),
          trailing: Text(dummyList[i]['status'] ?? '-', style: TextStyle(
            color: dummyList[i]['status'] == 'approved'
                ? Colors.green : Colors.orange,
          )),
          onTap: () =>
              Navigator.pushNamed(context, '/leave-detail', arguments: dummyList[i]),
        ),
      ),
    );
  }
}
