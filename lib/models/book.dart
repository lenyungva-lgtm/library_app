class Book {
  final String id;
  String title;
  String author;
  String genre;
  String isbn;
  bool isBorrowed;
  DateTime? borrowedDate;

  Book({
    required this.id,
    required this.title,
    required this.author,
    this.genre = '',
    this.isbn = '',
    this.isBorrowed = false,
    this.borrowedDate,
  });
}
