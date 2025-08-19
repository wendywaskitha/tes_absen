import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class ChangePasswordScreen extends StatefulWidget {
  static const routeName = '/change-password';
  const ChangePasswordScreen({Key? key}) : super(key: key);

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  String _current = '', _new = '', _confirm = '';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(title: Text('Ubah Password')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextFormField(
              decoration: InputDecoration(labelText: 'Password Saat Ini'),
              obscureText: true,
              onSaved: (v) => _current = v ?? '',
              validator: (v) => v == null || v.isEmpty ? 'Wajib diisi' : null,
            ),
            SizedBox(height: 12),
            TextFormField(
              decoration: InputDecoration(labelText: 'Password Baru'),
              obscureText: true,
              onSaved: (v) => _new = v ?? '',
              validator: (v) => v != null && v.length >= 8 ? null : 'Min 8 karakter',
            ),
            SizedBox(height: 12),
            TextFormField(
              decoration: InputDecoration(labelText: 'Konfirmasi Password'),
              obscureText: true,
              onSaved: (v) => _confirm = v ?? '',
              validator: (v) => v == _new ? null : 'Konfirmasi tidak sama',
            ),
            SizedBox(height: 24),
            ElevatedButton(
              child: Text('Simpan'),
              onPressed: () async {
                if (_formKey.currentState?.validate() ?? false) {
                  _formKey.currentState?.save();
                  var result = await provider.changePassword(
                    currentPassword: _current,
                    newPassword: _new,
                  );
                  if (!result) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text(provider.errorMessage ?? 'Gagal ganti password'),
                      backgroundColor: Colors.red,
                    ));
                  } else {
                    Navigator.pop(context);
                  }
                }
              },
            )
          ]),
        ),
      ),
    );
  }
}
