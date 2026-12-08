import 'package:flutter/foundation.dart';

import '../../../core/state/view_state.dart';
import '../models/example_item.dart';
import '../repositories/example_repository.dart';

class ExampleViewModel extends ChangeNotifier {
  ExampleViewModel(this.repository);
  final ExampleRepository repository;
  ViewState state = ViewState.initial;
  List<ExampleItem> items = const [];
  bool _disposed = false;

  Future<void> load() async {
    state = ViewState.loading;
    notifyListeners();
    try {
      final result = await repository.load();
      if (_disposed) return;
      items = List.unmodifiable(result);
      state = items.isEmpty ? ViewState.empty : ViewState.success;
    } catch (_) {
      if (_disposed) return;
      state = ViewState.error;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
