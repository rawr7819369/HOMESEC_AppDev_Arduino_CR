import 'package:go_router/go_router.dart';

import '../../app/main_shell.dart';
import '../../features/auth/login/login_screen.dart';
import '../../features/auth/signup/signup_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/welcome/welcome_screen.dart';
import '../../services/mock_session.dart';

class AppRoutes {
  const AppRoutes._();

  static const splash = 'splash';
  static const welcome = 'welcome';
  static const login = 'login';
  static const signup = 'signup';
  static const app = 'app';
}

GoRouter buildAppRouter() {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: AppRoutes.splash,
        builder: (context, state) {
          return SplashScreen(
            onFinished: () => context.goNamed(AppRoutes.welcome),
          );
        },
      ),
      GoRoute(
        path: '/welcome',
        name: AppRoutes.welcome,
        builder: (context, state) {
          return WelcomeScreen(
            onGetStarted: () => context.goNamed(AppRoutes.signup),
            onSignIn: () => context.goNamed(AppRoutes.login),
          );
        },
      ),
      GoRoute(
        path: '/login',
        name: AppRoutes.login,
        builder: (context, state) {
          return LoginScreen(
            onSignedIn: () => context.goNamed(AppRoutes.app),
            onGoToSignUp: () => context.goNamed(AppRoutes.signup),
          );
        },
      ),
      GoRoute(
        path: '/signup',
        name: AppRoutes.signup,
        builder: (context, state) {
          return SignUpScreen(
            onCreatedAccount: () => context.goNamed(AppRoutes.app),
            onGoToSignIn: () => context.goNamed(AppRoutes.login),
          );
        },
      ),
      GoRoute(
        path: '/app',
        name: AppRoutes.app,
        builder: (context, state) => const MainShell(),
      ),
    ],
    redirect: (context, state) {
      final loggedIn = MockSession.isLoggedIn;
      final goingToApp = state.matchedLocation == '/app';
      final goingToAuth = state.matchedLocation == '/login' ||
          state.matchedLocation == '/signup';

      if (!loggedIn && goingToApp) return '/welcome';
      if (loggedIn && goingToAuth) return '/app';
      return null;
    },
  );
}

