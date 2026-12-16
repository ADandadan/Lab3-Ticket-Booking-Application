import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ticket_app/screens/home/home_screen.dart';

void main() {
  testWidgets('filters home flights by route code without case sensitivity', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.enterText(find.byType(TextField), 'kul');
    await tester.pumpAndSettle();

    expect(find.text('KUL'), findsOneWidget);
    expect(find.text('NYC'), findsNothing);
    expect(find.text('Hotels'), findsNothing);
  });

  testWidgets('filters hotels and shows an empty state for no matches', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: HomeScreen()));

    await tester.enterText(find.byType(TextField), 'Dubai');
    await tester.pumpAndSettle();

    expect(find.text('Best City Pool'), findsOneWidget);
    expect(find.text('Open Space'), findsNothing);
    expect(find.text('Upcoming Flights'), findsNothing);

    await tester.tap(find.byTooltip('Clear search'));
    await tester.pumpAndSettle();

    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      '',
    );
    expect(find.text('Open Space'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'not a destination');
    await tester.pumpAndSettle();

    expect(find.text('No flights or hotels found.'), findsOneWidget);
  });
}
