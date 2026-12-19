import 'package:flutter/material.dart';
import 'package:veru/src/constants/app_colors.dart';
import 'package:veru/src/constants/app_strings.dart';

/// "App independiente. No es una app oficial de Banxico ni del Gobierno de
/// Mexico." Required on Bienvenida and Ajustes (rule 6 in `CLAUDE.md`).
class DisclaimerText extends StatelessWidget {
  const DisclaimerText({super.key, this.textAlign = TextAlign.center});

  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      AppStrings.independenceDisclaimer,
      textAlign: textAlign,
      style: Theme.of(context)
          .textTheme
          .labelSmall
          ?.copyWith(color: AppColor.textMuted),
    );
  }
}
