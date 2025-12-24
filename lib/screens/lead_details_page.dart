import 'package:flutter/material.dart';
import '../widgets/common.dart';
import '../widgets/status_chip.dart';
import '../widgets/note_tile.dart';
import '../app_theme.dart';

class LeadDetailsPage extends StatelessWidget {
  const LeadDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final lead = (ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?);
    final name = lead?['name'] ?? 'Justin Varghese';

    return Scaffold(
      appBar: AppBar(title: const Text('Lead Details')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Row(
                children: const [
                  StatusChip(text: 'Phone Switched Off', color: Colors.red),
                  SizedBox(width: 8),
                  StatusChip(text: 'Partial Payment', color: AppTheme.orange),
                ],
              ),
              const SizedBox(height: 16),
              const SectionTitle('Contact details'),
              const SizedBox(height: 8),
              const _LV(label: 'Email', value: 'mark4u4u@gmail.com'),
              const _LV(label: 'Phone', value: '+91 8745624310'),
              const _LV(label: 'Date', value: '22.02.2022'),
              const _LV(label: 'Social media', value: 'Facebook, Instagram'),

              const SizedBox(height: 16),
              const SectionTitle('Status history'),
              const _Bullet('Phone Switched Off'),
              const _Bullet('Partial Payment'),

              const SizedBox(height: 16),
              const SectionTitle('Notes'),
              const NoteTile(
                title: 'Note heading',
                date: '18-Feb-2021',
                content:
                    'This is a note content for testing CRM application. This is a note content for testing CRM application.',
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pushNamed(context, '/add-note'),
                      child: const Text('Add Notes'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, '/create-lead'),
                      child: const Text('Create Lead'),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _LV extends StatelessWidget {
  final String label;
  final String value;
  const _LV({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.w700)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  const _Bullet(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.circle, size: 8, color: Colors.grey),
        const SizedBox(width: 8),
        Text(text),
      ],
    );
  }
}
