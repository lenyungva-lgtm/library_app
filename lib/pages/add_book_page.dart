import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/library_provider.dart';

class AddBookPage extends StatefulWidget {
  const AddBookPage({super.key});

  @override
  State<AddBookPage> createState() => _AddBookPageState();
}

class _AddBookPageState extends State<AddBookPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _authorController = TextEditingController();
  final _genreController = TextEditingController();
  final _isbnController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _genreController.dispose();
    _isbnController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      context.read<LibraryProvider>().addBook(
            title: _titleController.text,
            author: _authorController.text,
            genre: _genreController.text,
            isbn: _isbnController.text,
          );
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('"${_titleController.text}" added to catalog')),
      );
      _formKey.currentState!.reset();
      _titleController.clear();
      _authorController.clear();
      _genreController.clear();
      _isbnController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: ListView(
          children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title *'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Title is required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _authorController,
              decoration: const InputDecoration(labelText: 'Author *'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Author is required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _genreController,
              decoration: const InputDecoration(labelText: 'Genre (optional)'),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _isbnController,
              decoration: const InputDecoration(labelText: 'ISBN (optional)'),
              keyboardType: TextInputType.number,
              validator: (v) {
                if (v == null || v.trim().isEmpty) return null;
                final digitsOnly = v.trim().replaceAll('-', '');
                if (digitsOnly.length != 10 && digitsOnly.length != 13) {
                  return 'ISBN must be 10 or 13 digits';
                }
                if (!RegExp(r'^\d+$').hasMatch(digitsOnly)) {
                  return 'ISBN must contain only digits';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _submit,
              icon: const Icon(Icons.add),
              label: const Text('Add Book'),
            ),
          ],
        ),
      ),
    );
  }
}
