import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:veru/src/common_widgets/pending_section.dart';
import 'package:veru/src/common_widgets/primary_button.dart';
import 'package:veru/src/common_widgets/screen_scaffold.dart';
import 'package:veru/src/constants/app_colors.dart';
import 'package:veru/src/constants/app_sizes.dart';
import 'package:veru/src/constants/app_strings.dart';
import 'package:veru/src/routing/app_router.dart';

/// Screen 3 — Inicio.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ScreenScaffold(
      scrollable: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppStrings.appName, style: text.titleLarge),
              IconButton(
                onPressed: () => context.pushNamed(AppRoute.settings.name),
                icon: const Icon(Icons.settings_outlined),
                tooltip: 'Ajustes',
              ),
            ],
          ),
          gapH20,
          PrimaryButton(
            text: 'Verificando pagos a... (Cambiar)',
            onPressed: () => context.pushNamed(AppRoute.accounts.name),
          ),
          gapH14,
          PrimaryButton(
            text: 'Escanear comprobante',
            backgroundColor: AppColor.accent,
            foregroundColor: AppColor.ink,
            onPressed: () => context.pushNamed(AppRoute.scanner.name),
          ),
          gapH14,
          PrimaryButton(
            text: 'Capturar manualmente',
            onPressed: () => context.pushNamed(AppRoute.review.name),
          ),
          gapH20,
          Text(AppStrings.interbankOnlyNotice, style: text.bodySmall),
          gapH20,
          const PendingSection(
            note: 'Tarjeta teal con la cuenta predeterminada, tile acento de '
                '220 px y nota en tarjeta blanca '
                '(docs/design/source/Home.dc.html).',
          ),
        ],
      ),
    );
  }
}
