import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:veru/src/common_widgets/pending_section.dart';
import 'package:veru/src/common_widgets/primary_button.dart';
import 'package:veru/src/common_widgets/screen_scaffold.dart';
import 'package:veru/src/constants/app_sizes.dart';
import 'package:veru/src/routing/app_router.dart';

/// Screen 8 — Mis cuentas.
class AccountsScreen extends StatelessWidget {
  const AccountsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ScreenScaffold(
      scrollable: true,
      bottom: PrimaryButton(
        text: 'Agregar cuenta',
        onPressed: () => context.pushNamed(AppRoute.addAccount.name),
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
              Text('Mis cuentas', style: text.headlineMedium),
            ],
          ),
          gapH20,
          const PendingSection(
            note: 'Lista de cuentas con insignia del banco, apodo, cuenta '
                'enmascarada y etiqueta de predeterminada '
                '(docs/design/source/Accounts.dc.html). Llega con el '
                'almacenamiento seguro en el paso 3 del build order.',
          ),
        ],
      ),
    );
  }
}
