/// Everything Veru knows about Banxico's public CEP portal.
///
/// Validated manually on Dec 17, 2026 — see `docs/HANDOFF.md` section 2.
/// Banxico has no official API and the form can change, so every URL and field
/// name is kept here: this file is the seam where remote config plugs in later.
class Banxico {
  Banxico._();

  /// Portal a seller can open themselves.
  static const portalUrl = 'https://www.banxico.org.mx/cep/';

  /// Base URL for the client. Keep the trailing slash: paths are relative.
  static const baseUrl = 'https://www.banxico.org.mx/cep/';

  /// POST, `application/x-www-form-urlencoded`. Answers with a ~4 KB HTML
  /// fragment in roughly 100–350 ms.
  static const validatePath = 'valida.do';

  /// Captcha image, tied to the session cookie. Append `?b_capt=<n>`.
  static const captchaImagePath = 'stickyImg';

  /// Institution list per date: `instituciones.do?fecha=DD-MM-YYYY`.
  /// Bundled fallback: `assets/banks_mx_spei.json`.
  static const institutionsPath = 'instituciones.do';

  /// Asset holding the institution codes retrieved on 2026-12-17.
  static const bundledBanksAsset = 'assets/banks_mx_spei.json';

  // ── Form field names for valida.do ──────────────────────────────────────────
  static const fieldCriterionType = 'tipoCriterio';
  static const fieldDate = 'fecha'; // DD-MM-YYYY
  static const fieldCriterion = 'criterio'; // clave de rastreo
  static const fieldSender = 'emisor'; // sending bank code
  static const fieldReceiver = 'receptor'; // receiving bank code
  static const fieldAccount = 'cuenta'; // CLABE / card / phone
  static const fieldReceiverIsBank = 'receptorParticipante';
  static const fieldAmount = 'monto';
  static const fieldCaptcha = 'captcha';
  static const fieldQueryType = 'tipoConsulta';

  // ── Fixed field values ──────────────────────────────────────────────────────
  /// `T` = search by clave de rastreo.
  static const criterionTypeTrackingKey = 'T';

  /// `R` = search by numero de referencia.
  static const criterionTypeReference = 'R';

  /// "Pago a Banco" unchecked.
  static const receiverIsBankNo = '0';

  /// `0` = query the status (`1` would download the CEP document).
  static const queryTypeStatus = '0';

  /// What the page sends until Banxico asks for a real captcha.
  static const captchaPlaceholder = 'c';

  /// Minimum gap between queries from this device. Conservative on purpose:
  /// around 5 quick queries start requiring the image captcha, and a few more
  /// trigger a hard block that cleared in about 30 minutes.
  ///
  /// Never retry in a loop and never rotate sessions or IPs
  /// (rule 2 in `CLAUDE.md`).
  static const minQueryGap = Duration(seconds: 15);
}
