import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:veru/src/constants/shared_preferences_keys.dart';

part 'onboarding_service.g.dart';

/// Whether the seller can use the app yet.
///
/// Veru has no login. The only gate is that saving at least one receiving
/// account is required before any verification, because every CEP query must
/// carry the seller's own account — otherwise Banxico reports "Liquidado"
/// without validating the beneficiary, which a scammer can exploit
/// (rule 1 in `CLAUDE.md`).
enum OnboardingStatus {
  /// No receiving account saved yet: only Bienvenida and Agregar cuenta.
  needsAccount,

  /// At least one account saved: the whole app is reachable.
  ready,
}

class OnboardingService {
  final BehaviorSubject<OnboardingStatus> _statusSubject =
      BehaviorSubject<OnboardingStatus>.seeded(OnboardingStatus.needsAccount);

  Stream<OnboardingStatus> get statusStream => _statusSubject.stream;

  OnboardingStatus get currentStatus => _statusSubject.value;

  bool get isReady => currentStatus == OnboardingStatus.ready;

  /// Read the saved status before the first frame.
  ///
  /// TODO(build-order step 3): replace the flag with a real lookup against
  /// `flutter_secure_storage` — the status should follow whether an account
  /// actually exists, not a separate boolean. The router contract stays the
  /// same.
  Future<void> loadStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final completed =
        prefs.getBool(SharedPreferencesKeys.onboardingCompleted) ?? false;
    _statusSubject.add(
      completed ? OnboardingStatus.ready : OnboardingStatus.needsAccount,
    );
  }

  /// Called once the seller saves their first receiving account.
  Future<void> markAccountSaved() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(SharedPreferencesKeys.onboardingCompleted, true);
    _statusSubject.add(OnboardingStatus.ready);
  }

  /// Called when the last account is removed, or from "Borrar todos mis datos".
  Future<void> reset() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(SharedPreferencesKeys.onboardingCompleted);
    _statusSubject.add(OnboardingStatus.needsAccount);
  }

  void dispose() => _statusSubject.close();
}

@Riverpod(keepAlive: true)
OnboardingService onboardingService(Ref ref) {
  final service = OnboardingService();
  ref.onDispose(service.dispose);
  return service;
}
