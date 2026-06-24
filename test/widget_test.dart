// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:mak_football/main.dart';

void main() {
  testWidgets('Main menu renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const FootballStreetLegendApp());
    await tester.pumpAndSettle();

    expect(find.text('Football Street Legend'), findsOneWidget);
    expect(find.text('▶ Play Career'), findsOneWidget);
    expect(find.text('⚽ Quick Match'), findsOneWidget);
  });
}
