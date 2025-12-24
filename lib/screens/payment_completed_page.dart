import 'package:flutter/material.dart';
import '../routes.dart';

class PaymentCompletedPage extends StatelessWidget {
  const PaymentCompletedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final entries = [
      {
        'name': 'Markus Coralo',
        'email': 'markus@gmail.com',
        'phone': '+91 9876543210',
      },
      {
        'name': 'Markus Coralo',
        'email': 'markus@gmail.com',
        'phone': '+91 9876543210',
      },
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Payment completed')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: entries.length,
        itemBuilder: (_, i) {
          final e = entries[i];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFE0E0E0)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(e['name']!, style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text('Email: ${e['email']}'),
                  Text('Phone: ${e['phone']}'),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      OutlinedButton(
                        onPressed: () => Navigator.pushNamed(context, Routes.saleClosed),
                        child: const Text('Complete Admission'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
