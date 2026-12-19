/// Keys for non-sensitive settings in `shared_preferences`.
///
/// Receiving accounts never live here — they go in `flutter_secure_storage`
/// (rule 5 in `CLAUDE.md`).
class SharedPreferencesKeys {
  SharedPreferencesKeys._();

  /// True once the seller has saved at least one receiving account.
  static const onboardingCompleted = 'onboarding_completed';

  /// Id of the account queries default to.
  static const defaultAccountId = 'default_account_id';
}
