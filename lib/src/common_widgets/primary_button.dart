import 'package:flutter/material.dart';
import 'package:veru/src/constants/app_colors.dart';
import 'package:veru/src/constants/app_sizes.dart';

/// Filled teal action button, 56 px tall (`docs/DESIGN.md`).
class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
    this.isSizedFullWidth = true,
    this.height = Sizes.buttonHeight,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool isSizedFullWidth;
  final double height;

  @override
  Widget build(BuildContext context) {
    final onColor = foregroundColor ?? Colors.white;

    return SizedBox(
      height: height,
      width: isSizedFullWidth ? double.infinity : null,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColor.primary,
          foregroundColor: onColor,
          disabledBackgroundColor: AppColor.disabled,
          disabledForegroundColor: AppColor.onDisabled,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Sizes.radiusButton),
          ),
        ).copyWith(
          overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
            if (states.contains(WidgetState.pressed)) {
              return AppColor.primaryDark;
            }
            return null;
          }),
        ),
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? SizedBox(
                height: Sizes.p24,
                width: Sizes.p24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: onColor,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20),
                    gapW10,
                  ],
                  Flexible(
                    child: Text(text, textAlign: TextAlign.center),
                  ),
                ],
              ),
      ),
    );
  }
}
