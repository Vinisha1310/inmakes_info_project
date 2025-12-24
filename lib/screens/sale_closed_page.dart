import 'package:flutter/material.dart';

class SaleClosedPage extends StatefulWidget {
  const SaleClosedPage({super.key});

  @override
  State<SaleClosedPage> createState() => _SaleClosedPageState();
}

class _SaleClosedPageState extends State<SaleClosedPage> {
  final houseCtrl = TextEditingController(text: 'House No 2006');
  final streetCtrl = TextEditingController(text: 'Street Name');
  final address3Ctrl = TextEditingController(text: 'Town');
  final pincodeCtrl = TextEditingController(text: '654321');
  final altPhoneCtrl = TextEditingController(text: '+91 9876543210');
  final batchCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sale closed')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _Field('House Number', houseCtrl),
            const SizedBox(height: 12),
            _Field('Street Name', streetCtrl),
            const SizedBox(height: 12),
            _Field('Address Line 3', address3Ctrl),
            const SizedBox(height: 12),
            _Field('Pincode', pincodeCtrl),
            const SizedBox(height: 12),
            _Field('Alternate Phone Number', altPhoneCtrl),
            const SizedBox(height: 12),
            _Field('Batch', batchCtrl),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Submit')),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFE0E0E0)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Markus Coralo', style: TextStyle(fontWeight: FontWeight.w700)),
                  SizedBox(height: 4),
                  Text('House No 2006, Street Name, Town, 654321'),
                  SizedBox(height: 4),
                  Text('Email: markus@gmail.com • Phone: +91 9876543210'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  const _Field(this.label, this.controller);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        TextField(controller: controller),
      ],
    );
  }
}
