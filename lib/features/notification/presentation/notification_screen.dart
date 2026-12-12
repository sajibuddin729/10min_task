import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../common_widgets/custom_toast.dart';
import '../../../constants/app_constants.dart';
import '../../../constants/custome_theme.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/locale_keys.g.dart';
import '../../../helpers/helper_methods.dart';
import '../../../helpers/ui_helpers.dart';
import '../domain/entities/notice.dart';
import 'controllers/notice_filter_controller.dart';
import 'controllers/notices_controller.dart';
import 'widgets/notice_state_views.dart';
import 'widgets/notification_card.dart';

class NotificationScreen extends ConsumerStatefulWidget {
  const NotificationScreen({super.key});

  @override
  ConsumerState<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends ConsumerState<NotificationScreen> {
  String? _expandedNoticeId;

  Future<void> _handleRefresh() async {
    final ok = await ref.read(noticesControllerProvider.notifier).refresh();
    if (!ok && mounted) {
      CustomToast.show(
        context,
        message: LocaleKeys.snackbar_refresh_failed.tr(),
        actionLabel: LocaleKeys.snackbar_retry.tr(),
        onAction: _handleRefresh,
      );
    }
  }

  Future<void> _markSingleRead(String id) async {
    final ok = await ref
        .read(noticesControllerProvider.notifier)
        .markAsRead(id);
    if (!ok && mounted) {
      CustomToast.show(
        context,
        message: LocaleKeys.snackbar_mark_read_failed.tr(),
        actionLabel: LocaleKeys.snackbar_retry.tr(),
        onAction: () => _markSingleRead(id),
      );
    }
  }

  Future<void> _markSingleUnread(String id) async {
    final ok = await ref
        .read(noticesControllerProvider.notifier)
        .markAsUnread(id);
    if (!ok && mounted) {
      CustomToast.show(
        context,
        message: LocaleKeys.snackbar_mark_unread_failed.tr(),
        actionLabel: LocaleKeys.snackbar_retry.tr(),
        onAction: () => _markSingleUnread(id),
      );
    }
  }

  Future<void> _handleCardTap(Notice notice) async {
    setState(() {
      _expandedNoticeId = _expandedNoticeId == notice.id ? null : notice.id;
    });
    if (!notice.isRead) {
      await _markSingleRead(notice.id);
    }
  }

  Future<void> _handleSwipeToggle(Notice notice) async {
    final notifier = ref.read(noticesControllerProvider.notifier);
    final targetRead = !notice.isRead;
    final ok = targetRead
        ? await notifier.markAsRead(notice.id)
        : await notifier.markAsUnread(notice.id);
    if (!mounted) return;

    if (!ok) {
      CustomToast.show(
        context,
        message: targetRead
            ? LocaleKeys.snackbar_mark_read_failed.tr()
            : LocaleKeys.snackbar_mark_unread_failed.tr(),
        actionLabel: LocaleKeys.snackbar_retry.tr(),
        onAction: () => targetRead
            ? _markSingleRead(notice.id)
            : _markSingleUnread(notice.id),
      );
      return;
    }

    CustomToast.show(
      context,
      message: targetRead
          ? LocaleKeys.snackbar_marked_read.tr()
          : LocaleKeys.snackbar_marked_unread.tr(),
      actionLabel: LocaleKeys.snackbar_undo.tr(),
      onAction: () => targetRead
          ? _markSingleUnread(notice.id)
          : _markSingleRead(notice.id),
    );
  }

  Future<void> _handleMarkAllRead() async {
    final result = await ref
        .read(noticesControllerProvider.notifier)
        .markAllAsRead();
    if (result == null || !mounted) return;

    if (!result) {
      CustomToast.show(
        context,
        message: LocaleKeys.snackbar_mark_all_failed.tr(),
        actionLabel: LocaleKeys.snackbar_retry.tr(),
        onAction: _handleMarkAllRead,
      );
    } else {
      CustomToast.show(context, message: LocaleKeys.snackbar_all_marked.tr());
    }
  }

  Future<void> _handleAttachmentTap(String url) async {
    await Clipboard.setData(ClipboardData(text: url));
    if (!mounted) return;
    CustomToast.show(
      context,
      message: '${LocaleKeys.notices_open_attachment.tr()}: $url',
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final lang = context.locale.languageCode;
    final noticesAsync = ref.watch(noticesControllerProvider);
    final selectedFilter = ref.watch(noticeFilterControllerProvider);
    final unreadCount = ref.watch(unreadNoticeCountProvider);
    final hasLoadedData = noticesAsync.hasValue;

    return ColoredBox(
      color: palette.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top title + "Mark all read" action
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.lg.w,
              AppSpacing.md.h,
              AppSpacing.md.w,
              AppSpacing.xs.h,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    LocaleKeys.notices_title.tr(),
                    style: TextFontStyle.textStyle24c0F2530Poppins700.copyWith(
                      color: palette.textPrimary,
                    ),
                  ),
                ),
                if (hasLoadedData)
                  TextButton(
                    onPressed: unreadCount > 0 ? _handleMarkAllRead : null,
                    style: TextButton.styleFrom(
                      foregroundColor: palette.primary,
                      disabledForegroundColor: palette.textMuted,
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.md.w,
                        vertical: AppSpacing.sm.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppRadius.pill.r),
                      ),
                    ),
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: TextFontStyle.textStyle14c0891B2Poppins600
                          .copyWith(
                            color: unreadCount > 0
                                ? palette.primary
                                : palette.textMuted,
                          ),
                      child: Text(LocaleKeys.notices_mark_all_read.tr()),
                    ),
                  ),
              ],
            ),
          ),

          // Filter chips row (shown once data has loaded)
          AnimatedSize(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            child: hasLoadedData
                ? Padding(
                    padding: EdgeInsets.fromLTRB(
                      AppSpacing.lg.w,
                      AppSpacing.xs.h,
                      AppSpacing.lg.w,
                      AppSpacing.md.h,
                    ),
                    child: Wrap(
                      spacing: AppSpacing.sm.w,
                      runSpacing: AppSpacing.sm.h,
                      children: [
                        for (final filter in NoticeFilter.values)
                          _FilterChipPill(
                            label: filter.labelKey.tr(),
                            selected: selectedFilter == filter,
                            badgeText:
                                (filter == NoticeFilter.unread &&
                                    unreadCount > 0)
                                ? localizedNumber(unreadCount, lang)
                                : null,
                            onTap: () => ref
                                .read(noticeFilterControllerProvider.notifier)
                                .select(filter),
                          ),
                      ],
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),

          // Main content: Loading (shimmer) / Error (retry) / Data (empty or list)
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 280),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              child: noticesAsync.when(
                skipLoadingOnRefresh: true,
                loading: () =>
                    const NoticeSkeletonList(key: ValueKey('skeleton')),
                error: (_, _) => NoticeErrorView(
                  key: const ValueKey('error'),
                  onRetry: () =>
                      ref.read(noticesControllerProvider.notifier).retry(),
                ),
                data: (notices) {
                  final filtered = notices
                      .where(selectedFilter.matches)
                      .toList();
                  final now = DateTime.now();

                  return RefreshIndicator(
                    key: ValueKey(
                      'list_${selectedFilter.name}_${filtered.isEmpty}',
                    ),
                    color: palette.primary,
                    backgroundColor: palette.surface,
                    onRefresh: _handleRefresh,
                    child: filtered.isEmpty
                        ? NoticeEmptyView(filter: selectedFilter)
                        : ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: EdgeInsets.fromLTRB(
                              AppSpacing.lg.w,
                              AppSpacing.xs.h,
                              AppSpacing.lg.w,
                              AppSpacing.xxl.h,
                            ),
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) =>
                                UIHelper.verticalSpace(AppSpacing.md.h),
                            itemBuilder: (context, index) {
                              final notice = filtered[index];
                              return NotificationCard(
                                key: ValueKey(notice.id),
                                notice: notice,
                                animationIndex: index,
                                isExpanded: _expandedNoticeId == notice.id,
                                now: now,
                                onTap: () => _handleCardTap(notice),
                                onSwipeToggleRead: () =>
                                    _handleSwipeToggle(notice),
                                onOpenAttachment: _handleAttachmentTap,
                              );
                            },
                          ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChipPill extends StatelessWidget {
  const _FilterChipPill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.badgeText,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.pill.r),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            padding: EdgeInsets.symmetric(
              horizontal: AppSpacing.lg.w,
              vertical: 7.h,
            ),
            decoration: BoxDecoration(
              color: selected ? palette.primary : palette.surface,
              borderRadius: BorderRadius.circular(AppRadius.pill.r),
              border: Border.all(
                color: selected ? palette.primary : palette.border,
                width: 1.2,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: selected
                      ? TextFontStyle.textStyle13cFFFFFFPoppins600.copyWith(
                          color: palette.surface,
                        )
                      : TextFontStyle.textStyle13c5B6B75Poppins500.copyWith(
                          color: palette.textSecondary,
                        ),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutCubic,
                  child: badgeText == null
                      ? const SizedBox.shrink()
                      : Padding(
                          padding: EdgeInsets.only(left: 6.w),
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 180),
                            transitionBuilder: (child, anim) =>
                                ScaleTransition(scale: anim, child: child),
                            child: Container(
                              key: ValueKey(badgeText),
                              constraints: BoxConstraints(
                                minWidth: 20.r,
                                minHeight: 20.r,
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 6.w),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: selected
                                    ? palette.surface.withValues(alpha: 0.22)
                                    : palette.primaryTint,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.pill.r,
                                ),
                              ),
                              child: Text(
                                badgeText!,
                                style: TextFontStyle
                                    .textStyle11cFFFFFFPoppins700
                                    .copyWith(
                                      color: selected
                                          ? palette.surface
                                          : palette.primary,
                                      height: 1.15,
                                    ),
                              ),
                            ),
                          ),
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
