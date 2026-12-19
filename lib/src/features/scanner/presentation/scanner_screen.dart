import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:veru/src/common_widgets/pending_section.dart';
import 'package:veru/src/common_widgets/secondary_button.dart';
import 'package:veru/src/common_widgets/screen_scaffold.dart';
import 'package:veru/src/constants/app_colors.dart';
import 'package:veru/src/routing/app_router.dart';

/// Screen 4 — Escaner.
class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ScreenScaffold(
      backgroundColor: AppColor.scannerBg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: context.backOrHome,
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                tooltip: 'Volver',
              ),
              Text(
                'Escanear comprobante',
                style: text.titleSmall?.copyWith(color: Colors.white),
              ),
            ],
          ),
          const Spacer(),
          const PendingSection(
            note: 'Vista de camara, marco de esquinas, chips de campos leidos, '
                'linterna y votacion de frames con ML Kit '
                '(docs/design/source/Scanner.dc.html). Se construye en el paso '
                '6 del build order.',
          ),
          const Spacer(),
          SecondaryButton(
            text: 'Capturar a mano',
            onPressed: () => context.pushNamed(AppRoute.review.name),
          ),
        ],
      ),
    );
  }
}
