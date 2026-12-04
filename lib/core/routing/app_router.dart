import "package:flutter/material.dart";

import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/widgets/unknown_route_screen.dart";
import "package:gharsa/features/splash/presentation/screens/splash_screen.dart";

class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      /// Splash Screen
      case Routes.splashScreen:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      /// Unknown Route Screen
      case Routes.unknownRouteScreen:
      default:
        return MaterialPageRoute(builder: (_) => const UnknownRouteScreen());
    }
  }
}
