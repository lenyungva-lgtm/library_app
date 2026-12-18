import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/library_provider.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'Search by title, author, genre, or ISBN',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            // Reactive: every keystroke updates the provider, which
            // notifies listeners and rebuilds the Consumer below.
            onChanged: (value) =>
                context.read<LibraryProvider>().setSearchQuery(value),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Consumer<LibraryProvider>(
              builder: (context, library, _) {
                if (library.searchQuery.trim().isEmpty) {
                  return const Center(child: Text('Start typing to search the catalog.'));
                }
                final results = library.searchResults;
                if (results.isEmpty) {
                  return const Center(child: Text('No matches found.'));
                }
                return ListView.separated(
                  itemCount: results.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final book = results[index];
                    return ListTile(
                      leading: Icon(
                        book.isBorrowed ? Icons.import_contacts : Icons.menu_book,
                        color: book.isBorrowed ? Colors.orange : Colors.green,
                      ),
                      title: Text(book.title),
                      subtitle: Text('${book.author}${book.genre.isNotEmpty ? ' · ${book.genre}' : ''}'),
                      trailing: Text(book.isBorrowed ? 'Borrowed' : 'Available'),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
