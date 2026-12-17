import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "package:gharsa/core/di/dependency_injection.dart";
import "package:gharsa/core/routing/routes.dart";
import "package:gharsa/core/widgets/unknown_route_screen.dart";
import "package:gharsa/features/about_us/presentation/screens/about_us_screen.dart";
import "package:gharsa/features/best_seller/presentation/cubit/best_seller_cubit.dart";
import "package:gharsa/features/best_seller/presentation/screens/best_seller_screen.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_cubit.dart";
import "package:gharsa/features/cart/presentation/screens/order_confirmed_screen.dart";
import "package:gharsa/features/categories/presentation/cubit/categories_cubit.dart";
import "package:gharsa/features/categories/presentation/cubit/category_products_cubit.dart";
import "package:gharsa/features/categories/presentation/screens/all_categories_screen.dart";
import "package:gharsa/features/categories/presentation/screens/category_products_screen.dart";
import "package:gharsa/features/favorites/presentation/cubit/favorites_cubit.dart";
import "package:gharsa/features/home/domain/entities/product_entity.dart";
import "package:gharsa/features/home/presentation/cubit/home_cubit.dart";
import "package:gharsa/features/login/presentation/cubit/login_cubit.dart";
import "package:gharsa/features/login/presentation/screens/login_screen.dart";
import "package:gharsa/features/notifications/presentation/screens/notifications_screen.dart";
import "package:gharsa/features/on_boarding/screens/auth_entry_screen.dart";
import "package:gharsa/features/on_boarding/screens/on_boarding_screen.dart";
import "package:gharsa/features/product_details/presentation/cubit/product_details_cubit.dart";
import "package:gharsa/features/product_details/presentation/screens/product_details_screen.dart";
import "package:gharsa/features/profile/presentation/screens/profile_screen.dart";
import "package:gharsa/features/root/cubit/root_cubit.dart";
import "package:gharsa/features/root/screens/root_screen.dart";
import "package:gharsa/features/search/presentation/cubit/search_cubit.dart";
import "package:gharsa/features/search/presentation/screens/search_screen.dart";
import "package:gharsa/features/signup/presentation/cubit/sign_up_cubit.dart";
import "package:gharsa/features/signup/presentation/screens/sign_up_screen.dart";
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

      /// Login Screen
      case Routes.loginScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<LoginCubit>(),
            child: const LoginScreen(),
          ),
        );

      /// Sign Up Screen
      case Routes.signupScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<SignUpCubit>(),
            child: const SignUpScreen(),
          ),
        );

      /// Root Screen
      case Routes.rootScreen:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<RootCubit>()),
              BlocProvider(create: (_) => getIt<HomeCubit>()..loadHomeData()),
              BlocProvider.value(
                value: getIt<FavoritesCubit>()..loadFavorites(),
              ),
              BlocProvider.value(value: getIt<CartCubit>()..loadCart()),
            ],
            child: const RootScreen(),
          ),
        );

      /// All Categories Screen
      case Routes.allCategoriesScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<CategoriesCubit>()..getCategories(),
            child: const AllCategoriesScreen(),
          ),
        );

      /// Category Products Screen
      case Routes.categoryProductsScreen:
        final args = settings.arguments;
        if (args is! CategoryProductsArgs) {
          return MaterialPageRoute(builder: (_) => const UnknownRouteScreen());
        }
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) =>
                    getIt<CategoryProductsCubit>()
                      ..getCategoryProducts(args.categoryId),
              ),
              BlocProvider.value(value: getIt<FavoritesCubit>()),
              BlocProvider.value(value: getIt<CartCubit>()),
            ],
            child: CategoryProductsScreen(args: args),
          ),
        );

      /// Best Seller Screen
      case Routes.bestSellerScreen:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) =>
                    getIt<BestSellerCubit>()..getBestSellerProducts(),
              ),
              BlocProvider.value(value: getIt<FavoritesCubit>()),
              BlocProvider.value(value: getIt<CartCubit>()),
            ],
            child: const BestSellerScreen(),
          ),
        );

      /// Notifications Screen
      case Routes.notificationsScreen:
        return MaterialPageRoute(builder: (_) => const NotificationsScreen());

      /// About Us Screen
      case Routes.aboutUsScreen:
        return MaterialPageRoute(builder: (_) => const AboutUsScreen());

      /// Profile Screen
      case Routes.profileScreen:
        return MaterialPageRoute(
          builder: (_) => const ProfileScreen(showBackButton: true),
        );

      /// Search Screen
      case Routes.searchScreen:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<SearchCubit>()),
              BlocProvider.value(value: getIt<FavoritesCubit>()),
              BlocProvider.value(value: getIt<CartCubit>()),
            ],
            child: const SearchScreen(),
          ),
        );

      /// Product Details Screen
      case Routes.productDetailsScreen:
        final args = settings.arguments;
        final int? productId = switch (args) {
          int id => id,
          ProductEntity(:final id) => id,
          _ => null,
        };
        if (productId == null) {
          return MaterialPageRoute(builder: (_) => const UnknownRouteScreen());
        }
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) =>
                    getIt<ProductDetailsCubit>()..getProductDetails(productId),
              ),
              BlocProvider.value(value: getIt<FavoritesCubit>()),
              BlocProvider.value(value: getIt<CartCubit>()),
            ],
            child: ProductDetailsScreen(productId: productId),
          ),
        );

      /// Order Confirmed Screen
      case Routes.orderConfirmedScreen:
        return MaterialPageRoute(builder: (_) => const OrderConfirmedScreen());

      /// Unknown Route Screen
      case Routes.unknownRouteScreen:
      default:
        return MaterialPageRoute(builder: (_) => const UnknownRouteScreen());
    }
  }
}
