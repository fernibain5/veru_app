import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:veru/src/constants/banxico_constants.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('bundled Banxico institution list', () {
    test('loads and holds the 97 institutions retrieved on 2026-12-17',
        () async {
      final raw = await rootBundle.loadString(Banxico.bundledBanksAsset);
      final json = jsonDecode(raw) as Map<String, dynamic>;
      final banks = json['banks'] as Map<String, dynamic>;

      expect(banks, hasLength(97));
      // Spot-check the codes the handoff used in real tests.
      expect(banks['40012'], 'BBVA MEXICO');
      expect(banks['40638'], 'NUBANK');
    });

    test('every code maps to a non-empty name', () async {
      final raw = await rootBundle.loadString(Banxico.bundledBanksAsset);
      final json = jsonDecode(raw) as Map<String, dynamic>;
      final banks = json['banks'] as Map<String, dynamic>;

      for (final entry in banks.entries) {
        expect(entry.key, matches(RegExp(r'^\d{4,5}$')));
        expect(entry.value, isA<String>());
        expect((entry.value as String).trim(), isNotEmpty);
      }
    });
  });
}
