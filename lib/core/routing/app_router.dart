import "package:flutter/material.dart";

import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/widgets/unknown_route_screen.dart";
import "package:gharsa/features/on_boarding/screens/auth_entry_screen.dart";
import "package:gharsa/features/on_boarding/screens/on_boarding_screen.dart";
import "package:gharsa/features/splash/screens/splash_screen.dart";

class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      /// Splash Screen
      case Routes.splashScreen:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      /// Onboarding Screen
      case Routes.onboardingScreen:
        return MaterialPageRoute(builder: (_) => const OnBoardingScreen());

      /// Auth Entry Screen
      case Routes.authEntryScreen:
        return MaterialPageRoute(builder: (_) => const AuthEntryScreen());

      /// Unknown Route Screen
      case Routes.unknownRouteScreen:
      default:
        return MaterialPageRoute(builder: (_) => const UnknownRouteScreen());
    }
  }
}
