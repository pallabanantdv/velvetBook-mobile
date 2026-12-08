import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../core/config/app_config.dart';
import '../core/network/dio_client.dart';
import '../features/example/repositories/example_repository.dart';
import '../features/site/viewmodels/booking_selection.dart';

class AppProviders extends StatelessWidget {
  const AppProviders({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => MultiProvider(
    providers: [
      Provider<AppConfig>(create: (_) => const AppConfig()),
      Provider<DioClient>(
        create: (context) => DioClient(context.read<AppConfig>()),
      ),
      Provider<ExampleRepository>(create: (_) => MockExampleRepository()),
      ChangeNotifierProvider(create: (_) => BookingSelection()),
    ],
    child: child,
  );
}
