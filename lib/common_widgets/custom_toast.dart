import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_constants.dart';
import '../constants/custome_theme.dart';
import '../constants/text_font_style.dart';

/// Friendly floating snackbar with an optional action (Retry / Undo).
final class CustomToast {
  CustomToast._();

  static void show(
    BuildContext context, {
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final palette = context.palette;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: palette.snackbarBg,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.all(AppSpacing.lg.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md.r),
          ),
          duration: const Duration(seconds: 4),
          content: Text(
            message,
            style: TextFontStyle.textStyle14cFFFFFFPoppins500.copyWith(
              color: palette.background,
            ),
          ),
          action: actionLabel == null
              ? null
              : SnackBarAction(
                  label: actionLabel,
                  textColor: palette.snackbarAction,
                  onPressed: onAction ?? () {},
                ),
        ),
      );
  }
}
