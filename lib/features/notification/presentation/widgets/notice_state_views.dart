import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../common_widgets/custom_button.dart';
import '../../../../common_widgets/waiting_widget.dart';
import '../../../../constants/app_constants.dart';
import '../../../../constants/custome_theme.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/locale_keys.g.dart';
import '../../../../helpers/ui_helpers.dart';
import '../controllers/notice_filter_controller.dart';

/// Shimmer skeleton rows matching the Loading wireframe (5-second mock fetch).
class NoticeSkeletonList extends StatelessWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 6});
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return WaitingWidget(
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg.w,
          AppSpacing.sm.h,
          AppSpacing.lg.w,
          AppSpacing.xxl.h,
        ),
        itemCount: itemCount,
        separatorBuilder: (_, _) => UIHelper.verticalSpace(AppSpacing.md.h),
        itemBuilder: (context, index) => Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.xs.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ShimmerBox(width: 48.r, height: 48.r, radius: AppRadius.md.r),
              UIHelper.horizontalSpace(AppSpacing.md.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShimmerBox(
                      width: index.isEven ? 210.w : 185.w,
                      height: 14.h,
                      radius: AppRadius.sm.r,
                    ),
                    UIHelper.verticalSpace(AppSpacing.sm.h),
                    ShimmerBox(
                      width: index.isEven ? 120.w : 140.w,
                      height: 11.h,
                      radius: AppRadius.sm.r,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Friendly empty state for the full list, Unread ("You're all caught up"),
/// or an empty category filter. Wrapped in a scrollable so pull-to-refresh works.
class NoticeEmptyView extends StatelessWidget {
  const NoticeEmptyView({super.key, required this.filter});
  final NoticeFilter filter;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final (titleKey, subtitleKey) = switch (filter) {
      NoticeFilter.all => (
        LocaleKeys.states_empty_title,
        LocaleKeys.states_empty_subtitle,
      ),
      NoticeFilter.unread => (
        LocaleKeys.states_caught_up_title,
        LocaleKeys.states_caught_up_subtitle,
      ),
      _ => (
        LocaleKeys.states_category_empty_title,
        LocaleKeys.states_category_empty_subtitle,
      ),
    };

    final iconPath = filter == NoticeFilter.unread
        ? Assets.icons.icCheckAll.path
        : Assets.icons.icMegaphone.path;

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxxl.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 88.r,
                  height: 88.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: palette.primaryTint,
                    shape: BoxShape.circle,
                  ),
                  child: SvgPicture.asset(
                    iconPath,
                    width: 36.r,
                    height: 36.r,
                    colorFilter: ColorFilter.mode(
                      palette.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                UIHelper.verticalSpace(AppSpacing.lg.h),
                Text(
                  titleKey.tr(),
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textStyle18c0F2530Poppins700.copyWith(
                    color: palette.textPrimary,
                  ),
                ),
                UIHelper.verticalSpace(AppSpacing.xs.h),
                Text(
                  subtitleKey.tr(),
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textStyle14c5B6B75Poppins400.copyWith(
                    color: palette.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Error state with a Retry button (matches Page 2 Error wireframe).
class NoticeErrorView extends StatelessWidget {
  const NoticeErrorView({super.key, required this.onRetry});
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxxl.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 88.r,
              height: 88.r,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: palette.dangerTint,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                Assets.icons.icWarning.path,
                width: 36.r,
                height: 36.r,
                colorFilter: ColorFilter.mode(palette.danger, BlendMode.srcIn),
              ),
            ),
            UIHelper.verticalSpace(AppSpacing.lg.h),
            Text(
              LocaleKeys.states_error_title.tr(),
              textAlign: TextAlign.center,
              style: TextFontStyle.textStyle18c0F2530Poppins700.copyWith(
                color: palette.textPrimary,
              ),
            ),
            UIHelper.verticalSpace(AppSpacing.xs.h),
            Text(
              LocaleKeys.states_error_subtitle.tr(),
              textAlign: TextAlign.center,
              style: TextFontStyle.textStyle14c5B6B75Poppins400.copyWith(
                color: palette.textSecondary,
              ),
            ),
            UIHelper.verticalSpace(AppSpacing.lg.h),
            CustomButton(
              text: LocaleKeys.states_retry.tr(),
              compact: true,
              onPressed: onRetry,
            ),
          ],
        ),
      ),
    );
  }
}
