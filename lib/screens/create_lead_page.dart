import 'package:flutter/material.dart';

class CreateLeadPage extends StatefulWidget {
  const CreateLeadPage({super.key});

  @override
  State<CreateLeadPage> createState() => _CreateLeadPageState();
}

class _CreateLeadPageState extends State<CreateLeadPage> {
  final dateCtrl = TextEditingController(text: '02.02.2022 05:14PM');
  final nameCtrl = TextEditingController(text: 'Mark Spector');
  final phoneCtrl = TextEditingController(text: '+91 8745621200');
  final emailCtrl = TextEditingController();
  final qualificationCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Lead')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Align(alignment: Alignment.centerLeft, child: Text('Date', style: TextStyle(fontWeight: FontWeight.w700))),
              const SizedBox(height: 8),
              TextField(controller: dateCtrl),
              const SizedBox(height: 16),
              const Align(alignment: Alignment.centerLeft, child: Text('Name', style: TextStyle(fontWeight: FontWeight.w700))),
              const SizedBox(height: 8),
              TextField(controller: nameCtrl),
              const SizedBox(height: 16),
              const Align(alignment: Alignment.centerLeft, child: Text('Phone Number', style: TextStyle(fontWeight: FontWeight.w700))),
              const SizedBox(height: 8),
              TextField(controller: phoneCtrl),
              const SizedBox(height: 16),
              const Align(alignment: Alignment.centerLeft, child: Text('Email', style: TextStyle(fontWeight: FontWeight.w700))),
              const SizedBox(height: 8),
              TextField(controller: emailCtrl),
              const SizedBox(height: 16),
              const Align(alignment: Alignment.centerLeft, child: Text('Qualification', style: TextStyle(fontWeight: FontWeight.w700))),
              const SizedBox(height: 8),
              TextField(controller: qualificationCtrl),
              const SizedBox(height: 24),
              ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Create')),
            ],
          ),
        ),
      ),
    );
  }
}
