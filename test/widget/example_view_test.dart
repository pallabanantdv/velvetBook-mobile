import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:velvet/features/example/repositories/example_repository.dart';
import 'package:velvet/features/example/viewmodels/example_view_model.dart';
import 'package:velvet/features/example/views/example_view.dart';

void main() {
  testWidgets('example displays repository data', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider(
          create: (_) => ExampleViewModel(MockExampleRepository())..load(),
          child: const ExampleView(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Local example'), findsOneWidget);
  });
}
