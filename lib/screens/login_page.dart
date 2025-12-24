import 'package:flutter/material.dart';
import '../routes.dart';
import '../app_theme.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userCtrl = TextEditingController(text: 'Vinisha1310');
  final passCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 24),
                const Text('Inmakes Learning Hub', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                const SizedBox(height: 24),
                Container(
                  width: 88, height: 88,
                  decoration: BoxDecoration(color: AppTheme.green.withOpacity(0.1), shape: BoxShape.circle),
                  child: const Center(child: Icon(Icons.lock, color: AppTheme.green, size: 40)),
                ),
                const SizedBox(height: 16),
                const Text('Welcome to Inmakes!', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 4),
                const Text('Sign in to continue', style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 24),
                Align(alignment: Alignment.centerLeft, child: const Text('Username', style: TextStyle(fontWeight: FontWeight.w600))),
                const SizedBox(height: 8),
                TextField(controller: userCtrl),
                const SizedBox(height: 16),
                Align(alignment: Alignment.centerLeft, child: const Text('Password', style: TextStyle(fontWeight: FontWeight.w600))),
                const SizedBox(height: 8),
                TextField(controller: passCtrl, obscureText: true),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => Navigator.pushReplacementNamed(context, Routes.dashboard),
                  child: const Text('Login'),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {},
                  child: const Text('Forgot Password?'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
