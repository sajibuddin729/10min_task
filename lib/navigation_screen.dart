import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'common_widgets/bottom_nav_bar_item.dart';
import 'common_widgets/brand_10ms_logo.dart';
import 'constants/app_constants.dart';
import 'constants/custome_theme.dart';
import 'constants/text_font_style.dart';
import 'features/notification/presentation/controllers/notice_filter_controller.dart';
import 'features/notification/presentation/controllers/notices_controller.dart';
import 'gen/assets.gen.dart';
import 'gen/colors.gen.dart';
import 'gen/locale_keys.g.dart';
import 'helpers/debug_switches.dart';
import 'helpers/helper_methods.dart';
import 'helpers/ui_helpers.dart';

/// 10 Minute School navigation shell with a branded white-logo header and a
/// 2-tab bottom navigation bar: [Notices] and [Settings].
class NavigationScreen extends ConsumerStatefulWidget {
  const NavigationScreen({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  ConsumerState<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends ConsumerState<NavigationScreen> {
  void _triggerPendingDebugLoadIfNeeded() {
    if (DebugSwitches.hasPendingLoadOverride) {
      ref
          .read(noticeFilterControllerProvider.notifier)
          .select(NoticeFilter.all);
      ref.read(noticesControllerProvider.notifier).retry();
    }
  }

  @override
  void didUpdateWidget(covariant NavigationScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.navigationShell.currentIndex != 0 &&
        widget.navigationShell.currentIndex == 0) {
      Future.microtask(_triggerPendingDebugLoadIfNeeded);
    }
  }

  void _onTap(int index) {
    final wasOnOtherTab = widget.navigationShell.currentIndex != index;
    widget.navigationShell.goBranch(
      index,
      initialLocation: index == widget.navigationShell.currentIndex,
    );
    if (index == 0 && wasOnOtherTab) {
      _triggerPendingDebugLoadIfNeeded();
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final lang = context.locale.languageCode;
    final unreadCount = ref.watch(unreadNoticeCountProvider);
    final currentIndex = widget.navigationShell.currentIndex;

    return Scaffold(
      backgroundColor: palette.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // 10 Minute School brand header bar (logo always on crisp white bg)
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.lg.w,
                vertical: AppSpacing.sm.h,
              ),
              decoration: BoxDecoration(
                color: palette.surface,
                border: Border(bottom: BorderSide(color: palette.border)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.md.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.cFFFFFF,
                      borderRadius: BorderRadius.circular(AppRadius.md.r),
                      border: Border.all(color: AppColors.cE3E8EB),
                    ),
                    child: Brand10MsLogo(height: 22.w),
                  ),
                  UIHelper.horizontalSpace(AppSpacing.sm.w),
                  Expanded(
                    child: Text(
                      LocaleKeys.app_name.tr(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextFontStyle.textStyle13c5B6B75Poppins500
                          .copyWith(color: palette.textSecondary),
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    transitionBuilder: (child, anim) => FadeTransition(
                      opacity: anim,
                      child: ScaleTransition(scale: anim, child: child),
                    ),
                    child: unreadCount > 0
                        ? Container(
                            key: ValueKey('unread_$unreadCount'),
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.md.w,
                              vertical: AppSpacing.xs.h,
                            ),
                            decoration: BoxDecoration(
                              color: palette.primaryTint,
                              borderRadius: BorderRadius.circular(
                                AppRadius.pill.r,
                              ),
                            ),
                            child: Text(
                              LocaleKeys.notices_unread_count.tr(
                                args: [localizedNumber(unreadCount, lang)],
                              ),
                              style: TextFontStyle.textStyle12c0891B2Poppins600
                                  .copyWith(color: palette.primary),
                            ),
                          )
                        : const SizedBox.shrink(key: ValueKey('unread_0')),
                  ),
                ],
              ),
            ),

            // Active tab screen (Notices or Settings)
            Expanded(child: widget.navigationShell),
          ],
        ),
      ),

      // 2-tab bottom navigation bar: Notification & Settings
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: palette.surface,
          border: Border(top: BorderSide(color: palette.border)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg.w),
            child: Row(
              children: [
                BottomNavBarItem(
                  icon: SvgGenImageLike(Assets.icons.icNotification.path),
                  label: LocaleKeys.nav_notices.tr(),
                  isActive: currentIndex == 0,
                  badgeText: unreadCount > 0
                      ? localizedNumber(unreadCount, lang)
                      : null,
                  onTap: () => _onTap(0),
                ),
                BottomNavBarItem(
                  icon: SvgGenImageLike(Assets.icons.icSettings.path),
                  label: LocaleKeys.nav_settings.tr(),
                  isActive: currentIndex == 1,
                  onTap: () => _onTap(1),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
