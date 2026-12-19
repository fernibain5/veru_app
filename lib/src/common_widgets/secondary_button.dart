import 'package:flutter/material.dart';
import 'package:veru/src/constants/app_colors.dart';
import 'package:veru/src/constants/app_sizes.dart';

/// Outlined button on white — "Capturar manualmente", "Volver al inicio"
/// (screens 3 and 6 in `docs/DESIGN.md`).
class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.icon,
    this.isSizedFullWidth = true,
    this.height = Sizes.buttonHeight,
  });

  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isSizedFullWidth;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: isSizedFullWidth ? double.infinity : null,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColor.surface,
          foregroundColor: AppColor.ink,
          side: const BorderSide(color: AppColor.inputBorder),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Sizes.radiusButton),
          ),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20),
              gapW10,
            ],
            Flexible(child: Text(text, textAlign: TextAlign.center)),
          ],
        ),
      ),
    );
  }
}
