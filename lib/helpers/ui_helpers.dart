import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Spacing helpers to reduce boilerplate (same API as the reference project).
final class UIHelper {
  UIHelper._();

  static Widget verticalSpace(double height) => SizedBox(height: height);
  static Widget horizontalSpace(double width) => SizedBox(width: width);

  static Widget get verticalSpaceSmall => SizedBox(height: 8.h);
  static Widget get verticalSpaceMedium => SizedBox(height: 16.h);
  static Widget get verticalSpaceLarge => SizedBox(height: 24.h);

  static Widget get horizontalSpaceSmall => SizedBox(width: 8.w);
  static Widget get horizontalSpaceMedium => SizedBox(width: 16.w);
}
