import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart'; // ✨ Tambahkan ini
import '../../providers/auth_provider.dart';
import '../home/dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  // Cek apakah logo.png ada di assets
  Future<bool> _assetLogoExists(BuildContext context) async {
    try {
      await DefaultAssetBundle.of(context).load('assets/logo.png');
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF3A53A4), Color(0xFF52B6F7)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Consumer<AuthProvider>(
                  builder: (context, authProvider, child) {
                    return Card(
                      elevation: 10,
                      shadowColor: theme.primaryColor.withOpacity(0.2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(28.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Logo: png atau svg fallback
                            FutureBuilder<bool>(
                              future: _assetLogoExists(context),
                              builder: (context, snapshot) {
                                if (snapshot.connectionState ==
                                    ConnectionState.done) {
                                  if (snapshot.data == true) {
                                    return SizedBox(
                                      height: 70,
                                      child: Image.asset(
                                        "assets/logo.png",
                                        fit: BoxFit.contain,
                                      ),
                                    );
                                  } else {
                                    // Ganti assets/logo.svg dengan SVG brandingmu
                                    return SizedBox(
                                      height: 70,
                                      child: SvgPicture.asset(
                                        "assets/logo.svg",
                                        fit: BoxFit.contain,
                                      ),
                                    );
                                  }
                                }
                                return const SizedBox(height: 70);
                              },
                            ),
                            const SizedBox(height: 32),
                            Text(
                              "Presensi App",
                              style: theme.textTheme.headlineSmall!.copyWith(
                                fontWeight: FontWeight.bold,
                                color: theme.primaryColor,
                              ),
                            ),
                            const SizedBox(height: 24),
                            TextField(
                              controller: _emailController,
                              decoration: InputDecoration(
                                labelText: "Email",
                                prefixIcon: const Icon(Icons.email_outlined),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                filled: true,
                                fillColor: Colors.grey[100],
                              ),
                              keyboardType: TextInputType.emailAddress,
                              autofillHints: const [AutofillHints.email],
                            ),
                            const SizedBox(height: 18),
                            TextField(
                              controller: _passwordController,
                              obscureText: true,
                              decoration: InputDecoration(
                                labelText: "Password",
                                prefixIcon: const Icon(Icons.lock_outline),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                filled: true,
                                fillColor: Colors.grey[100],
                              ),
                              autofillHints: const [AutofillHints.password],
                            ),
                            const SizedBox(height: 28),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  textStyle: const TextStyle(fontSize: 18),
                                ),
                                onPressed: authProvider.isLoading
                                    ? null
                                    : () => _performLogin(context),
                                child: authProvider.isLoading
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2.5,
                                        ),
                                      )
                                    : const Text("Login"),
                              ),
                            ),
                            if (authProvider.errorMessage != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 16),
                                child: Text(
                                  authProvider.errorMessage!,
                                  style: const TextStyle(color: Colors.red),
                                ),
                              ),
                            const SizedBox(height: 12),
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                "Lupa Password?",
                                style: TextStyle(color: theme.primaryColor),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _performLogin(BuildContext context) async {
    final authProvider = context.read<AuthProvider>();

    print('=== STARTING LOGIN PROCESS ===');
    print('Email: ${_emailController.text.trim()}');

    try {
      final success = await authProvider.login(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      print('=== LOGIN RESULT: $success ===');
      print('Auth Status: ${authProvider.status}');
      print('User: ${authProvider.user?.name}');

      if (success && mounted) {
        print('=== ATTEMPTING NAVIGATION ===');

        await Navigator.pushReplacementNamed(
          context,
          DashboardScreen.routeName,
        );

        print('=== NAVIGATION COMPLETED ===');
      } else {
        print('=== LOGIN FAILED: ${authProvider.errorMessage} ===');
      }
    } catch (e) {
      print('=== LOGIN EXCEPTION: $e ===');
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
