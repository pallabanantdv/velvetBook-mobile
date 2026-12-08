import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/state/view_state.dart';
import '../viewmodels/example_view_model.dart';

class ExampleView extends StatelessWidget {
  const ExampleView({super.key});
  @override
  Widget build(BuildContext context) {
    final model = context.watch<ExampleViewModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('Architecture example')),
      body: Center(
        child: switch (model.state) {
          ViewState.initial ||
          ViewState.loading => const CircularProgressIndicator(),
          ViewState.empty => const Text('No items'),
          ViewState.error => const Text('Unable to load items'),
          ViewState.success => Text(model.items.first.label),
        },
      ),
    );
  }
}
