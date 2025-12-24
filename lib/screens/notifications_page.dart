import 'package:flutter/material.dart';
import '../widgets/common.dart';
import '../data/mock_data.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return InmakesScaffold(
      initialIndex: 0,
      body: SafeArea(
        child: Column(
          children: [
            const PrimaryHeader(title: 'Notifications'),
            Expanded(
              child: ListView.separated(
                itemCount: MockData.notifications.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (_, i) {
                  final text = MockData.notifications[i];
                  return ListTile(
                    title: Text('New Lead', style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text(text),
                    trailing: const Text('New', style: TextStyle(color: Colors.green, fontWeight: FontWeight.w700)),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
