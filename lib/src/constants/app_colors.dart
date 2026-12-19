import 'package:flutter/material.dart';

/// Veru's palette, taken from `docs/DESIGN.md`.
///
/// Deliberately NOT the Gobierno de Mexico palette (guinda / dorado / verde):
/// Veru is an independent app and must not look like an official one
/// (see rule 6 in `CLAUDE.md`).
class AppColor {
  AppColor._();

  // ── Text ────────────────────────────────────────────────────────────────────
  static const ink = Color(0xFF0E1B24); // main text
  static const textSecondary = Color(0xFF3E4C56); // body text
  static const textMuted = Color(0xFF55636D); // captions, labels

  // ── Surfaces ────────────────────────────────────────────────────────────────
  static const background = Color(0xFFF7F8F6); // screen background
  static const surface = Color(0xFFFFFFFF); // cards, inputs
  static const border = Color(0xFFDDE3E6); // card borders
  static const inputBorder = Color(0xFFC9D2D7); // input borders

  // ── Brand ───────────────────────────────────────────────────────────────────
  static const primary = Color(0xFF0F5C6E); // primary buttons, links, focus
  static const primaryDark = Color(0xFF0A4251); // pressed / hover
  static const primaryTint = Color(0xFFE6F1F3); // info callouts, badges
  static const onPrimaryMuted = Color(0xFFCDE4E9); // captions on a primary card
  static const accent = Color(0xFFF2B441); // the big "Escanear" tile
  static const onAccentMuted = Color(0xFF3A2A05); // captions on the accent tile

  // ── Status: confirmed ───────────────────────────────────────────────────────
  static const success = Color(0xFF1E7A46);
  static const successBg = Color(0xFFE3F3EA);
  static const successTitle = Color(0xFF134D2D);

  // ── Status: in process / notices ────────────────────────────────────────────
  static const warning = Color(0xFFB26A00);
  static const warningBg = Color(0xFFFFF6E3);
  static const warningBorder = Color(0xFFF2D38C);
  static const warningText = Color(0xFF5C3A00);

  // ── Status: not found ───────────────────────────────────────────────────────
  static const danger = Color(0xFFB42318);
  static const dangerBg = Color(0xFFFDECEA);
  static const dangerBorder = Color(0xFFF4B4AD);
  static const dangerText = Color(0xFF7A1A12);

  // ── Status: same bank ───────────────────────────────────────────────────────
  static const info = Color(0xFF1F5FAD);
  static const infoBg = Color(0xFFE8F0FA);
  static const infoBorder = Color(0xFFB6CCEA);
  static const infoText = Color(0xFF173F70);

  // ── Scanner (dark camera screen) ────────────────────────────────────────────
  static const scannerBg = Color(0xFF0B1419);
  static const scannerPanel = Color(0xFF17232A);

  // ── Disabled ────────────────────────────────────────────────────────────────
  static const disabled = Color(0xFFD4D4D4);
  static const onDisabled = Color(0xFFBABABA);
}

const appColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: AppColor.primary,
  onPrimary: Colors.white,
  primaryContainer: AppColor.primaryTint,
  onPrimaryContainer: AppColor.primaryDark,
  secondary: AppColor.accent,
  onSecondary: AppColor.ink,
  secondaryContainer: AppColor.accent,
  onSecondaryContainer: AppColor.onAccentMuted,
  tertiary: AppColor.info,
  onTertiary: Colors.white,
  tertiaryContainer: AppColor.infoBg,
  onTertiaryContainer: AppColor.infoText,
  error: AppColor.danger,
  onError: Colors.white,
  errorContainer: AppColor.dangerBg,
  onErrorContainer: AppColor.dangerText,
  surface: AppColor.surface,
  onSurface: AppColor.ink,
  surfaceContainerLowest: AppColor.surface,
  surfaceContainerLow: AppColor.background,
  surfaceContainer: AppColor.background,
  onSurfaceVariant: AppColor.textSecondary,
  outline: AppColor.inputBorder,
  outlineVariant: AppColor.border,
  surfaceTint: AppColor.primary,
);
