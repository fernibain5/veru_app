import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:veru/src/features/accounts/presentation/accounts_screen.dart';
import 'package:veru/src/features/home/presentation/home_screen.dart';
import 'package:veru/src/features/onboarding/application/onboarding_service.dart';
import 'package:veru/src/features/onboarding/presentation/welcome_screen.dart';
import 'package:veru/src/routing/app_router.dart';
import 'package:veru/src/routing/not_found_screen.dart';

void main() {
  late ProviderContainer container;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    container = ProviderContainer();
  });

  tearDown(() => container.dispose());

  Future<void> pumpRouter(WidgetTester tester, String location) async {
    final router = container.read(goRouterProvider);
    router.go(location);
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();
  }

  group('with no receiving account saved', () {
    testWidgets('Inicio redirects to Bienvenida', (tester) async {
      await pumpRouter(tester, AppRoutePath.home);
      expect(find.byType(WelcomeScreen), findsOneWidget);
      expect(find.byType(HomeScreen), findsNothing);
    });

    testWidgets('Mis cuentas redirects to Bienvenida', (tester) async {
      await pumpRouter(tester, AppRoutePath.accounts);
      expect(find.byType(WelcomeScreen), findsOneWidget);
    });

    testWidgets('Agregar cuenta stays reachable', (tester) async {
      await pumpRouter(tester, AppRoutePath.addAccount);
      expect(find.byType(WelcomeScreen), findsNothing);
      expect(find.text('Guardar cuenta'), findsOneWidget);
    });
  });

  group('with an account saved', () {
    setUp(() async {
      await container.read(onboardingServiceProvider).markAccountSaved();
    });

    testWidgets('Inicio is shown', (tester) async {
      await pumpRouter(tester, AppRoutePath.home);
      expect(find.byType(HomeScreen), findsOneWidget);
    });

    testWidgets('Bienvenida redirects to Inicio', (tester) async {
      await pumpRouter(tester, AppRoutePath.welcome);
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(find.byType(WelcomeScreen), findsNothing);
    });

    testWidgets('Mis cuentas is reachable', (tester) async {
      await pumpRouter(tester, AppRoutePath.accounts);
      expect(find.byType(AccountsScreen), findsOneWidget);
    });

    testWidgets('an unknown path shows the 404 screen', (tester) async {
      await pumpRouter(tester, '/nope');
      expect(find.byType(NotFoundScreen), findsOneWidget);
    });
  });
}
