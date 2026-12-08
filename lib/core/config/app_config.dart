import 'environment.dart';

class AppConfig {
  const AppConfig({
    this.environment = Environment.development,
    this.baseUrl = '',
  });
  final Environment environment;
  final String baseUrl;
}
