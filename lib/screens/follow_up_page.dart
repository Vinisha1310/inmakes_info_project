import 'package:flutter/material.dart';
import '../widgets/common.dart';
import '../data/mock_data.dart';
import '../widgets/contact_row.dart';
import '../routes.dart';

class FollowUpPage extends StatelessWidget {
  const FollowUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return InmakesScaffold(
      initialIndex: 2,
      body: SafeArea(
        child: Column(
          children: [
            const PrimaryHeader(title: 'Follow up'),
            Expanded(
              child: ListView.builder(
                itemCount: MockData.followUpEntries.length,
                itemBuilder: (_, i) {
                  final e = MockData.followUpEntries[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                          Text('${e['product']} • ${e['created']}', style: const TextStyle(color: Colors.grey)),
                          const SizedBox(height: 8),
                          ContactRow(onWhatsApp: () {}, onCall: () {}, onEmail: () {}, onSocial: () {}),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              OutlinedButton(
                                onPressed: () => Navigator.pushNamed(context, Routes.searchExpanded),
                                child: const Text('Search Expanded'),
                              ),
                              const SizedBox(width: 8),
                              OutlinedButton(
                                onPressed: () => Navigator.pushNamed(context, Routes.paymentCompleted),
                                child: const Text('Payment completed'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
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
