import 'package:flutter/material.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final dateCtrl = TextEditingController(text: '02.02.2022 05:14PM');
  final typeCtrl = TextEditingController();
  final contentCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Notes')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Align(alignment: Alignment.centerLeft, child: Text('Date', style: TextStyle(fontWeight: FontWeight.w700))),
              const SizedBox(height: 8),
              TextField(controller: dateCtrl),
              const SizedBox(height: 16),
              const Align(alignment: Alignment.centerLeft, child: Text('Note type', style: TextStyle(fontWeight: FontWeight.w700))),
              const SizedBox(height: 8),
              TextField(controller: typeCtrl),
              const SizedBox(height: 16),
              const Align(alignment: Alignment.centerLeft, child: Text('Note content', style: TextStyle(fontWeight: FontWeight.w700))),
              const SizedBox(height: 8),
              TextField(controller: contentCtrl, maxLines: 6),
              const SizedBox(height: 24),
              ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Create')),
            ],
          ),
        ),
      ),
    );
  }
}
