import "package:dio/dio.dart";
import "package:flutter_secure_storage/flutter_secure_storage.dart";
import "package:get_it/get_it.dart";
import "package:internet_connection_checker_plus/internet_connection_checker_plus.dart";
import "package:shared_preferences/shared_preferences.dart";

import "package:gharsa/core/helpers/shared_reference_helpers/session_helper.dart";
import "package:gharsa/core/networking/connectivity/connectivity_cubit.dart";
import "package:gharsa/core/networking/remote/dio_factory.dart";
import "package:gharsa/core/networking/remote/network_info.dart";
import "package:gharsa/features/best_seller/data/data_sources/best_seller_remote_data_source.dart";
import "package:gharsa/features/best_seller/data/repositories/best_seller_repository_impl.dart";
import "package:gharsa/features/best_seller/domain/repositories/best_seller_repository.dart";
import "package:gharsa/features/best_seller/domain/use_cases/get_best_seller_products_use_case.dart";
import "package:gharsa/features/best_seller/presentation/cubit/best_seller_cubit.dart";
import "package:gharsa/features/cart/data/data_sources/cart_local_data_source.dart";
import "package:gharsa/features/cart/data/repositories/cart_repository_impl.dart";
import "package:gharsa/features/cart/domain/repositories/cart_repository.dart";
import "package:gharsa/features/cart/domain/use_cases/get_cart_items_use_case.dart";
import "package:gharsa/features/cart/domain/use_cases/save_cart_items_use_case.dart";
import "package:gharsa/features/cart/presentation/cubit/cart_cubit.dart";
import "package:gharsa/features/categories/data/data_sources/categories_remote_data_source.dart";
import "package:gharsa/features/categories/data/repositories/categories_repository_impl.dart";
import "package:gharsa/features/categories/domain/repositories/categories_repository.dart";
import "package:gharsa/features/categories/domain/use_cases/get_all_categories_use_case.dart";
import "package:gharsa/features/categories/domain/use_cases/get_category_products_use_case.dart";
import "package:gharsa/features/categories/presentation/cubit/categories_cubit.dart";
import "package:gharsa/features/categories/presentation/cubit/category_products_cubit.dart";
import "package:gharsa/features/favorites/data/data_sources/favorites_local_data_source.dart";
import "package:gharsa/features/favorites/data/repositories/favorites_repository_impl.dart";
import "package:gharsa/features/favorites/domain/repositories/favorites_repository.dart";
import "package:gharsa/features/favorites/domain/use_cases/get_favorites_use_case.dart";
import "package:gharsa/features/favorites/domain/use_cases/toggle_favorite_use_case.dart";
import "package:gharsa/features/favorites/presentation/cubit/favorites_cubit.dart";
import "package:gharsa/features/home/data/data_sources/home_remote_data_source.dart";
import "package:gharsa/features/home/data/repositories/home_repository_impl.dart";
import "package:gharsa/features/home/domain/repositories/home_repository.dart";
import "package:gharsa/features/home/domain/use_cases/get_categories_use_case.dart";
import "package:gharsa/features/home/domain/use_cases/get_home_products_use_case.dart";
import "package:gharsa/features/home/presentation/cubit/home_cubit.dart";
import "package:gharsa/features/login/data/data_sources/login_remote_data_source.dart";
import "package:gharsa/features/login/data/repositories/login_repository_impl.dart";
import "package:gharsa/features/login/domain/repositories/login_repository.dart";
import "package:gharsa/features/login/domain/use_cases/login_use_case.dart";
import "package:gharsa/features/login/presentation/cubit/login_cubit.dart";
import "package:gharsa/features/product_details/data/data_sources/product_details_remote_data_source.dart";
import "package:gharsa/features/product_details/data/repositories/product_details_repository_impl.dart";
import "package:gharsa/features/product_details/domain/repositories/product_details_repository.dart";
import "package:gharsa/features/product_details/domain/use_cases/get_product_details_use_case.dart";
import "package:gharsa/features/product_details/presentation/cubit/product_details_cubit.dart";
import "package:gharsa/features/root/cubit/root_cubit.dart";
import "package:gharsa/features/search/data/data_sources/search_remote_data_source.dart";
import "package:gharsa/features/search/data/repositories/search_repository_impl.dart";
import "package:gharsa/features/search/domain/repositories/search_repository.dart";
import "package:gharsa/features/search/domain/use_cases/search_products_use_case.dart";
import "package:gharsa/features/search/presentation/cubit/search_cubit.dart";
import "package:gharsa/features/signup/data/data_sources/sign_up_remote_data_source.dart";
import "package:gharsa/features/signup/data/repositories/sign_up_repository_impl.dart";
import "package:gharsa/features/signup/domain/repositories/sign_up_repository.dart";
import "package:gharsa/features/signup/domain/use_cases/sign_up_use_case.dart";
import "package:gharsa/features/signup/presentation/cubit/sign_up_cubit.dart";

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // Core Services
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);
  SessionHelper.initProfileImage();

  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );

  // Networking
  final dio = await DioFactory.getDio();
  getIt.registerSingleton<Dio>(dio);

  getIt.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(InternetConnection()),
  );
  getIt.registerLazySingleton<ConnectivityCubit>(
    () => ConnectivityCubit(getIt<NetworkInfo>()),
  );

  // Data Sources
  getIt.registerLazySingleton<LoginRemoteDataSource>(
    () => LoginRemoteDataSourceImpl(getIt<Dio>()),
  );
  getIt.registerLazySingleton<SignUpRemoteDataSource>(
    () => SignUpRemoteDataSourceImpl(getIt<Dio>()),
  );
  getIt.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(getIt<Dio>()),
  );
  getIt.registerLazySingleton<BestSellerRemoteDataSource>(
    () => BestSellerRemoteDataSourceImpl(getIt<Dio>()),
  );
  getIt.registerLazySingleton<CategoriesRemoteDataSource>(
    () => CategoriesRemoteDataSourceImpl(getIt<Dio>()),
  );
  getIt.registerLazySingleton<SearchRemoteDataSource>(
    () => SearchRemoteDataSourceImpl(getIt<Dio>()),
  );
  getIt.registerLazySingleton<ProductDetailsRemoteDataSource>(
    () => ProductDetailsRemoteDataSourceImpl(getIt<Dio>()),
  );
  getIt.registerLazySingleton<FavoritesLocalDataSource>(
    () => const FavoritesLocalDataSourceImpl(),
  );
  getIt.registerLazySingleton<CartLocalDataSource>(
    () => const CartLocalDataSourceImpl(),
  );

  // Repositories
  getIt.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImpl(getIt<LoginRemoteDataSource>()),
  );
  getIt.registerLazySingleton<SignUpRepository>(
    () => SignUpRepositoryImpl(getIt<SignUpRemoteDataSource>()),
  );
  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(getIt<HomeRemoteDataSource>()),
  );
  getIt.registerLazySingleton<BestSellerRepository>(
    () => BestSellerRepositoryImpl(getIt<BestSellerRemoteDataSource>()),
  );
  getIt.registerLazySingleton<CategoriesRepository>(
    () => CategoriesRepositoryImpl(getIt<CategoriesRemoteDataSource>()),
  );
  getIt.registerLazySingleton<SearchRepository>(
    () => SearchRepositoryImpl(getIt<SearchRemoteDataSource>()),
  );
  getIt.registerLazySingleton<ProductDetailsRepository>(
    () => ProductDetailsRepositoryImpl(getIt<ProductDetailsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<FavoritesRepository>(
    () => FavoritesRepositoryImpl(getIt<FavoritesLocalDataSource>()),
  );
  getIt.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(getIt<CartLocalDataSource>()),
  );

  // Use Cases
  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(getIt<LoginRepository>()),
  );
  getIt.registerLazySingleton<SignUpUseCase>(
    () => SignUpUseCase(getIt<SignUpRepository>()),
  );
  getIt.registerLazySingleton<GetCategoriesUseCase>(
    () => GetCategoriesUseCase(getIt<HomeRepository>()),
  );
  getIt.registerLazySingleton<GetHomeProductsUseCase>(
    () => GetHomeProductsUseCase(getIt<HomeRepository>()),
  );
  getIt.registerLazySingleton<GetBestSellerProductsUseCase>(
    () => GetBestSellerProductsUseCase(getIt<BestSellerRepository>()),
  );
  getIt.registerLazySingleton<GetAllCategoriesUseCase>(
    () => GetAllCategoriesUseCase(getIt<CategoriesRepository>()),
  );
  getIt.registerLazySingleton<GetCategoryProductsUseCase>(
    () => GetCategoryProductsUseCase(getIt<CategoriesRepository>()),
  );
  getIt.registerLazySingleton<SearchProductsUseCase>(
    () => SearchProductsUseCase(getIt<SearchRepository>()),
  );
  getIt.registerLazySingleton<GetProductDetailsUseCase>(
    () => GetProductDetailsUseCase(getIt<ProductDetailsRepository>()),
  );
  getIt.registerLazySingleton<GetFavoritesUseCase>(
    () => GetFavoritesUseCase(getIt<FavoritesRepository>()),
  );
  getIt.registerLazySingleton<ToggleFavoriteUseCase>(
    () => ToggleFavoriteUseCase(getIt<FavoritesRepository>()),
  );
  getIt.registerLazySingleton<GetCartItemsUseCase>(
    () => GetCartItemsUseCase(getIt<CartRepository>()),
  );
  getIt.registerLazySingleton<SaveCartItemsUseCase>(
    () => SaveCartItemsUseCase(getIt<CartRepository>()),
  );

  // Cubits
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt<LoginUseCase>()));
  getIt.registerFactory<SignUpCubit>(() => SignUpCubit(getIt<SignUpUseCase>()));
  getIt.registerFactory<RootCubit>(RootCubit.new);
  getIt.registerFactory<HomeCubit>(
    () => HomeCubit(
      getIt<GetCategoriesUseCase>(),
      getIt<GetHomeProductsUseCase>(),
    ),
  );
  getIt.registerFactory<BestSellerCubit>(
    () => BestSellerCubit(getIt<GetBestSellerProductsUseCase>()),
  );
  getIt.registerFactory<CategoriesCubit>(
    () => CategoriesCubit(getIt<GetAllCategoriesUseCase>()),
  );
  getIt.registerFactory<CategoryProductsCubit>(
    () => CategoryProductsCubit(getIt<GetCategoryProductsUseCase>()),
  );
  getIt.registerFactory<SearchCubit>(
    () => SearchCubit(getIt<SearchProductsUseCase>()),
  );
  getIt.registerFactory<ProductDetailsCubit>(
    () => ProductDetailsCubit(getIt<GetProductDetailsUseCase>()),
  );
  getIt.registerLazySingleton<FavoritesCubit>(
    () => FavoritesCubit(
      getIt<GetFavoritesUseCase>(),
      getIt<ToggleFavoriteUseCase>(),
    ),
  );
  getIt.registerLazySingleton<CartCubit>(
    () =>
        CartCubit(getIt<GetCartItemsUseCase>(), getIt<SaveCartItemsUseCase>()),
  );
}
