import 'package:lucidex_mobile/core/constants/app_constant.dart';
import 'package:lucidex_mobile/core/cubit/loading/app_loading_cubit.dart';
import 'package:lucidex_mobile/core/network/auth_interceptor.dart';
import 'package:lucidex_mobile/data/datasources/local/issuer_local_data_source.dart';
import 'package:lucidex_mobile/data/datasources/remote/issuer_remote_data_source.dart';
import 'package:lucidex_mobile/data/repositories/issuer_repository_impl.dart';
import 'package:lucidex_mobile/data/services/issuer_service.dart';
import 'package:lucidex_mobile/domain/repositories/issuer_repository.dart';
import 'package:lucidex_mobile/domain/usecase/issuer/register_issuer_usecase.dart';
import 'package:lucidex_mobile/presentation/issuer_registration/cubit/issuer_registration_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> init() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton(() => sharedPreferences);

  getIt.registerLazySingleton<Dio>(() {
    final dio = Dio(
      BaseOptions(
        baseUrl: AppConstant.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 120),
      ),
    );
    dio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true, error: true),
    );
    dio.interceptors.add(AuthInterceptor());
    return dio;
  });

  // Services
  getIt.registerLazySingleton<IssuerService>(
    () => IssuerService(getIt<Dio>()),
  );

  // Local Data Source
  getIt.registerLazySingleton<IssuerLocalDataSource>(
    () => IssuerLocalDataSource(getIt<SharedPreferences>()),
  );

  // Remote Data Source
  getIt.registerLazySingleton<IssuerRemoteDataSource>(
    () => IssuerRemoteDataSource(
      getIt<IssuerService>(),
      useMock: true,
    ),
  );

  // Repositories
  getIt.registerLazySingleton<IssuerRepository>(
    () => IssuerRepositoryImpl(
      remoteDataSource: getIt<IssuerRemoteDataSource>(),
      localDataSource: getIt<IssuerLocalDataSource>(),
    ),
  );

  // Use Cases
  getIt.registerLazySingleton<RegisterIssuerUsecase>(
    () => RegisterIssuerUsecase(repository: getIt<IssuerRepository>()),
  );

  // Cubits
  getIt.registerFactory(
    () => IssuerRegistrationCubit(
      registerIssuerUsecase: getIt<RegisterIssuerUsecase>(),
    ),
  );
  getIt.registerFactory(() => AppLoadingCubit());
}
