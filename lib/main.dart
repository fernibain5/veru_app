import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:veru/src/app_bootstrap.dart';
import 'package:veru/src/features/onboarding/application/onboarding_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final container = ProviderContainer();

  // Know whether a receiving account exists before the first frame, so the
  // router does not flash Inicio on the way to Bienvenida.
  final onboardingService = container.read(onboardingServiceProvider);
  try {
    await onboardingService.loadStatus();
  } catch (e) {
    debugPrint('Error loading onboarding status: $e');
  }

  final root = AppBootstrap().createRootWidget(container: container);
  runApp(root);
}
