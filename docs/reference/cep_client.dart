// CEP (Banxico) client — first prototype for the SPEI transfer checker.
//
// Findings from probing https://www.banxico.org.mx/cep/ (Dec 17, 2026):
//   - Endpoint:  POST https://www.banxico.org.mx/cep/valida.do
//   - Body:      application/x-www-form-urlencoded
//   - Response:  an HTML fragment (~4 KB), answers in ~100–350 ms
//   - Captcha is hidden by default; the page sends captcha=c until Banxico
//     asks for one. After ~5 quick queries it starts requiring the image
//     captcha, and a few more trigger a hard "maximum queries" block.
//
// Design rules that follow from that:
//   - Run lookups on the user's own phone (each device has its own quota).
//   - Never retry in a loop. When a captcha is required, show it to the
//     user and let them type it (stickyImg endpoint), don't try to bypass it.
//   - Treat "not found" as "not found / check the data", never as "fake".
//   - DATE GOTCHA: BBVA's receipt said "18 diciembre" (and the clave contains
//     ...261218...), but Banxico only found it with fecha=17-12-2026 (the
//     real calendar day, CDMX time). Use the date the payment was made; if
//     not found, retry once with the adjacent day.
//   - ALWAYS send the seller's saved account. Without it Banxico still says
//     "Liquidado" but warns it couldn't validate the beneficiary account, so
//     a scammer could show a real transfer that went to someone else.

import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as html;

enum CepStatus {
  found, // "Liquidado" AND the beneficiary account matched
  foundAccountUnverified, // "Liquidado" but Banxico couldn't match the account:
  //                         the money may have gone to someone else. Never show ✅.
  inProcess, // "En proceso": SPEI has it but hasn't settled yet -> ⏳, re-check later
  notFound, // "Operación no encontrada"
  captchaRequired, // "La imagen de seguridad no fue ingresada correctamente"
  rateLimited, // "ha excedido el número máximo de consultas"
  invalidInput, // response contains meta:stats=ERR
  unknown, // anything else: log it, the page probably changed
}

class CepResult {
  final CepStatus status;
  final String message; // plain text Banxico returned
  CepResult(this.status, this.message);
  @override
  String toString() => '$status: $message';
}

class CepQuery {
  final DateTime date; // operation date
  final String trackingKey; // clave de rastreo (criterio)
  final String senderBank; // emisor code, e.g. '40012' (BBVA MEXICO)
  final String receiverBank; // receptor code, saved by the seller
  final String account; // CLABE / debit card / phone, saved by the seller
  final String amount; // e.g. '350.00'
  final bool searchByReference; // false = clave de rastreo (T), true = referencia (R)

  CepQuery({
    required this.date,
    required this.trackingKey,
    required this.senderBank,
    required this.receiverBank,
    required this.account,
    required this.amount,
    this.searchByReference = false,
  });

  String get _fecha =>
      '${date.day.toString().padLeft(2, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-${date.year}';

  Map<String, String> toForm({String captcha = 'c'}) => {
        'tipoCriterio': searchByReference ? 'R' : 'T',
        'fecha': _fecha,
        'criterio': trackingKey.trim(),
        'emisor': senderBank,
        'receptor': receiverBank,
        'cuenta': account.replaceAll(' ', ''),
        'receptorParticipante': '0', // "Pago a Banco" unchecked
        'monto': amount,
        'captcha': captcha,
        'tipoConsulta': '0', // 0 = consultar estado, 1 = descargar CEP
      };
}

class CepClient {
  static final _base = Uri.parse('https://www.banxico.org.mx/cep/');
  final http.Client _http;
  DateTime? _lastQuery;

  /// Minimum gap between queries from this device. Conservative on purpose.
  final Duration minGap;

  CepClient({http.Client? client, this.minGap = const Duration(seconds: 15)})
      : _http = client ?? http.Client();

  /// URL of the captcha image to show the user when [CepStatus.captchaRequired].
  /// Must be loaded with the same session cookies as the query.
  Uri captchaImageUrl() => _base.resolve(
      'stickyImg?b_capt=${DateTime.now().millisecondsSinceEpoch % 1000}');

  Future<CepResult> check(CepQuery q, {String captcha = 'c'}) async {
    final now = DateTime.now();
    if (_lastQuery != null && now.difference(_lastQuery!) < minGap) {
      return CepResult(CepStatus.rateLimited,
          'Espera unos segundos antes de verificar otra transferencia.');
    }
    _lastQuery = now;

    final res = await _http.post(
      _base.resolve('valida.do'),
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8',
        'X-Requested-With': 'XMLHttpRequest',
      },
      body: q.toForm(captcha: captcha),
    );
    return parse(res.body);
  }

  /// Kept separate so it can be unit-tested with saved responses.
  static CepResult parse(String body) {
    if (body.contains('meta:stats=ERR')) {
      return CepResult(CepStatus.invalidInput, 'Datos incompletos o inválidos.');
    }
    final doc = html.parse(body);
    doc.querySelectorAll('script,style').forEach((e) => e.remove());
    final text =
        (doc.body?.text ?? '').replaceAll(RegExp(r'\s+'), ' ').trim();
    final t = text.toLowerCase();

    if (t.contains('operación no encontrada')) {
      return CepResult(CepStatus.notFound, text);
    }
    if (t.contains('imagen de seguridad')) {
      return CepResult(CepStatus.captchaRequired, text);
    }
    if (t.contains('excedido el número máximo')) {
      return CepResult(CepStatus.rateLimited, text);
    }
    // Confirmed with a real BBVA -> Nu transfer (Dec 17, 2026):
    // "Con la información proporcionada se identificó el siguiente pago: ...
    //  Estado del pago en Banxico Liquidado ..."
    if (t.contains('se identificó el siguiente pago')) {
      final unverifiedAccount =
          t.contains('no se pudo validar la cuenta beneficiaria');
      if (t.contains('estado del pago en banxicoliquidado') ||
          t.contains('estado del pago en banxico liquidado')) {
        return CepResult(
            unverifiedAccount ? CepStatus.foundAccountUnverified : CepStatus.found,
            text);
      }
      if (t.contains('en proceso')) {
        return CepResult(CepStatus.inProcess, text);
      }
    }
    return CepResult(CepStatus.unknown, text);
  }
}
