import 'package:flutter/material.dart';
import '../widgets/filter_sheet.dart';

class SearchExpandedPage extends StatelessWidget {
  const SearchExpandedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Expanded')),
      body: FilterSheet(
        onSearch: (filters) {
          // Keep page consistent; no navigation changes
        },
      ),
    );
  }
}
