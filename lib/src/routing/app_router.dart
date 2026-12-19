import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:veru/src/features/accounts/presentation/accounts_screen.dart';
import 'package:veru/src/features/accounts/presentation/add_account_screen.dart';
import 'package:veru/src/features/home/presentation/home_screen.dart';
import 'package:veru/src/features/onboarding/application/onboarding_service.dart';
import 'package:veru/src/features/onboarding/presentation/welcome_screen.dart';
import 'package:veru/src/features/scanner/presentation/scanner_screen.dart';
import 'package:veru/src/features/settings/presentation/settings_screen.dart';
import 'package:veru/src/features/verification/presentation/result_screen.dart';
import 'package:veru/src/features/verification/presentation/review_screen.dart';
import 'package:veru/src/routing/go_router_refresh_stream.dart';
import 'package:veru/src/routing/not_found_screen.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');

/// Every screen in `docs/DESIGN.md`. Screen 7 (Captcha) is a bottom sheet owned
/// by the verification feature, not a route.
enum AppRoute {
  welcome, // 1. Bienvenida
  addAccount, // 2. Agregar cuenta
  home, // 3. Inicio
  scanner, // 4. Escaner
  review, // 5. Revisar datos
  result, // 6 / 6b. Resultado
  accounts, // 8. Mis cuentas
  settings, // 9. Ajustes
}

class AppRoutePath {
  AppRoutePath._();

  static const welcome = '/welcome';
  static const addAccount = '/accounts/add';
  static const home = '/';
  static const scanner = '/scanner';
  static const review = '/review';
  static const result = '/result';
  static const accounts = '/accounts';
  static const settings = '/settings';

  /// Reachable before a receiving account exists.
  static const onboardingPaths = {welcome, addAccount};
}

final goRouterProvider = Provider<GoRouter>((ref) {
  final onboardingService = ref.watch(onboardingServiceProvider);

  return GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: AppRoutePath.home,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isReady = onboardingService.isReady;
      final path = state.uri.path;

      // No account yet: nothing but onboarding is usable, because every query
      // has to carry the seller's own account (rule 1 in `CLAUDE.md`).
      if (!isReady && !AppRoutePath.onboardingPaths.contains(path)) {
        return AppRoutePath.welcome;
      }
      // Account saved: there is nothing to come back to on Bienvenida.
      if (isReady && path == AppRoutePath.welcome) {
        return AppRoutePath.home;
      }
      return null;
    },
    refreshListenable: GoRouterRefreshStream(onboardingService.statusStream),
    routes: [
      GoRoute(
        path: AppRoutePath.home,
        name: AppRoute.home.name,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutePath.welcome,
        name: AppRoute.welcome.name,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutePath.accounts,
        name: AppRoute.accounts.name,
        builder: (context, state) => const AccountsScreen(),
      ),
      // Top-level, not nested under /accounts: during onboarding there is no
      // "Mis cuentas" screen to sit underneath it.
      GoRoute(
        path: AppRoutePath.addAccount,
        name: AppRoute.addAccount.name,
        builder: (context, state) => const AddAccountScreen(),
      ),
      GoRoute(
        path: AppRoutePath.scanner,
        name: AppRoute.scanner.name,
        builder: (context, state) => const ScannerScreen(),
      ),
      GoRoute(
        path: AppRoutePath.review,
        name: AppRoute.review.name,
        builder: (context, state) => const ReviewScreen(),
      ),
      GoRoute(
        path: AppRoutePath.result,
        name: AppRoute.result.name,
        builder: (context, state) => const ResultScreen(),
      ),
      GoRoute(
        path: AppRoutePath.settings,
        name: AppRoute.settings.name,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
    errorBuilder: (context, state) => const NotFoundScreen(),
  );
});

extension VeruNavigation on BuildContext {
  /// Pop if there is something to pop, otherwise go to Inicio.
  ///
  /// The router's [GoRouter.refreshListenable] rebuilds the stack from the
  /// current location whenever the onboarding status changes, which discards
  /// imperative pushes. A back button must not assume a stack exists.
  void backOrHome() {
    if (canPop()) {
      pop();
    } else {
      goNamed(AppRoute.home.name);
    }
  }
}
