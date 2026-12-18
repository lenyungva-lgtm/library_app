import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/library_provider.dart';

class BorrowedBooksPage extends StatelessWidget {
  const BorrowedBooksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LibraryProvider>(
      builder: (context, library, _) {
        final borrowed = library.borrowedBooks;
        if (borrowed.isEmpty) {
          return const Center(child: Text('No books are currently borrowed.'));
        }
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: borrowed.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final book = borrowed[index];
            final days = book.borrowedDate == null
                ? 0
                : DateTime.now().difference(book.borrowedDate!).inDays;
            return ListTile(
              leading: const Icon(Icons.import_contacts, color: Colors.orange),
              title: Text(book.title),
              subtitle: Text('by ${book.author} · borrowed $days day(s) ago'),
              trailing: TextButton(
                onPressed: () => context.read<LibraryProvider>().toggleBorrow(book.id),
                child: const Text('Return'),
              ),
            );
          },
        );
      },
    );
  }
}
