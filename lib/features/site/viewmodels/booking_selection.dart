import 'package:flutter/foundation.dart';

import '../../../data/mock/site_data.dart';

class BookingSelection extends ChangeNotifier {
  final List<MockService> _items = [];
  List<MockService> get items => List.unmodifiable(_items);
  bool contains(MockService service) =>
      _items.any((item) => item.name == service.name);
  void toggle(MockService service) {
    if (contains(service)) {
      _items.removeWhere((item) => item.name == service.name);
    } else {
      _items.add(service);
    }
    notifyListeners();
  }
}
