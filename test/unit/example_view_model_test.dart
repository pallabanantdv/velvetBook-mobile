import 'package:flutter_test/flutter_test.dart';
import 'package:velvet/core/state/view_state.dart';
import 'package:velvet/features/example/repositories/example_repository.dart';
import 'package:velvet/features/example/viewmodels/example_view_model.dart';

void main() {
  test('loads local items through repository', () async {
    final model = ExampleViewModel(MockExampleRepository());
    expect(model.state, ViewState.initial);
    await model.load();
    expect(model.state, ViewState.success);
    expect(model.items.single.label, 'Local example');
    model.dispose();
  });
}
