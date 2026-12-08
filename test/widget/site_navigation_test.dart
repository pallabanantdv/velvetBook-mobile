import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:velvet/app/app.dart';
import 'package:velvet/shared/widgets/site_navigation.dart';

void main() {
  testWidgets('navigation stays usable on a narrow viewport', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const VelvetApp());
    await tester.pumpAndSettle();
    expect(find.byType(CustomBottomNavBar), findsOneWidget);
    await tester.tap(
      find.descendant(
        of: find.byType(CustomBottomNavBar),
        matching: find.text('Bookings'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Lomi Massage, Melbourne'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets('service selection is retained in the booking cart', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const VelvetApp());
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(CustomBottomNavBar),
        matching: find.text('Services'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Select Swedish Massage'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Next'),
      300,
      scrollable: find
          .descendant(
            of: find.byType(ListView).first,
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Your Cart'), findsOneWidget);
    expect(find.textContaining('Swedish Massage'), findsWidgets);
  });
  testWidgets('bottom navigation opens each website screen', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const VelvetApp());
    await tester.pumpAndSettle();
    for (final entry in {
      'Deals': 'Single Deals',
      'Messages': 'Barber Shops Near You',
      'Bookings': 'Lomi Massage, Melbourne',
      'Services': 'Your Cart',
      'Home': 'Trending Nearby',
    }.entries) {
      await tester.tap(
        find.descendant(
          of: find.byType(CustomBottomNavBar),
          matching: find.text(entry.key),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(entry.value), findsWidgets);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('switching tabs retains the deals search', (tester) async {
    await tester.pumpWidget(const VelvetApp());
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(CustomBottomNavBar),
        matching: find.text('Deals'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Deep Tissue');
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(CustomBottomNavBar),
        matching: find.text('Home'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(CustomBottomNavBar),
        matching: find.text('Deals'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Deep Tissue Massage'), findsOneWidget);
    expect(find.text("Men's Haircut"), findsNothing);
  });
}
