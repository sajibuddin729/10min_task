import 'package:flutter/material.dart';

import '../gen/colors.gen.dart';
import '../gen/fonts.gen.dart';

/// Semantic colours for light & dark mode. Every value comes from [AppColors]
/// (generated from assets/colors/colors.xml by flutter_gen).
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.primary,
    required this.primaryTint,
    required this.background,
    required this.surface,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.danger,
    required this.dangerTint,
    required this.brand,
    required this.snackbarBg,
    required this.snackbarAction,
    required this.skeletonBase,
    required this.skeletonHighlight,
  });

  final Color primary;
  final Color primaryTint;
  final Color background;
  final Color surface;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color danger;
  final Color dangerTint;
  final Color brand;
  final Color snackbarBg;
  final Color snackbarAction;
  final Color skeletonBase;
  final Color skeletonHighlight;

  static const light = AppPalette(
    primary: AppColors.c0891B2,
    primaryTint: AppColors.cE6F6FA,
    background: AppColors.cF7FAFB,
    surface: AppColors.cFFFFFF,
    border: AppColors.cE3E8EB,
    textPrimary: AppColors.c0F2530,
    textSecondary: AppColors.c5B6B75,
    textMuted: AppColors.c94A3AB,
    danger: AppColors.cE5484D,
    dangerTint: AppColors.cFDECEC,
    brand: AppColors.cEB2026,
    snackbarBg: AppColors.c0F2530,
    snackbarAction: AppColors.cF59E0B,
    skeletonBase: AppColors.cE2E8F0,
    skeletonHighlight: AppColors.cF1F5F9,
  );

  static const dark = AppPalette(
    primary: AppColors.c22D3EE,
    primaryTint: AppColors.c0E3A47,
    background: AppColors.c0B1A21,
    surface: AppColors.c12252E,
    border: AppColors.c1B3340,
    textPrimary: AppColors.cE6EEF1,
    textSecondary: AppColors.c8FA3AD,
    textMuted: AppColors.c5F7480,
    danger: AppColors.cE5484D,
    dangerTint: AppColors.c3A1D22,
    brand: AppColors.cEB2026,
    snackbarBg: AppColors.cE6EEF1,
    snackbarAction: AppColors.cB4123A,
    skeletonBase: AppColors.c1E3A47,
    skeletonHighlight: AppColors.c27495A,
  );

  @override
  AppPalette copyWith({
    Color? primary,
    Color? primaryTint,
    Color? background,
    Color? surface,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? danger,
    Color? dangerTint,
    Color? brand,
    Color? snackbarBg,
    Color? snackbarAction,
    Color? skeletonBase,
    Color? skeletonHighlight,
  }) {
    return AppPalette(
      primary: primary ?? this.primary,
      primaryTint: primaryTint ?? this.primaryTint,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      danger: danger ?? this.danger,
      dangerTint: dangerTint ?? this.dangerTint,
      brand: brand ?? this.brand,
      snackbarBg: snackbarBg ?? this.snackbarBg,
      snackbarAction: snackbarAction ?? this.snackbarAction,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      primary: Color.lerp(primary, other.primary, t)!,
      primaryTint: Color.lerp(primaryTint, other.primaryTint, t)!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerTint: Color.lerp(dangerTint, other.dangerTint, t)!,
      brand: Color.lerp(brand, other.brand, t)!,
      snackbarBg: Color.lerp(snackbarBg, other.snackbarBg, t)!,
      snackbarAction: Color.lerp(snackbarAction, other.snackbarAction, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
    );
  }
}

extension AppPaletteX on BuildContext {
  AppPalette get palette => Theme.of(this).extension<AppPalette>()!;
}

final class CustomTheme {
  CustomTheme._();

  static ThemeData get light => _build(Brightness.light, AppPalette.light);
  static ThemeData get dark => _build(Brightness.dark, AppPalette.dark);

  static ThemeData _build(Brightness brightness, AppPalette p) {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.allPrimaryColor,
          brightness: brightness,
        ).copyWith(
          primary: p.primary,
          surface: p.surface,
          error: p.danger,
          onSurface: p.textPrimary,
        );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      fontFamily: FontFamily.poppins,
      fontFamilyFallback: const [FontFamily.hindSiliguri, 'Arial'],
      scaffoldBackgroundColor: p.background,
      appBarTheme: AppBarTheme(
        backgroundColor: p.background,
        foregroundColor: p.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      dividerColor: p.border,
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.snackbarBg,
        actionTextColor: p.snackbarAction,
        behavior: SnackBarBehavior.floating,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: p.primary),
      extensions: [p],
    );
  }
}
