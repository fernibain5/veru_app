import 'package:flutter/material.dart';
import 'package:veru/src/constants/app_colors.dart';
import 'package:veru/src/constants/app_sizes.dart';

/// Font families declared in `pubspec.yaml`.
class AppFonts {
  AppFonts._();

  /// Headings: Space Grotesk 500 / 700.
  static const heading = 'SpaceGrotesk';

  /// Body and UI: Inter 400 / 500 / 600 / 700.
  static const body = 'Inter';
}

/// Light theme built from `docs/DESIGN.md`. Veru ships light only for the MVP.
final ThemeData veruTheme = () {
  const base = TextStyle(color: AppColor.ink, fontFamily: AppFonts.body);

  final textTheme = TextTheme(
    // Space Grotesk — screen titles 24–28, hero 34, amount 40.
    displayLarge: base.copyWith(
      fontFamily: AppFonts.heading,
      fontSize: 40,
      fontWeight: FontWeight.w700,
      height: 1.1,
    ),
    displayMedium: base.copyWith(
      fontFamily: AppFonts.heading,
      fontSize: 34,
      fontWeight: FontWeight.w700,
      height: 1.15,
    ),
    headlineLarge: base.copyWith(
      fontFamily: AppFonts.heading,
      fontSize: 28,
      fontWeight: FontWeight.w700,
      height: 1.2,
    ),
    headlineMedium: base.copyWith(
      fontFamily: AppFonts.heading,
      fontSize: 24,
      fontWeight: FontWeight.w700,
      height: 1.25,
    ),
    titleLarge: base.copyWith(
      fontFamily: AppFonts.heading,
      fontSize: 22,
      fontWeight: FontWeight.w700,
    ),
    // Inter — body 15–17, labels 13–14, captions 12.
    titleMedium: base.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
    titleSmall: base.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
    bodyLarge: base.copyWith(fontSize: 17, height: 1.45),
    bodyMedium: base.copyWith(
      fontSize: 15,
      height: 1.45,
      color: AppColor.textSecondary,
    ),
    bodySmall: base.copyWith(
      fontSize: 13,
      height: 1.45,
      color: AppColor.textSecondary,
    ),
    labelLarge: base.copyWith(fontSize: 14, fontWeight: FontWeight.w600),
    labelMedium: base.copyWith(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: AppColor.textMuted,
    ),
    labelSmall: base.copyWith(
      fontSize: 12,
      height: 1.4,
      color: AppColor.textMuted,
    ),
  );

  OutlineInputBorder inputBorder(Color color, double width) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(Sizes.radiusInput),
        borderSide: BorderSide(color: color, width: width),
      );

  return ThemeData(
    useMaterial3: true,
    colorScheme: appColorScheme,
    scaffoldBackgroundColor: AppColor.background,
    fontFamily: AppFonts.body,
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColor.background,
      surfaceTintColor: Colors.transparent,
      foregroundColor: AppColor.ink,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: textTheme.headlineMedium,
    ),
    cardTheme: CardThemeData(
      color: AppColor.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Sizes.radiusCard),
        side: const BorderSide(color: AppColor.border),
      ),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColor.border,
      thickness: 1,
      space: 1,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColor.surface,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: Sizes.p16,
        vertical: Sizes.p16,
      ),
      border: inputBorder(AppColor.inputBorder, 1),
      enabledBorder: inputBorder(AppColor.inputBorder, 1),
      focusedBorder: inputBorder(AppColor.primary, 2),
      errorBorder: inputBorder(AppColor.danger, 1),
      focusedErrorBorder: inputBorder(AppColor.danger, 2),
      labelStyle: textTheme.labelMedium,
      hintStyle: textTheme.bodyMedium?.copyWith(color: AppColor.textMuted),
      helperStyle: textTheme.labelSmall,
      errorStyle: textTheme.labelSmall?.copyWith(color: AppColor.danger),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.primary,
        foregroundColor: Colors.white,
        disabledBackgroundColor: AppColor.disabled,
        disabledForegroundColor: AppColor.onDisabled,
        minimumSize: const Size.fromHeight(Sizes.buttonHeight),
        elevation: 0,
        textStyle: textTheme.titleSmall,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Sizes.radiusButton),
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColor.surface,
        foregroundColor: AppColor.ink,
        minimumSize: const Size.fromHeight(Sizes.buttonHeight),
        side: const BorderSide(color: AppColor.inputBorder),
        textStyle: textTheme.titleSmall,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Sizes.radiusButton),
        ),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColor.primary,
        textStyle: textTheme.labelLarge,
        minimumSize: const Size(Sizes.minTouchTarget, Sizes.minTouchTarget),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColor.surface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(Sizes.radiusTile),
        ),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColor.ink,
      contentTextStyle: textTheme.bodyMedium?.copyWith(color: Colors.white),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Sizes.radiusInput),
      ),
    ),
    iconTheme: const IconThemeData(color: AppColor.ink, size: 22),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColor.primary,
    ),
  );
}();
