import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/library_provider.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  Future<void> _confirmDelete(BuildContext context, Book book) async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete book?'),
        content:
            Text('Remove "${book.title}" from the collection permanently?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;

    context.read<LibraryProvider>().deleteBook(book.id);
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(content: Text('"${book.title}" deleted')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LibraryProvider>(
      builder: (context, library, _) {
        final books = library.books;
        if (books.isEmpty) {
          return const Center(child: Text('No books in the catalog yet.'));
        }
        return ListView.separated(
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: books.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final book = books[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: book.isBorrowed
                    ? Colors.orange.shade100
                    : Colors.green.shade100,
                child: Icon(
                  book.isBorrowed ? Icons.import_contacts : Icons.menu_book,
                  color: book.isBorrowed ? Colors.orange : Colors.green,
                  size: 20,
                ),
              ),
              title: Text(book.title),
              subtitle: Text(
                  '${book.author}${book.genre.isNotEmpty ? ' · ${book.genre}' : ''}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton(
                    onPressed: () =>
                        context.read<LibraryProvider>().toggleBorrow(book.id),
                    child: Text(book.isBorrowed ? 'Return' : 'Borrow'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    color: Colors.red,
                    onPressed: () => _confirmDelete(context, book),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
