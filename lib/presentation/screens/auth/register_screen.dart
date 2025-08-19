import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class RegisterScreen extends StatefulWidget {
  static const routeName = '/register';
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '', _email = '', _password = '', _confirm = '', _employeeId = '';

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Nama'),
                onSaved: (v) => _name = v ?? '',
                validator: (v) => v != null && v.isNotEmpty ? null : 'Nama wajib diisi',
              ),
              SizedBox(height: 12),
              TextFormField(
                decoration: InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                onSaved: (v) => _email = v ?? '',
                validator: (v) => v != null && v.isNotEmpty ? null : 'Email wajib diisi',
              ),
              SizedBox(height: 12),
              TextFormField(
                decoration: InputDecoration(labelText: 'NIP/NIK'),
                onSaved: (v) => _employeeId = v ?? '',
                validator: (v) => v != null && v.isNotEmpty ? null : 'ID Wajib diisi',
              ),
              SizedBox(height: 12),
              TextFormField(
                decoration: InputDecoration(labelText: 'Password'),
                obscureText: true,
                onSaved: (v) => _password = v ?? '',
                validator: (v) => v != null && v.length >= 8 ? null : 'Min 8 karakter',
              ),
              SizedBox(height: 12),
              TextFormField(
                decoration: InputDecoration(labelText: 'Ulangi Password'),
                obscureText: true,
                onSaved: (v) => _confirm = v ?? '',
                validator: (v) => v != null && v == _password ? null : 'Konfirmasi tidak sama',
              ),
              SizedBox(height: 24),
              ElevatedButton(
                child: Text('Daftar'),
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    _formKey.currentState?.save();
                    bool result = await authProvider.register(
                      name: _name,
                      email: _email,
                      password: _password,
                      passwordConfirmation: _confirm,
                      employeeId: _employeeId,
                    );
                    if (!result) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text(authProvider.errorMessage ?? 'Gagal register'),
                        backgroundColor: Colors.red,
                      ));
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
