import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:veru/src/common_widgets/pending_section.dart';
import 'package:veru/src/common_widgets/primary_button.dart';
import 'package:veru/src/common_widgets/screen_scaffold.dart';
import 'package:veru/src/common_widgets/secondary_button.dart';
import 'package:veru/src/constants/app_sizes.dart';
import 'package:veru/src/routing/app_router.dart';

/// Screens 6 and 6b — Resultado.
class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ScreenScaffold(
      scrollable: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Resultado', style: text.headlineMedium),
          gapH20,
          const PendingSection(
            note: 'Hero por estado: Pago confirmado (verde), En proceso '
                '(ambar), No encontrado (rojo) y Mismo banco (azul), mas los '
                'detalles del pago (docs/design/source/Result.dc.html y '
                'ResultStates.dc.html). Nunca mostrar el check verde sin que '
                'Banxico haya validado la cuenta beneficiaria.',
          ),
          gapH24,
          PrimaryButton(
            text: 'Verificar otro pago',
            onPressed: () => context.goNamed(AppRoute.review.name),
          ),
          gapH12,
          SecondaryButton(
            text: 'Volver al inicio',
            onPressed: () => context.goNamed(AppRoute.home.name),
          ),
        ],
      ),
    );
  }
}
