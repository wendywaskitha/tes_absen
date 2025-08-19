import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  static const routeName = '/profile';
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AuthProvider>();
    final user = provider.user;

    if (user == null) {
      return Scaffold(appBar: AppBar(title: Text('Profil')), body: Center(child: Text('User tidak ditemukan')));
    }

    return Scaffold(
      appBar: AppBar(title: Text('Profil')),
      body: ListView(
        children: [
          ListTile(title: Text('Nama'), subtitle: Text(user.name)),
          ListTile(title: Text('Email'), subtitle: Text(user.email)),
          ListTile(title: Text('ID'), subtitle: Text(user.employeeId)),
          ListTile(title: Text('Jabatan'), subtitle: Text(user.position ?? '-')),
          ListTile(title: Text('Departemen'), subtitle: Text(user.department ?? '-')),
          ListTile(
            title: Text('Ganti Password'),
            onTap: () => Navigator.pushNamed(context, '/change-password'),
            trailing: Icon(Icons.lock),
          ),
        ],
      ),
    );
  }
}
