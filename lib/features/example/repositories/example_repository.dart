import '../models/example_item.dart';

abstract interface class ExampleRepository {
  Future<List<ExampleItem>> load();
}

class MockExampleRepository implements ExampleRepository {
  @override
  Future<List<ExampleItem>> load() async => const [
    ExampleItem('Local example'),
  ];
}
