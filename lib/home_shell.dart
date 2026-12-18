import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';
import 'pages/catalog_page.dart';
import 'pages/borrowed_books_page.dart';
import 'pages/add_book_page.dart';
import 'pages/search_page.dart';
import 'pages/info_page.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  static const _pages = [
    DashboardPage(),
    CatalogPage(),
    BorrowedBooksPage(),
    AddBookPage(),
    SearchPage(),
    InfoPage(),
  ];

  static const _labels = [
    'Dashboard',
    'Catalog',
    'Borrowed Books',
    'Add Book',
    'Search',
    'Info',
  ];

  static const _icons = [
    Icons.dashboard,
    Icons.library_books,
    Icons.import_contacts,
    Icons.add_box,
    Icons.search,
    Icons.info_outline,
  ];

  void _select(int index) {
    setState(() => _selectedIndex = index);
    Navigator.pop(context); // close the drawer
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_labels[_selectedIndex])),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.indigo),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Library Manager',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
            ),
            for (var i = 0; i < _labels.length; i++)
              ListTile(
                leading: Icon(_icons[i]),
                title: Text(_labels[i]),
                selected: _selectedIndex == i,
                onTap: () => _select(i),
              ),
          ],
        ),
      ),
      // Wrap in a Builder-less approach: each page provides its own AppBar,
      // and IndexedStack preserves each page's state when switching.
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
    );
  }
}
