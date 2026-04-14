// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_test1/main.dart';

void main() {
  testWidgets('L application affiche les onglets Star Wars', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const StarWarsApp());
    await tester.pumpAndSettle();

    expect(find.text('Films'), findsOneWidget);
    expect(find.text('Planetes'), findsOneWidget);
    expect(find.text('Personnages'), findsOneWidget);
  });
}
