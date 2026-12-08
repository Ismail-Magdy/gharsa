import "package:dio/dio.dart";
import "package:flutter_secure_storage/flutter_secure_storage.dart";
import "package:get_it/get_it.dart";
import "package:internet_connection_checker_plus/internet_connection_checker_plus.dart";
import "package:shared_preferences/shared_preferences.dart";

import "package:gharsa/core/networking/remote/dio_factory.dart";
import "package:gharsa/core/networking/remote/network_info.dart";
import "package:gharsa/features/login/data/data_sources/login_remote_data_source.dart";
import "package:gharsa/features/login/data/repositories/login_repository_impl.dart";
import "package:gharsa/features/login/domain/repositories/login_repository.dart";
import "package:gharsa/features/login/domain/use_cases/login_use_case.dart";
import "package:gharsa/features/login/presentation/cubit/login_cubit.dart";
import "package:gharsa/features/root/cubit/root_cubit.dart";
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

  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );

  // Networking
  final dio = await DioFactory.getDio();
  getIt.registerSingleton<Dio>(dio);

  getIt.registerLazySingleton<NetworkInfo>(
    () => NetworkInfoImpl(InternetConnection()),
  );

  // Data Sources
  getIt.registerLazySingleton<LoginRemoteDataSource>(
    () => LoginRemoteDataSourceImpl(getIt<Dio>()),
  );
  getIt.registerLazySingleton<SignUpRemoteDataSource>(
    () => SignUpRemoteDataSourceImpl(getIt<Dio>()),
  );

  // Repositories
  getIt.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImpl(getIt<LoginRemoteDataSource>()),
  );
  getIt.registerLazySingleton<SignUpRepository>(
    () => SignUpRepositoryImpl(getIt<SignUpRemoteDataSource>()),
  );

  // Use Cases
  getIt.registerLazySingleton<LoginUseCase>(
    () => LoginUseCase(getIt<LoginRepository>()),
  );
  getIt.registerLazySingleton<SignUpUseCase>(
    () => SignUpUseCase(getIt<SignUpRepository>()),
  );

  // Cubits
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt<LoginUseCase>()));
  getIt.registerFactory<SignUpCubit>(() => SignUpCubit(getIt<SignUpUseCase>()));
  getIt.registerFactory<RootCubit>(RootCubit.new);
}
