import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:velvet/core/theme/app_theme.dart';
import 'package:velvet/features/example/repositories/example_repository.dart';
import 'package:velvet/features/example/viewmodels/example_view_model.dart';
import 'package:velvet/features/example/views/example_view.dart';
import 'package:velvet/features/home/screens/home_screen.dart';
import 'package:velvet/shared/widgets/component_showcase.dart';

void main() {
  testWidgets('Home handles keyboard inset and exposes filter semantics', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 568);
    tester.view.viewInsets = const FakeViewPadding(bottom: 250);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewInsets);
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const HomeScreen()),
    );
    await tester.pumpAndSettle();
    expect(find.byTooltip('Open filters'), findsOneWidget);
    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();
    expect(tester.testTextInput.isVisible, isTrue);
    expect(tester.takeException(), isNull);
    semantics.dispose();
  });
  const sizes = [
    Size(320, 568),
    Size(360, 800),
    Size(390, 844),
    Size(412, 915),
    Size(430, 932),
    Size(768, 1024),
  ];
  testWidgets('Home landscape layout scrolls', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(568, 320);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.light, home: const HomeScreen()),
    );
    await tester.pumpAndSettle();
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
  for (final size in sizes) {
    for (final scale in [1.0, 1.5]) {
      testWidgets('Home $size text scale $scale', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: MediaQuery(
              data: MediaQueryData(
                size: size,
                textScaler: TextScaler.linear(scale),
                padding: const EdgeInsets.only(top: 24, bottom: 16),
              ),
              child: const HomeScreen(),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: 'initial layout');
        expect(find.text('Trending Nearby'), findsOneWidget);
        await tester.tap(find.byTooltip('Open filters'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: 'filter sheet');
        expect(find.text('Filters'), findsOneWidget);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
    for (final screen in ['showcase', 'example']) {
      testWidgets('$screen $size', (tester) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.light,
            home: screen == 'showcase'
                ? const ComponentShowcase()
                : ChangeNotifierProvider(
                    create: (_) =>
                        ExampleViewModel(MockExampleRepository())..load(),
                    child: const ExampleView(),
                  ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
