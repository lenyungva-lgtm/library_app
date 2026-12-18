import 'package:flutter/foundation.dart';

class Book {
  final String id;
  final String title;
  final String author;
  final String genre;
  final String isbn;
  final String description;
  final String publisher;
  final int publishedYear;
  final String language;
  final String category;
  final String coverImage;
  final bool isBorrowed;
  final DateTime? borrowedDate;
  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.genre,
    required this.isbn,
    this.description = '',
    this.publisher = '',
    this.publishedYear = 0,
    this.language = 'ខ្មែរ',
    this.category = '',
    this.coverImage = '',
    this.isBorrowed = false,
    this.borrowedDate,
  });
}

/// Single source of truth for the in-memory book collection.
/// All 6 pages read from / write through this provider so state
/// stays consistent across the app (no page keeps its own copy).
class LibraryProvider extends ChangeNotifier {
  final List<Book> _books = [
    Book(
      id: '1',
      title: 'កុលាបប៉ៃលិន',
      author: 'ញ៉ុក ថែម',
      genre: 'ប្រលោមលោកខ្មែរ',
      isbn: 'DEMO-001',
      description:
          'ប្រលោមលោកខ្មែរដ៏ល្បីមួយ ដែលបង្ហាញពីជីវិត ស្នេហា គុណធម៌ និងការតស៊ូក្នុងជីវិត។',
      publisher: 'បណ្ណាគារខ្មែរ',
      publishedYear: 1936,
      language: 'ខ្មែរ',
      category: 'អក្សរសិល្ប៍',
      coverImage: 'assets/images/kolab_pailin.jpg',
    ),
    Book(
      id: '2',
      title: 'ផ្កាស្រពោន',
      author: 'នូ ហាច',
      genre: 'ប្រលោមលោកខ្មែរ',
      isbn: 'DEMO-002',
      description:
          'ស្នាដៃអក្សរសិល្ប៍ខ្មែរដែលនិយាយអំពីស្នេហា ជីវិត និងបញ្ហាសង្គម។',
      publisher: 'បណ្ណាគារខ្មែរ',
      publishedYear: 1949,
      language: 'ខ្មែរ',
      category: 'អក្សរសិល្ប៍',
      coverImage: 'assets/images/phka_srapoun.jpg',
      isBorrowed: true,
      borrowedDate: DateTime.now().subtract(
        const Duration(days: 3),
      ),
    ),
    Book(
      id: '3',
      title: 'សូផាត',
      author: 'រឹម គីន',
      genre: 'ប្រលោមលោកខ្មែរ',
      isbn: 'DEMO-003',
      description:
          'ប្រលោមលោកខ្មែរដែលបង្ហាញពីស្នេហា ជីវិត និងទំនាក់ទំនងរបស់មនុស្សក្នុងសង្គម។',
      publisher: 'បណ្ណាគារខ្មែរ',
      publishedYear: 1938,
      language: 'ខ្មែរ',
      category: 'អក្សរសិល្ប៍',
      coverImage: 'assets/images/sophat.jpg',
    ),
    Book(
      id: '4',
      title: 'ទុំទាវ',
      author: 'ភិក្ខុ សោម',
      genre: 'អក្សរសិល្ប៍ខ្មែរ',
      isbn: 'DEMO-004',
      description:
          'រឿងអក្សរសិល្ប៍ខ្មែរដ៏ល្បីដែលនិយាយអំពីស្នេហា ទំនៀមទម្លាប់ និងជម្លោះក្នុងសង្គម។',
      publisher: 'បណ្ណាគារខ្មែរ',
      publishedYear: 1915,
      language: 'ខ្មែរ',
      category: 'អក្សរសិល្ប៍',
      coverImage: 'assets/images/tum_teav.jpg',
      isBorrowed: true,
      borrowedDate: DateTime.now().subtract(
        const Duration(days: 1),
      ),
    ),
    Book(
      id: '5',
      title: 'រឿងព្រេងខ្មែរ',
      author: 'អ្នកនិពន្ធប្រជាប្រិយ',
      genre: 'រឿងព្រេងប្រជាប្រិយ',
      isbn: 'DEMO-005',
      description:
          'សៀវភៅប្រមូលផ្ដុំរឿងព្រេងប្រជាប្រិយខ្មែរ ដែលបង្ហាញពីជំនឿ ប្រពៃណី និងវប្បធម៌ខ្មែរ។',
      publisher: 'បណ្ណាគារខ្មែរ',
      publishedYear: 2020,
      language: 'ខ្មែរ',
      category: 'វប្បធម៌',
      coverImage: 'assets/images/khmer_folktales.jpg',
    ),
    Book(
      id: '6',
      title: 'ប្រវត្តិសាស្ត្រកម្ពុជា',
      author: 'អ្នកស្រាវជ្រាវប្រវត្តិសាស្ត្រ',
      genre: 'ប្រវត្តិសាស្ត្រ',
      isbn: 'DEMO-006',
      description:
          'សៀវភៅសិក្សាអំពីប្រវត្តិសាស្ត្រកម្ពុជា និងព្រឹត្តិការណ៍សំខាន់ៗរបស់ប្រទេស។',
      publisher: 'បោះពុម្ពផ្សាយខ្មែរ',
      publishedYear: 2021,
      language: 'ខ្មែរ',
      category: 'ប្រវត្តិសាស្ត្រ',
      coverImage: 'assets/images/cambodia_history.jpg',
    ),
    Book(
      id: '7',
      title: 'អក្សរសិល្ប៍ខ្មែរ',
      author: 'អ្នកនិពន្ធខ្មែរ',
      genre: 'អក្សរសិល្ប៍',
      isbn: 'DEMO-007',
      description:
          'សៀវភៅសិក្សាអំពីអក្សរសិល្ប៍ខ្មែរ និងការវិវត្តនៃស្នាដៃអក្សរសិល្ប៍។',
      publisher: 'បោះពុម្ពផ្សាយខ្មែរ',
      publishedYear: 2022,
      language: 'ខ្មែរ',
      category: 'អក្សរសិល្ប៍',
      coverImage: 'assets/images/khmer_literature.jpg',
    ),
    Book(
      id: '8',
      title: 'វប្បធម៌ និងប្រពៃណីខ្មែរ',
      author: 'អ្នកស្រាវជ្រាវខ្មែរ',
      genre: 'វប្បធម៌',
      isbn: 'DEMO-008',
      description:
          'សៀវភៅសិក្សាអំពីវប្បធម៌ ប្រពៃណី ពិធីបុណ្យ និងទំនៀមទម្លាប់របស់ប្រជាជនកម្ពុជា។',
      publisher: 'បោះពុម្ពផ្សាយខ្មែរ',
      publishedYear: 2022,
      language: 'ខ្មែរ',
      category: 'វប្បធម៌',
      coverImage: 'assets/images/khmer_culture.jpg',
    ),
    Book(
      id: '9',
      title: 'ប្រាសាទអង្គរ',
      author: 'អ្នកស្រាវជ្រាវខ្មែរ',
      genre: 'ប្រវត្តិសាស្ត្រ និងវប្បធម៌',
      isbn: 'DEMO-009',
      description:
          'សៀវភៅអំពីប្រាសាទអង្គរ ប្រវត្តិសាស្ត្រ ស្ថាបត្យកម្ម និងមរតកវប្បធម៌របស់កម្ពុជា។',
      publisher: 'បោះពុម្ពផ្សាយខ្មែរ',
      publishedYear: 2023,
      language: 'ខ្មែរ',
      category: 'ប្រវត្តិសាស្ត្រ',
      coverImage: 'assets/images/angkor.jpg',
    ),
    Book(
      id: '10',
      title: 'ប្រវត្តិសាស្ត្រខ្មែរ',
      author: 'អ្នកស្រាវជ្រាវខ្មែរ',
      genre: 'ប្រវត្តិសាស្ត្រ',
      isbn: 'DEMO-010',
      description:
          'សៀវភៅសម្រាប់សិក្សាអំពីប្រវត្តិសាស្ត្រខ្មែរ ចាប់ពីសម័យបុរាណរហូតដល់សម័យទំនើប។',
      publisher: 'បោះពុម្ពផ្សាយខ្មែរ',
      publishedYear: 2023,
      language: 'ខ្មែរ',
      category: 'ប្រវត្តិសាស្ត្រ',
      coverImage: 'assets/images/khmer_history.jpg',
    ),
  ];

