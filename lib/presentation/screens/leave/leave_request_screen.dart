import 'package:flutter/material.dart';

class LeaveRequestScreen extends StatefulWidget {
  static const routeName = '/leave-request';
  const LeaveRequestScreen({Key? key}) : super(key: key);

  @override
  State<LeaveRequestScreen> createState() => _LeaveRequestScreenState();
}

class _LeaveRequestScreenState extends State<LeaveRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  String _reason = '', _type = '', _date = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ajukan Izin/Cuti')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(children: [
            TextFormField(
              decoration: InputDecoration(labelText: 'Tipe Cuti'),
              onSaved: (v) => _type = v ?? '',
              validator: (v) => v == null || v.isEmpty ? 'Wajib diisi' : null,
            ),
            SizedBox(height: 12),
            TextFormField(
              decoration: InputDecoration(labelText: 'Tanggal Mulai'),
              onSaved: (v) => _date = v ?? '',
              validator: (v) => v == null || v.isEmpty ? 'Wajib diisi' : null,
            ),
            SizedBox(height: 12),
            TextFormField(
              decoration: InputDecoration(labelText: 'Alasan'),
              maxLines: 3,
              onSaved: (v) => _reason = v ?? '',
              validator: (v) => v == null || v.isEmpty ? 'Wajib diisi' : null,
            ),
            SizedBox(height: 24),
            ElevatedButton(
              child: Text('Ajukan'),
              onPressed: () {
                if (_formKey.currentState?.validate() ?? false) {
                  _formKey.currentState?.save();
                  // TODO: panggil provider
                  Navigator.pop(context);
                }
              }),
          ]),
        ),
      ),
    );
  }
}
