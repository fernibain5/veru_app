import 'package:cookie_jar/cookie_jar.dart';
import 'package:dio/dio.dart';
import 'package:dio_cookie_manager/dio_cookie_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:veru/src/constants/banxico_constants.dart';

part 'dio_client.g.dart';

/// HTTP client for Banxico's CEP portal.
///
/// Notes that shape this configuration (`docs/HANDOFF.md` section 2):
/// - `valida.do` answers with an HTML fragment, not JSON, so responses are
///   kept as plain text and parsed by `CepClient`.
/// - The captcha image (`stickyImg`) is tied to the session cookie, so the
///   query and the image must share one cookie jar.
/// - Error statuses still carry a readable body, so every status is accepted
///   and classified by the parser rather than thrown.
/// - No `Authorization` header: Veru has no backend and no accounts
///   (rule 5 in `CLAUDE.md`).
@Riverpod(keepAlive: true)
Dio dioClient(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: Banxico.baseUrl,
      contentType: Headers.formUrlEncodedContentType,
      responseType: ResponseType.plain,
      headers: const {'X-Requested-With': 'XMLHttpRequest'},
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
    ),
  );

  dio.options.validateStatus = (_) => true;

  // In-memory jar: the session lasts as long as the app does, and nothing
  // about a lookup is written to disk.
  final cookieJar = CookieJar();
  dio.interceptors.add(CookieManager(cookieJar));

  ref.onDispose(() {
    dio.close();
    cookieJar.deleteAll();
  });

  return dio;
}
