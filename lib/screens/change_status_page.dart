import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../app_theme.dart';

class ChangeStatusPage extends StatefulWidget {
  const ChangeStatusPage({super.key});

  @override
  State<ChangeStatusPage> createState() => _ChangeStatusPageState();
}

class _ChangeStatusPageState extends State<ChangeStatusPage> {
  String? selectedPaymentStatus;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Change Status')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Full Payment', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              RadioListTile<String>(
                title: const Text('Full Payment'),
                value: 'Full Payment',
                groupValue: selectedPaymentStatus,
                onChanged: (v) => setState(() => selectedPaymentStatus = v),
              ),
              const SizedBox(height: 8),
              const Text('Partial Payment', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              RadioListTile<String>(
                title: const Text('Partial Payment'),
                subtitle: Text(StatusOptions.paymentDescriptions['Partial Payment']!),
                value: 'Partial Payment',
                groupValue: selectedPaymentStatus,
                onChanged: (v) => setState(() => selectedPaymentStatus = v),
              ),
              const SizedBox(height: 8),
              const Text('Offline Payment', style: TextStyle(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              RadioListTile<String>(
                title: const Text('Offline Payment'),
                subtitle: Text(StatusOptions.paymentDescriptions['Offline Payment']!),
                value: 'Offline Payment',
                groupValue: selectedPaymentStatus,
                onChanged: (v) => setState(() => selectedPaymentStatus = v),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Confirm'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
