import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../features/example/repositories/example_repository.dart';
import '../../features/example/viewmodels/example_view_model.dart';
import '../../features/example/views/example_view.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/site/views/site_screens.dart';
import '../../features/site/views/detail_screens.dart';
import '../../shared/widgets/component_showcase.dart';
import '../../shared/widgets/site_navigation.dart';
import 'route_names.dart';
import 'route_paths.dart';

abstract final class AppRouter {
  static final router = GoRouter(
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => Scaffold(
          body: Stack(
            children: [
              Positioned.fill(child: shell),
              Align(
                alignment: Alignment.bottomCenter,
                child: CustomBottomNavBar(navigationShell: shell),
              ),
            ],
          ),
        ),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.home,
                name: RouteNames.home,
                builder: (_, _) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/deals', builder: (_, _) => const DealsScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/service-category/barber',
                builder: (_, _) => const NegotiationScreen(),
              ),
              GoRoute(
                path: '/specificexpertmessage/e1',
                builder: (_, _) => const ExpertMessageScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/mybooking',
                builder: (_, _) => const BookingsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/specificorganizationbook/store-1',
                builder: (_, _) => const OrganizationScreen(),
              ),
              GoRoute(
                path: '/extendedspecificorganization/store-1',
                builder: (_, _) => const OrganizationDetailScreen(),
              ),
              GoRoute(
                path: '/specificservice/m1',
                builder: (_, _) => const ServiceDetailScreen(),
              ),
              GoRoute(
                path: '/specificexpert/e1',
                builder: (_, _) => const ExpertDetailScreen(),
              ),
              GoRoute(
                path: '/booking',
                builder: (_, _) => const BookingScreen(),
              ),
            ],
          ),
        ],
      ),
      if (kDebugMode)
        GoRoute(
          path: RoutePaths.example,
          name: RouteNames.example,
          builder: (context, _) => ChangeNotifierProvider(
            create: (_) =>
                ExampleViewModel(context.read<ExampleRepository>())..load(),
            child: const ExampleView(),
          ),
        ),
      if (kDebugMode)
        GoRoute(
          path: RoutePaths.showcase,
          name: RouteNames.showcase,
          builder: (_, _) => const ComponentShowcase(),
        ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Page not found')),
      body: Center(
        child: TextButton(
          onPressed: () => context.go(RoutePaths.home),
          child: const Text('Home'),
        ),
      ),
    ),
  );
}
