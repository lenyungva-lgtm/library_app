import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
          Text('Library Manager', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 4),
          Text('Version 1.0.0'),
          SizedBox(height: 16),
          Text('About', style: TextStyle(fontWeight: FontWeight.w600)),
          SizedBox(height: 4),
          Text(
            'A lightweight book-tracking app built with Flutter and the '
            'Provider state-management package. It lets you catalog books, '
            'track borrow/return status, and search the collection.',
          ),
          SizedBox(height: 16),
          Text('Data & Constraints', style: TextStyle(fontWeight: FontWeight.w600)),
          SizedBox(height: 4),
          Text('• All data is held in memory for this session only — nothing '
              'is persisted to disk, so restarting the app resets the catalog.'),
          Text('• Titles and authors are required fields when adding a book.'),
          Text('• ISBNs, if provided, must be 10 or 13 digits.'),
          SizedBox(height: 16),
          Text('System', style: TextStyle(fontWeight: FontWeight.w600)),
          SizedBox(height: 4),
          Text('• State management: provider (ChangeNotifier)'),
          Text('• Pages: Dashboard, Catalog, Borrowed Books, Add Book, Search, Info'),
      ],
    );
  }
}
