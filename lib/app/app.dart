import '/app/exports.dart';

class KLTaskApp extends StatefulWidget {
  const KLTaskApp({super.key});

  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  State<KLTaskApp> createState() => _KLTaskAppState();
}

class _KLTaskAppState extends State<KLTaskApp> {
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 640),
      builder: (context, child) {
        return MultiProvider(
          providers: ProviderList.providers,
          child: Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return MaterialApp.router(
                debugShowCheckedModeBanner: false,
                theme: AppThemes.lightTheme,
                darkTheme: AppThemes.darkTheme,
                themeMode: themeProvider.themeMode,
                routerDelegate: AppRoutes.router.routerDelegate,
                routeInformationParser: AppRoutes.router.routeInformationParser,
                routeInformationProvider: AppRoutes.router.routeInformationProvider,
              );
            },
          ),
        );
      },
    );
  }
}
