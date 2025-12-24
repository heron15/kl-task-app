
import '/app/exports.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    navigatorKey: KLTaskApp.navigatorKey,
    errorBuilder: (context, state) => const ErrorScreen(),
    routes: [
      GoRoute(
        path: '/',
        name: SplashScreen.routeName,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const SplashScreen(),
          transitionsBuilder: PageTransitions.fade,
        ),
      ),
      GoRoute(
        path: '/user-list',
        name: UsersListScreen.routeName,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const UsersListScreen(),
          transitionDuration: const Duration(milliseconds: 600),
          transitionsBuilder: PageTransitions.scaleFromCenter,
        ),
      ),
      GoRoute(
        path: '/user-details',
        name: UserDetailsScreen.routeName,
        builder: (context, state) => const UserDetailsScreen(),
      ),
      
    ],
  );

  static void removePreviousPageAndGo(BuildContext context, String path) {
    while (context.canPop() == true) {
      context.pop();
    }
    context.pushReplacementNamed(path);
  }
}
