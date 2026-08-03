import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../pages/my_home_page.dart';
import 'app_routes.dart';

/// A class defining all the routes and configuration for [GoRouter] routing.
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.homePath,
    debugLogDiagnostics: true, // prints navigation path changes in development logs
    routes: [
      GoRoute(
        path: AppRoutes.homePath,
        name: AppRoutes.homeName,
        builder: (BuildContext context, GoRouterState state) {
          return const MyHomePage();
        },
      ),
    ],
  );
}
