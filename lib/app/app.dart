import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import 'app_providers.dart';
import 'router/app_router.dart';

class VelvetApp extends StatelessWidget {
  const VelvetApp({super.key});
  @override
  Widget build(BuildContext context) => AppProviders(
    child: MaterialApp.router(
      title: 'VelvetBook',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: AppRouter.router,
    ),
  );
}
