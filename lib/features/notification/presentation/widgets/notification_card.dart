import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../constants/app_constants.dart';
import '../../../../constants/custome_theme.dart';
import '../../../../constants/text_font_style.dart';
import '../../../../gen/assets.gen.dart';
import '../../../../gen/locale_keys.g.dart';
import '../../../../helpers/helper_methods.dart';
import '../../../../helpers/ui_helpers.dart';
import '../../domain/entities/notice.dart';

/// Notice card matching the Assessment Brief wireframes with 60fps animations:
/// - No `IntrinsicHeight` (uses a `Stack` positioned left accent bar instead),
///   so `AnimatedSize` expands/collapses smoothly without any RenderFlex overflow.
/// - Staggered fade + slide-up entrance animation and subtle press-scale feedback.
/// - Unread stands out without colour alone: bold typography, left accent bar,
///   explicit "New" pill badge + dot, and crisp card border.
/// - Swiping toggles read/unread with Undo support.
class NotificationCard extends StatefulWidget {
  const NotificationCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.now,
    required this.onTap,
    required this.onSwipeToggleRead,
    this.animationIndex = 0,
    this.onOpenAttachment,
  });

  final Notice notice;
  final bool isExpanded;
  final DateTime now;
  final VoidCallback onTap;
  final Future<void> Function() onSwipeToggleRead;
  final int animationIndex;
  final ValueChanged<String>? onOpenAttachment;

  @override
  State<NotificationCard> createState() => _NotificationCardState();
}

