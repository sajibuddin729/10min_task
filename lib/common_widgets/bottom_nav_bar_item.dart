import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_constants.dart';
import '../constants/custome_theme.dart';
import '../constants/text_font_style.dart';

/// One tab of the bottom navigation bar, with an optional count badge.
class BottomNavBarItem extends StatelessWidget {
  const BottomNavBarItem({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.badgeText,
  });

  final SvgGenImageLike icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final color = isActive ? palette.primary : palette.textMuted;
    return Expanded(
      child: Semantics(
        selected: isActive,
        button: true,
        label: label,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.lg.r),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.sm.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl.w,
                    vertical: AppSpacing.xs.h,
                  ),
                  decoration: BoxDecoration(
                    color: isActive ? palette.primaryTint : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadius.pill.r),
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      icon.build(
                        size: 24.r,
                        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                      ),
                      Positioned(
                        right: -10.w,
                        top: -6.h,
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          transitionBuilder: (child, anim) =>
                              ScaleTransition(scale: anim, child: child),
                          child: badgeText == null
                              ? const SizedBox.shrink(key: ValueKey('empty'))
                              : _Badge(
                                  key: ValueKey(badgeText),
                                  text: badgeText!,
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: AppSpacing.xs.h),
                Text(
                  label,
                  style: isActive
                      ? TextFontStyle.textStyle12c0891B2Poppins700.copyWith(
                          color: palette.primary,
                        )
                      : TextFontStyle.textStyle12c94A3ABPoppins500.copyWith(
                          color: palette.textMuted,
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({super.key, required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      constraints: BoxConstraints(minWidth: 18.r, minHeight: 18.r),
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.xs.w),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: palette.danger,
        borderRadius: BorderRadius.circular(AppRadius.pill.r),
        border: Border.all(color: palette.surface, width: 1.5),
      ),
      child: Text(
        text,
        style: TextFontStyle.textStyle11cFFFFFFPoppins700.copyWith(height: 1.2),
      ),
    );
  }
}

/// Small adapter so the nav item can take any flutter_gen SVG asset.
class SvgGenImageLike {
  const SvgGenImageLike(this.path);
  final String path;

  Widget build({double? size, ColorFilter? colorFilter}) => SvgPicture.asset(
    path,
    width: size,
    height: size,
    colorFilter: colorFilter,
  );
}
