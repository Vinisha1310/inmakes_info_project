import 'package:flutter/material.dart';
import '../app_theme.dart';

class FilterSheet extends StatefulWidget {
  final void Function(Map<String, dynamic>) onSearch;
  const FilterSheet({super.key, required this.onSearch});

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  final TextEditingController nameCtrl = TextEditingController();
  DateTime? startDate;
  DateTime? endDate;
  String? product;
  String? paymentType;

  Future<void> pickDate(bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      initialDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        if (isStart) startDate = picked; else endDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Search Expanded', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),

            const Text('Name', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            TextField(controller: nameCtrl),

            const SizedBox(height: 16),
            const Text('Start Date', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => pickDate(true),
              child: Text(startDate == null ? 'Select date' : '${startDate!.day}-${startDate!.month}-${startDate!.year}'),
            ),

            const SizedBox(height: 16),
            const Text('End Date', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => pickDate(false),
              child: Text(endDate == null ? 'Select date' : '${endDate!.day}-${endDate!.month}-${endDate!.year}'),
            ),

            const SizedBox(height: 16),
            const Text('Product', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              items: const [
                DropdownMenuItem(value: 'Product A', child: Text('Product A')),
                DropdownMenuItem(value: 'Product B', child: Text('Product B')),
              ],
              onChanged: (v) => setState(() => product = v),
            ),

            const SizedBox(height: 16),
            const Text('Payment Type', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Column(
              children: [
                RadioListTile<String>(
                  value: 'Full Payment', groupValue: paymentType, onChanged: (v) => setState(() => paymentType = v), title: const Text('Full Payment')),
                RadioListTile<String>(
                  value: 'Partial Payment', groupValue: paymentType, onChanged: (v) => setState(() => paymentType = v), title: const Text('Partial Payment')),
                RadioListTile<String>(
                  value: 'Offline Payment', groupValue: paymentType, onChanged: (v) => setState(() => paymentType = v), title: const Text('Offline Payment')),
              ],
            ),

            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        nameCtrl.clear();
                        startDate = null;
                        endDate = null;
                        product = null;
                        paymentType = null;
                      });
                    },
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onSearch({
                        'name': nameCtrl.text,
                        'startDate': startDate,
                        'endDate': endDate,
                        'product': product,
                        'paymentType': paymentType,
                      });
                      Navigator.pop(context);
                    },
                    child: const Text('Continue'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
