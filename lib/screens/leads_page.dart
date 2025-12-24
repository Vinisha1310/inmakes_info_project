import 'package:flutter/material.dart';
import '../widgets/common.dart';
import '../widgets/status_chip.dart';
import '../widgets/contact_row.dart';
import '../widgets/filter_sheet.dart';
import '../data/mock_data.dart';
import '../routes.dart';
import '../app_theme.dart';

class LeadsPage extends StatefulWidget {
  const LeadsPage({super.key});

  @override
  State<LeadsPage> createState() => _LeadsPageState();
}

class _LeadsPageState extends State<LeadsPage> {
  final searchCtrl = TextEditingController();
  List<Map<String, dynamic>> filtered = MockData.leads;

  void openFilter() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => FractionallySizedBox(
        heightFactor: 0.9,
        child: FilterSheet(
          onSearch: (filters) {
            setState(() {
              filtered = MockData.leads.where((e) {
                final nameMatch = (filters['name'] as String?)?.isEmpty ?? true
                    ? true
                    : e['name'].toString().toLowerCase().contains(filters['name'].toString().toLowerCase());
                return nameMatch;
              }).toList();
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InmakesScaffold(
      initialIndex: 1,
      body: SafeArea(
        child: Column(
          children: [
            PrimaryHeader(
              title: 'Leads',
              trailing: IconButton(icon: const Icon(Icons.filter_list), onPressed: openFilter),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                controller: searchCtrl,
                decoration: InputDecoration(
                  hintText: 'Search',
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: () {
                      setState(() {
                        final q = searchCtrl.text.trim().toLowerCase();
                        filtered = MockData.leads.where((e) => e['name'].toString().toLowerCase().contains(q)).toList();
                      });
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (_, i) {
                  final lead = filtered[i];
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
                          Row(
                            children: [
                              Expanded(child: Text(lead['name'], style: const TextStyle(fontWeight: FontWeight.w700))),
                              StatusChip(text: 'New Lead', color: AppTheme.green),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text('Created on ${lead['created']}', style: const TextStyle(color: Colors.grey)),
                          const SizedBox(height: 8),
                          ContactRow(
                            onWhatsApp: () {},
                            onCall: () {},
                            onEmail: () {},
                            onSocial: () {},
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              OutlinedButton(
                                onPressed: () => Navigator.pushNamed(context, Routes.leadDetails, arguments: lead),
                                child: const Text('Details'),
                              ),
                              const SizedBox(width: 8),
                              OutlinedButton(
                                onPressed: () => Navigator.pushNamed(context, Routes.changeStatus, arguments: lead),
                                child: const Text('Change Status'),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
