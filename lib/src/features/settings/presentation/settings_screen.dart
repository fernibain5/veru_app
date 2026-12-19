import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:veru/src/common_widgets/disclaimer_text.dart';
import 'package:veru/src/common_widgets/pending_section.dart';
import 'package:veru/src/common_widgets/screen_scaffold.dart';
import 'package:veru/src/constants/app_sizes.dart';
import 'package:veru/src/routing/app_router.dart';

/// Screen 9 — Ajustes.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ScreenScaffold(
      scrollable: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: context.backOrHome,
                icon: const Icon(Icons.arrow_back),
                tooltip: 'Volver',
              ),
              Text('Ajustes', style: text.headlineMedium),
            ],
          ),
          gapH20,
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Mis cuentas'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.pushNamed(AppRoute.accounts.name),
          ),
          const Divider(),
          gapH20,
          const PendingSection(
            note: 'Como funciona, aviso de privacidad, enlace al portal CEP de '
                'Banxico, "Borrar todos mis datos" y version '
                '(docs/design/source/Settings.dc.html).',
          ),
          gapH24,
          const DisclaimerText(textAlign: TextAlign.start),
        ],
      ),
    );
  }
}