  String _searchQuery = '';

  // ---- Read-only access ----
  List<Book> get books => List.unmodifiable(_books);
  String get searchQuery => _searchQuery;

  // ---- Computed / aggregated properties (DashboardPage) ----
  int get totalBooks => _books.length;
  int get availableCount => _books.where((b) => !b.isBorrowed).length;
  int get borrowedCount => _books.where((b) => b.isBorrowed).length;

  // ---- Filtered views ----
  List<Book> get borrowedBooks =>
      _books.where((b) => b.isBorrowed).toList(growable: false);

  List<Book> get searchResults {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return _books.where((b) {
      return b.title.toLowerCase().contains(q) ||
          b.author.toLowerCase().contains(q) ||
          b.genre.toLowerCase().contains(q) ||
          b.isbn.toLowerCase().contains(q);
    }).toList(growable: false);
  }

  // ---- Mutations ----
  void setSearchQuery(String query) {
    final normalizedQuery = query.trim();
    if (_searchQuery == normalizedQuery) return;
    _searchQuery = normalizedQuery;
    notifyListeners();
  }

  void addBook({
    required String title,
    required String author,
    String genre = '',
    String isbn = '',
  }) {
    _books.add(Book(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim(),
      author: author.trim(),
      genre: genre.trim(),
      isbn: isbn.trim(),
    ));
    notifyListeners();
  }

  void toggleBorrow(String id) {
    final index = _books.indexWhere((b) => b.id == id);
    if (index == -1) return;

    final book = _books[index];
    final isBorrowed = !book.isBorrowed;
    _books[index] = Book(
      id: book.id,
      title: book.title,
      author: book.author,
      genre: book.genre,
      isbn: book.isbn,
      description: book.description,
      publisher: book.publisher,
      publishedYear: book.publishedYear,
      language: book.language,
      category: book.category,
      coverImage: book.coverImage,
      isBorrowed: isBorrowed,
      borrowedDate: isBorrowed ? DateTime.now() : null,
    );
    notifyListeners();
  }

  void deleteBook(String id) {
    _books.removeWhere((b) => b.id == id);
    notifyListeners();
  }
}
