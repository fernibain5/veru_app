import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:veru/src/common_widgets/disclaimer_text.dart';
import 'package:veru/src/common_widgets/pending_section.dart';
import 'package:veru/src/common_widgets/primary_button.dart';
import 'package:veru/src/common_widgets/screen_scaffold.dart';
import 'package:veru/src/constants/app_sizes.dart';
import 'package:veru/src/constants/app_strings.dart';
import 'package:veru/src/routing/app_router.dart';

/// Screen 1 — Bienvenida.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ScreenScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Spacer(),
          Text(AppStrings.appName, style: text.titleLarge),
          gapH16,
          Text(
            'Ya te pagaron? Confirmalo con Banxico.',
            style: text.displayMedium,
          ),
          gapH24,
          const PendingSection(
            note: 'Beneficios, ilustracion y copy final de Bienvenida '
                '(docs/design/source/Main.dc.html).',
          ),
          const Spacer(),
          PrimaryButton(
            text: 'Empezar',
            onPressed: () => context.goNamed(AppRoute.addAccount.name),
          ),
          gapH16,
          const DisclaimerText(),
        ],
      ),
    );
  }
}
