import 'exports.dart';

final getIt = GetIt.instance;

class AppDependencies {
  static Future<void> init() async {
    _network();
    _dataSources();
    _repositories();
    _useCases();
    _providers();
  }

  static void _network() {
    final dio = Dio(
      BaseOptions(
        baseUrl: Configurations.baseUrl,
        connectTimeout: Configurations.connectionTimeOut,
        sendTimeout: Configurations.sendTimeOut,
        receiveTimeout: Configurations.receiveTimeOut,
      ),
    );

    dio.interceptors.add(CoreInterceptor());
    dio.interceptors.add(LoggerInterceptor());
    dio.interceptors.add(
      RetryInterceptor(
        dio: dio,
        retries: 3,
        retryDelays: const [
          Duration(seconds: 1),
          Duration(seconds: 2),
          Duration(seconds: 3),
        ],
      ),
    );

    getIt.registerLazySingleton(() => dio);
    getIt.registerLazySingleton<ErrorMapper>(() => ErrorMapperImpl());
    getIt.registerLazySingleton(() => NetworkExecutor(
          dio: getIt<Dio>(),
          errorMapper: getIt<ErrorMapper>(),
        ));
  }

  static void _dataSources() {
    getIt.registerLazySingleton(() => UsersRemoteDataSource(
          networkExecutor: getIt<NetworkExecutor>(),
        ));
  }

  static void _repositories() {
    getIt.registerLazySingleton<UsersRepository>(() => UsersRepositoryImpl(
          remoteDataSource: getIt<UsersRemoteDataSource>(),
        ));
  }

  static void _useCases() {
    getIt.registerLazySingleton(() => NavigateToUsersListUsecase());
    getIt.registerLazySingleton(() => GetUsersUsecase(
          repository: getIt<UsersRepository>(),
        ));
  }

  static void _providers() {
    getIt.registerLazySingleton(
      () => SplashScreenProvider(
        navigateToUsersListUseCase: getIt<NavigateToUsersListUsecase>(),
      ),
    );
    getIt.registerLazySingleton(() => UsersListScreenProvider(
          getUsersUsecase: getIt<GetUsersUsecase>(),
        ));
    getIt.registerLazySingleton(() => UserDetailsScreenProvider());
    getIt.registerLazySingleton(() => ThemeProvider());
  }

  static void reset() {
    getIt.reset();
  }
}
