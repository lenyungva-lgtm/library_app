import 'package:flutter_test/flutter_test.dart';

import 'package:library_app/main.dart';

void main() {
  testWidgets('library app loads the dashboard view', (tester) async {
    await tester.pumpWidget(const LibraryApp());

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Library Overview'), findsOneWidget);
    expect(find.text('Total Books'), findsOneWidget);
    expect(find.text('Available'), findsOneWidget);
    expect(find.text('Borrowed'), findsOneWidget);
  });
}
