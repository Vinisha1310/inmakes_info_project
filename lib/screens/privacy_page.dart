import 'package:flutter/material.dart';
import '../widgets/common.dart';
import '../routes.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return InmakesScaffold(
      initialIndex: 3,
      body: SafeArea(
        child: Column(
          children: [
            const PrimaryHeader(title: 'Profile'),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const CircleAvatar(radius: 36, child: Icon(Icons.person, size: 40)),
                    const SizedBox(height: 12),
                    const Text('Vinisha', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                    const Text('vinisha@gmail.com', style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 24),
                    ListTile(
                      title: const Text('Change Password', style: TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: const Text('Secure your account'),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () => Navigator.pushNamed(context, Routes.changePassword),
                    ),
                    const Spacer(),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                      onPressed: () => Navigator.pushNamedAndRemoveUntil(context, Routes.login, (_) => false),
                      child: const Text('Logout'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
