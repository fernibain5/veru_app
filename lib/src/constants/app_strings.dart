/// Strings shared by more than one screen. Per-screen copy lives in the screen
/// file and comes from `docs/design/source/*.dc.html`.
class AppStrings {
  AppStrings._();

  static const appName = 'Veru';
  static const appTagline = 'Verifica transferencias';

  /// Must appear on Bienvenida and Ajustes (rule 6 in `CLAUDE.md`).
  static const independenceDisclaimer =
      'App independiente. No es una app oficial de Banxico ni del Gobierno de '
      'Mexico.';

  /// Shown wherever a same-bank transfer is possible.
  static const interbankOnlyNotice =
      'Solo verifica transferencias entre bancos distintos. Si te pagan desde '
      'tu mismo banco, revisa tu app bancaria.';

  /// Never say "falso" — "not found" is not proof of a fake receipt
  /// (rule 4 in `CLAUDE.md`).
  static const notFoundTitle = 'No encontrado, revisa los datos';
}
