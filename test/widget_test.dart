import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:velvet/app/app.dart';

void main() {
  testWidgets('home filters providers locally', (tester) async {
    await tester.pumpWidget(const VelvetApp());
    expect(find.text('Trending Nearby'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Lori');
    await tester.pumpAndSettle();
    expect(find.text('Lori Massage Parlour'), findsWidgets);
    expect(find.text('Glow Studio'), findsNothing);
  });

  testWidgets('filter changes apply and reset locally', (tester) async {
    await tester.pumpWidget(const VelvetApp());
    await tester.tap(find.byTooltip('Open filters'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('All Suburbs'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ascot Vale').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    expect(find.text('Satyam Kumar'), findsWidgets);
    expect(find.text('Lori Massage Parlour'), findsNothing);
    await tester.tap(find.byTooltip('Open filters'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset Filters'));
    await tester.tap(find.text('Apply'));
    await tester.pumpAndSettle();
    expect(find.text('Lori Massage Parlour'), findsWidgets);
  });
}