class _NotificationCardState extends State<NotificationCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final lang = context.locale.languageCode;
    final notice = widget.notice;
    final unread = !notice.isRead;
    final isExpanded = widget.isExpanded;

    final categoryLabel = switch (notice.category) {
      NoticeCategory.exams => LocaleKeys.category_exams.tr(),
      NoticeCategory.classes => LocaleKeys.category_classes.tr(),
      NoticeCategory.general => LocaleKeys.category_general.tr(),
    };
    final timeText = relativeTime(notice.publishedAt, widget.now, lang);
    final metaText = '$timeText · $categoryLabel';

    final entranceMs = 260 + (widget.animationIndex.clamp(0, 7) * 45);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: entranceMs),
      curve: Curves.easeOutCubic,
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, (1 - t) * 14.h),
          child: child,
        ),
      ),
      child: Semantics(
        button: true,
        expanded: isExpanded,
        label:
            '${unread ? LocaleKeys.notices_unread_label.tr() : LocaleKeys.notices_read_label.tr()}: '
            '${notice.title(lang)}',
        hint: isExpanded
            ? LocaleKeys.notices_collapse_hint.tr()
            : LocaleKeys.notices_expand_hint.tr(),
        child: Dismissible(
          key: ValueKey('swipe_${notice.id}'),
          direction: DismissDirection.horizontal,
          confirmDismiss: (_) async {
            await widget.onSwipeToggleRead();
            return false; // Keep card in place; read state toggles optimistically.
          },
          background: _SwipeBackground(
            alignment: Alignment.centerLeft,
            willMarkRead: unread,
          ),
          secondaryBackground: _SwipeBackground(
            alignment: Alignment.centerRight,
            willMarkRead: unread,
          ),
          child: AnimatedScale(
            scale: _pressed ? 0.985 : 1.0,
            duration: const Duration(milliseconds: 120),
            curve: Curves.easeOut,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              decoration: BoxDecoration(
                color: unread
                    ? palette.surface
                    : palette.surface.withValues(alpha: 0.72),
                borderRadius: BorderRadius.circular(AppRadius.lg.r),
                border: Border.all(
                  color: unread
                      ? palette.primary.withValues(alpha: 0.35)
                      : palette.border,
                  width: unread ? 1.25 : 1,
                ),
                boxShadow: unread
                    ? [
                        BoxShadow(
                          color: palette.textPrimary.withValues(alpha: 0.05),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.lg.r),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: widget.onTap,
                    onHighlightChanged: (v) => setState(() => _pressed = v),
                    child: Stack(
                      children: [
                        // Non-colour unread cue #1: structural left accent bar
                        // (Positioned inside Stack avoids IntrinsicHeight overflow!)
                        Positioned(
                          left: 0,
                          top: 0,
                          bottom: 0,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOutCubic,
                            width: unread ? 4.w : 0,
                            color: unread
                                ? palette.primary
                                : Colors.transparent,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.fromLTRB(
                            (AppSpacing.lg + (unread ? 3 : 0)).w,
                            AppSpacing.lg.h,
                            AppSpacing.lg.w,
                            AppSpacing.lg.h,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _CategoryIconBox(
                                    category: notice.category,
                                    unread: unread,
                                  ),
                                  UIHelper.horizontalSpace(AppSpacing.md.w),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // Non-colour unread cue #2: bold vs medium weight
                                        AnimatedDefaultTextStyle(
                                          duration: const Duration(
                                            milliseconds: 200,
                                          ),
                                          style: unread
                                              ? TextFontStyle
                                                    .textStyle15c0F2530Poppins700
                                                    .copyWith(
                                                      color:
                                                          palette.textPrimary,
                                                    )
                                              : TextFontStyle
                                                    .textStyle15c94A3ABPoppins500
                                                    .copyWith(
                                                      color: palette.textMuted,
                                                    ),
                                          child: Text(
                                            notice.title(lang),
                                            maxLines: isExpanded ? null : 2,
                                            overflow: isExpanded
                                                ? TextOverflow.visible
                                                : TextOverflow.ellipsis,
                                          ),
                                        ),
                                        UIHelper.verticalSpace(AppSpacing.xs.h),
                                        Text(
                                          metaText,
                                          style: TextFontStyle
                                              .textStyle12c5B6B75Poppins400
                                              .copyWith(
                                                color: unread
                                                    ? palette.textSecondary
                                                    : palette.textMuted,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  UIHelper.horizontalSpace(AppSpacing.sm.w),
                                  // Non-colour unread cue #3: explicit "New" label + dot,
                                  // plus animated chevron showing open/closed state
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      AnimatedSwitcher(
                                        duration: const Duration(
                                          milliseconds: 220,
                                        ),
                                        transitionBuilder: (child, anim) =>
                                            FadeTransition(
                                              opacity: anim,
                                              child: ScaleTransition(
                                                scale: anim,
                                                child: child,
                                              ),
                                            ),
                                        child: unread
                                            ? Padding(
                                                key: const ValueKey('new'),
                                                padding: EdgeInsets.only(
                                                  bottom: AppSpacing.xs.h,
                                                ),
                                                child: _NewBadge(),
                                              )
                                            : const SizedBox.shrink(
                                                key: ValueKey('read'),
                                              ),
                                      ),
                                      AnimatedRotation(
                                        turns: isExpanded ? 0.5 : 0,
                                        duration: const Duration(
                                          milliseconds: 240,
                                        ),
                                        curve: Curves.easeOutCubic,
                                        child: SvgPicture.asset(
                                          Assets.icons.icChevronDown.path,
                                          width: 16.r,
                                          height: 16.r,
                                          colorFilter: ColorFilter.mode(
                                            palette.textMuted,
                                            BlendMode.srcIn,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              // Smooth in-place expansion without IntrinsicHeight
                              AnimatedSize(
                                duration: const Duration(milliseconds: 260),
                                curve: Curves.easeOutCubic,
                                alignment: Alignment.topCenter,
                                child: isExpanded
                                    ? TweenAnimationBuilder<double>(
                                        tween: Tween(begin: 0, end: 1),
                                        duration: const Duration(
                                          milliseconds: 220,
                                        ),
                                        curve: Curves.easeOut,
                                        builder: (context, opacity, child) =>
                                            Opacity(
                                              opacity: opacity,
                                              child: child,
                                            ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            UIHelper.verticalSpace(
                                              AppSpacing.md.h,
                                            ),
                                            Divider(
                                              height: 1,
                                              thickness: 1,
                                              color: palette.border,
                                            ),
                                            UIHelper.verticalSpace(
                                              AppSpacing.md.h,
                                            ),
                                            Text(
                                              notice.body(lang),
                                              style: TextFontStyle
                                                  .textStyle14c0F2530Poppins400
                                                  .copyWith(
                                                    color: palette.textPrimary,
                                                    height: 1.55,
                                                  ),
                                            ),
                                            if (notice.hasLink) ...[
                                              UIHelper.verticalSpace(
                                                AppSpacing.md.h,
                                              ),
                                              _AttachmentChip(
                                                url: notice.link!,
                                                onTap: () => widget
                                                    .onOpenAttachment
                                                    ?.call(notice.link!),
                                              ),
                                            ],
                                          ],
                                        ),
                                      )
                                    : const SizedBox(width: double.infinity),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({required this.category, required this.unread});

  final NoticeCategory category;
  final bool unread;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final iconPath = switch (category) {
      NoticeCategory.exams => Assets.icons.icMegaphone.path,
      NoticeCategory.classes => Assets.icons.icVideo.path,
      NoticeCategory.general => Assets.icons.icDocument.path,
    };

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: 42.r,
      height: 42.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: unread
            ? palette.primaryTint
            : palette.primaryTint.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(AppRadius.md.r),
      ),
      child: SvgPicture.asset(
        iconPath,
        width: 20.r,
        height: 20.r,
        colorFilter: ColorFilter.mode(
          unread ? palette.primary : palette.textMuted,
          BlendMode.srcIn,
        ),
      ),
    );
  }
}

class _NewBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm.w,
        vertical: AppSpacing.xxs.h,
      ),
      decoration: BoxDecoration(
        color: palette.primaryTint,
        borderRadius: BorderRadius.circular(AppRadius.pill.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6.r,
            height: 6.r,
            decoration: BoxDecoration(
              color: palette.primary,
              shape: BoxShape.circle,
            ),
          ),
          UIHelper.horizontalSpace(AppSpacing.xs.w),
          Text(
            LocaleKeys.notices_new.tr(),
            style: TextFontStyle.textStyle12c0891B2Poppins600.copyWith(
              color: palette.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _AttachmentChip extends StatelessWidget {
  const _AttachmentChip({required this.url, required this.onTap});
  final String url;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final fileName = Uri.tryParse(url)?.pathSegments.lastOrNull;
    final label = (fileName != null && fileName.isNotEmpty)
        ? '${LocaleKeys.notices_open_attachment.tr()} · $fileName'
        : LocaleKeys.notices_open_attachment.tr();

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.pill.r),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md.w,
          vertical: AppSpacing.xs.h,
        ),
        decoration: BoxDecoration(
          color: palette.primaryTint,
          borderRadius: BorderRadius.circular(AppRadius.pill.r),
          border: Border.all(color: palette.primary.withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              Assets.icons.icLink.path,
              width: 14.r,
              height: 14.r,
              colorFilter: ColorFilter.mode(palette.primary, BlendMode.srcIn),
            ),
            UIHelper.horizontalSpace(AppSpacing.xs.w),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextFontStyle.textStyle12c0891B2Poppins600.copyWith(
                  color: palette.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({required this.alignment, required this.willMarkRead});

  final Alignment alignment;
  final bool willMarkRead;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.xl.w),
      decoration: BoxDecoration(
        color: palette.primaryTint,
        borderRadius: BorderRadius.circular(AppRadius.lg.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            willMarkRead
                ? Assets.icons.icCheckAll.path
                : Assets.icons.icNotification.path,
            width: 20.r,
            height: 20.r,
            colorFilter: ColorFilter.mode(palette.primary, BlendMode.srcIn),
          ),
          UIHelper.horizontalSpace(AppSpacing.xs.w),
          Text(
            willMarkRead
                ? LocaleKeys.snackbar_marked_read.tr()
                : LocaleKeys.snackbar_marked_unread.tr(),
            style: TextFontStyle.textStyle13c0891B2Poppins700.copyWith(
              color: palette.primary,
            ),
          ),
        ],
      ),
    );
  }
}
