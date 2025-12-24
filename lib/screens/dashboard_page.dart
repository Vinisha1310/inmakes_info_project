import 'package:flutter/material.dart';
import '../widgets/common.dart';
import '../widgets/metric_card.dart';
import '../app_theme.dart';
import '../data/mock_data.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool newLeadsToggle = true;

  @override
  Widget build(BuildContext context) {
    return InmakesScaffold(
      initialIndex: 0,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              title: Text('Hi Vinisha', style: const TextStyle(fontWeight: FontWeight.w700)),
              actions: [
                Row(
                  children: [
                    const Text('New Leads', style: TextStyle(color: Colors.grey)),
                    Switch(
                      value: newLeadsToggle,
                      onChanged: (v) => setState(() => newLeadsToggle = v),
                      activeColor: AppTheme.green,
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
              ],
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: const [
                        Expanded(
                          child: MetricCard(
                            color: AppTheme.green,
                            title: 'Sales closed today',
                            value: '14',
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: MetricCard(
                            color: AppTheme.orange,
                            title: 'Cold leads',
                            value: '2',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFE0E0E0)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: const [
                              Expanded(child: _KV('Payment links', '14')),
                              Expanded(child: _KV('Partial Payment', '4')),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: const [
                              Expanded(child: _KV('Expected sale', '₹1,10,000')),
                              Expanded(child: _KV('Actual Sale', '₹80,000')),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: const [
                              Expanded(child: _KV('Pending target', '₹1,10,000')),
                              Expanded(child: _KV('Performance', '90%')),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    const SectionTitle('Performance'),
                    Container(
                      height: 140,
                      decoration: BoxDecoration(
                        color: AppTheme.lightGrey,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Text('Line Graph - Performance 90% (March)', style: TextStyle(color: Colors.grey)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFFE0E0E0)),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          Text('This month', style: TextStyle(fontWeight: FontWeight.w700)),
                          Text('₹36,000 - March', style: TextStyle(color: Colors.grey)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            backgroundColor: AppTheme.green,
                            title: const Text(
                              'Congrats! New Lead Received!',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                            ),
                            content: const Text('Now let\'s convert it.', style: TextStyle(color: Colors.white)),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text('Close', style: TextStyle(color: Colors.white)),
                              )
                            ],
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppTheme.green.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppTheme.green),
                        ),
                        child: const Center(child: Text('Tap to show "New Lead Received" pop-up')),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _KV extends StatelessWidget {
  final String k;
  final String v;
  const _KV(this.k, this.v);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('$k: ', style: const TextStyle(fontWeight: FontWeight.w600)),
        Text(v),
      ],
    );
  }
}
