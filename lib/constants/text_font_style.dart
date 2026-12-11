import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../gen/colors.gen.dart';
import '../gen/fonts.gen.dart';

/// Naming: `textStyle<size>c<HEX colour>Poppins<weight>`.
/// Uses Poppins first with Hind Siliguri + Arial fallback so English & numbers
/// render in Poppins while Bangla script renders crisply in Hind Siliguri.
final class TextFontStyle {
  TextFontStyle._();

  static const _font = FontFamily.poppins;
  static const _fallback = <String>[FontFamily.hindSiliguri, 'Arial'];

  static TextStyle _style(double size, Color color, FontWeight weight) =>
      TextStyle(
        fontFamily: _font,
        fontFamilyFallback: _fallback,
        color: color,
        fontSize: size.sp,
        fontWeight: weight,
        height: 1.38,
      );

  // Headlines
  static final textStyle28cFFFFFFPoppins700 = _style(
    28,
    AppColors.cFFFFFF,
    FontWeight.w700,
  );
  static final textStyle24c0F2530Poppins700 = _style(
    24,
    AppColors.c0F2530,
    FontWeight.w700,
  );
  static final textStyle18c0F2530Poppins700 = _style(
    18,
    AppColors.c0F2530,
    FontWeight.w700,
  );
  static final textStyle16c0F2530Poppins600 = _style(
    16,
    AppColors.c0F2530,
    FontWeight.w600,
  );

  // Notice card
  static final textStyle15c0F2530Poppins700 = _style(
    15,
    AppColors.c0F2530,
    FontWeight.w700,
  );
  static final textStyle15c94A3ABPoppins500 = _style(
    15,
    AppColors.c94A3AB,
    FontWeight.w500,
  );
  static final textStyle14c0F2530Poppins400 = _style(
    14,
    AppColors.c0F2530,
    FontWeight.w400,
  );
  static final textStyle13c0891B2Poppins700 = _style(
    13,
    AppColors.c0891B2,
    FontWeight.w700,
  );
  static final textStyle12c5B6B75Poppins400 = _style(
    12,
    AppColors.c5B6B75,
    FontWeight.w400,
  );
  static final textStyle12c0891B2Poppins600 = _style(
    12,
    AppColors.c0891B2,
    FontWeight.w600,
  );

  // Actions / chips
  static final textStyle14c0891B2Poppins600 = _style(
    14,
    AppColors.c0891B2,
    FontWeight.w600,
  );
  static final textStyle13c5B6B75Poppins500 = _style(
    13,
    AppColors.c5B6B75,
    FontWeight.w500,
  );
  static final textStyle13cFFFFFFPoppins600 = _style(
    13,
    AppColors.cFFFFFF,
    FontWeight.w600,
  );
  static final textStyle14cFFFFFFPoppins600 = _style(
    14,
    AppColors.cFFFFFF,
    FontWeight.w600,
  );
  static final textStyle14cFFFFFFPoppins500 = _style(
    14,
    AppColors.cFFFFFF,
    FontWeight.w500,
  );
  static final textStyle11cFFFFFFPoppins700 = _style(
    11,
    AppColors.cFFFFFF,
    FontWeight.w700,
  );

  // States / body
  static final textStyle14c5B6B75Poppins400 = _style(
    14,
    AppColors.c5B6B75,
    FontWeight.w400,
  );
  static final textStyle13c5B6B75Poppins400 = _style(
    13,
    AppColors.c5B6B75,
    FontWeight.w400,
  );
  static final textStyle12c5B6B75Poppins700 = _style(
    12,
    AppColors.c5B6B75,
    FontWeight.w700,
  );

  // Bottom navigation
  static final textStyle12c0891B2Poppins700 = _style(
    12,
    AppColors.c0891B2,
    FontWeight.w700,
  );
  static final textStyle12c94A3ABPoppins500 = _style(
    12,
    AppColors.c94A3AB,
    FontWeight.w500,
  );
}
