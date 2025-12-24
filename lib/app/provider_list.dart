import 'exports.dart';

class ProviderList {
  static List<SingleChildWidget> get providers {
    return [
      ChangeNotifierProvider(
        create: (context) => getIt<SplashScreenProvider>(),
      ),
      ChangeNotifierProvider(
        create: (context) => getIt<UsersListScreenProvider>(),
      ),
      ChangeNotifierProvider(
        create: (context) => getIt<UserDetailsScreenProvider>(),
      ),
      ChangeNotifierProvider(
        create: (context) => getIt<ThemeProvider>(),
      ),
    ];
  }
}
