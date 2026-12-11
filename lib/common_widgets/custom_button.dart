import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_constants.dart';
import '../constants/custome_theme.dart';
import '../constants/text_font_style.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.width,
    this.compact = false,
  });

  final String text;
  final VoidCallback? onPressed;
  final double? width;

  /// Small pill button (e.g. Retry in the error state).
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return SizedBox(
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: palette.primary,
          foregroundColor: palette.surface,
          disabledBackgroundColor: palette.border,
          elevation: 0,
          padding: EdgeInsets.symmetric(
            horizontal: (compact ? AppSpacing.xl : AppSpacing.xxl).w,
            vertical: (compact ? AppSpacing.sm : AppSpacing.md).h,
          ),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.padded,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.pill.r),
          ),
        ),
        child: Text(
          text,
          style: TextFontStyle.textStyle14cFFFFFFPoppins600.copyWith(
            color: palette.surface,
          ),
        ),
      ),
    );
  }
}
