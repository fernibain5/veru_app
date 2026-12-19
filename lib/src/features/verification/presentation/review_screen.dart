import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:veru/src/common_widgets/pending_section.dart';
import 'package:veru/src/common_widgets/primary_button.dart';
import 'package:veru/src/common_widgets/screen_scaffold.dart';
import 'package:veru/src/constants/app_sizes.dart';
import 'package:veru/src/constants/app_strings.dart';
import 'package:veru/src/routing/app_router.dart';

/// Screen 5 — Revisar datos.
class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ScreenScaffold(
      scrollable: true,
      bottom: PrimaryButton(
        text: 'Verificar con Banxico',
        onPressed: () => context.pushNamed(AppRoute.result.name),
      ),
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
              Text('Revisar datos', style: text.headlineMedium),
            ],
          ),
          gapH20,
          const PendingSection(
            note: 'Campos editables (clave de rastreo, fecha, monto, banco que '
                'envia), tarjeta de cuenta receptora con "Cambiar", aviso de '
                'fecha distinta y deteccion de mismo banco antes de consultar '
                '(docs/design/source/Review.dc.html). La consulta real llega '
                'con CepClient en el paso 2 del build order.',
          ),
          gapH16,
          Text(AppStrings.interbankOnlyNotice, style: text.bodySmall),
        ],
      ),
    );
  }
}
