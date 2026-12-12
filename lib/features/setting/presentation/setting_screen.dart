import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../common_widgets/brand_10ms_logo.dart';
import '../../../common_widgets/custom_toast.dart';
import '../../../constants/app_constants.dart';
import '../../../constants/custome_theme.dart';
import '../../../constants/text_font_style.dart';
import '../../../gen/assets.gen.dart';
import '../../../gen/colors.gen.dart';
import '../../../gen/locale_keys.g.dart';
import '../../../helpers/debug_switches.dart';
import '../../../helpers/helper_methods.dart';
import '../../../helpers/ui_helpers.dart';
import '../../notification/presentation/controllers/notices_controller.dart';
import 'controllers/theme_controller.dart';

class SettingScreen extends ConsumerWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final palette = context.palette;
    final currentLocale = context.locale;
    final themeMode = ref.watch(themeControllerProvider);

    return ColoredBox(
      color: palette.background,
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          AppSpacing.lg.w,
          AppSpacing.md.h,
          AppSpacing.lg.w,
          AppSpacing.xxxl.h,
        ),
        children: [
          Text(
            LocaleKeys.settings_title.tr(),
            style: TextFontStyle.textStyle24c0F2530Poppins700.copyWith(
              color: palette.textPrimary,
            ),
          ),
          UIHelper.verticalSpace(AppSpacing.lg.h),

          // 10 Minute School brand card with white logo surface
          Container(
            padding: EdgeInsets.all(AppSpacing.lg.w),
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: BorderRadius.circular(AppRadius.lg.r),
              border: Border.all(color: palette.border),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.md.w,
                    vertical: AppSpacing.sm.h,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.cFFFFFF,
                    borderRadius: BorderRadius.circular(AppRadius.md.r),
                    border: Border.all(color: AppColors.cE3E8EB),
                  ),
                  child: Brand10MsLogo(height: 26.w),
                ),
                UIHelper.horizontalSpace(AppSpacing.md.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        LocaleKeys.app_brand.tr(),
                        style: TextFontStyle.textStyle16c0F2530Poppins600
                            .copyWith(color: palette.textPrimary),
                      ),
                      UIHelper.verticalSpace(AppSpacing.xxs.h),
                      Text(
                        LocaleKeys.app_tagline.tr(),
                        style: TextFontStyle.textStyle13c5B6B75Poppins400
                            .copyWith(color: palette.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          UIHelper.verticalSpace(AppSpacing.xl.h),

          // Preferences section
          _SectionTitle(title: LocaleKeys.settings_preferences.tr()),
          UIHelper.verticalSpace(AppSpacing.sm.h),
          _SettingsCard(
            children: [
              // Language selector (English / বাংলা)
              Padding(
                padding: EdgeInsets.all(AppSpacing.lg.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _IconTileBadge(iconPath: Assets.icons.icLanguage.path),
                        UIHelper.horizontalSpace(AppSpacing.md.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                LocaleKeys.settings_language.tr(),
                                style: TextFontStyle
                                    .textStyle15c0F2530Poppins700
                                    .copyWith(color: palette.textPrimary),
                              ),
                              Text(
                                LocaleKeys.settings_language_subtitle.tr(),
                                style: TextFontStyle
                                    .textStyle12c5B6B75Poppins400
                                    .copyWith(color: palette.textSecondary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(AppSpacing.md.h),
                    Row(
                      children: [
                        Expanded(
                          child: _ChoicePill(
                            label: LocaleKeys.settings_english.tr(),
                            selected: currentLocale.languageCode == kKeyEnglish,
                            onTap: () async {
                              await appData.write(
                                kKeyLanguageCode,
                                kKeyEnglish,
                              );
                              if (context.mounted) {
                                await context.setLocale(
                                  const Locale(kKeyEnglish),
                                );
                              }
                            },
                          ),
                        ),
                        UIHelper.horizontalSpace(AppSpacing.sm.w),
                        Expanded(
                          child: _ChoicePill(
                            label: LocaleKeys.settings_bangla.tr(),
                            selected: currentLocale.languageCode == kKeyBangla,
                            onTap: () async {
                              await appData.write(kKeyLanguageCode, kKeyBangla);
                              if (context.mounted) {
                                await context.setLocale(
                                  const Locale(kKeyBangla),
                                );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Divider(height: 1, color: palette.border),

              // Theme selector (Light / Dark / System)
              Padding(
                padding: EdgeInsets.all(AppSpacing.lg.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _IconTileBadge(iconPath: Assets.icons.icTheme.path),
                        UIHelper.horizontalSpace(AppSpacing.md.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                LocaleKeys.settings_theme.tr(),
                                style: TextFontStyle
                                    .textStyle15c0F2530Poppins700
                                    .copyWith(color: palette.textPrimary),
                              ),
                              Text(
                                LocaleKeys.settings_theme_subtitle.tr(),
                                style: TextFontStyle
                                    .textStyle12c5B6B75Poppins400
                                    .copyWith(color: palette.textSecondary),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(AppSpacing.md.h),
                    Row(
                      children: [
                        Expanded(
                          child: _ChoicePill(
                            label: LocaleKeys.settings_light.tr(),
                            selected: themeMode == ThemeMode.light,
                            onTap: () => ref
                                .read(themeControllerProvider.notifier)
                                .setThemeMode(ThemeMode.light),
                          ),
                        ),
                        UIHelper.horizontalSpace(AppSpacing.sm.w),
                        Expanded(
                          child: _ChoicePill(
                            label: LocaleKeys.settings_dark.tr(),
                            selected: themeMode == ThemeMode.dark,
                            onTap: () => ref
                                .read(themeControllerProvider.notifier)
                                .setThemeMode(ThemeMode.dark),
                          ),
                        ),
                        UIHelper.horizontalSpace(AppSpacing.sm.w),
                        Expanded(
                          child: _ChoicePill(
                            label: LocaleKeys.settings_system.tr(),
                            selected: themeMode == ThemeMode.system,
                            onTap: () => ref
                                .read(themeControllerProvider.notifier)
                                .setThemeMode(ThemeMode.system),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          UIHelper.verticalSpace(AppSpacing.xl.h),

          // Debug switches (Assessment Brief: fail-once switches for error & rollback)
          _SectionTitle(title: LocaleKeys.settings_debug.tr()),
          UIHelper.verticalSpace(AppSpacing.xs.h),
          Text(
            LocaleKeys.settings_debug_hint.tr(),
            style: TextFontStyle.textStyle12c5B6B75Poppins400.copyWith(
              color: palette.textSecondary,
            ),
          ),
          UIHelper.verticalSpace(AppSpacing.sm.h),
          _SettingsCard(
            children: [
              _DebugSwitchTile(
                notifier: DebugSwitches.failNextLoad,
                title: LocaleKeys.settings_fail_load.tr(),
                subtitle: LocaleKeys.settings_fail_load_subtitle.tr(),
                onChanged: DebugSwitches.setFailNextLoad,
              ),
              Divider(height: 1, color: palette.border),
              _DebugSwitchTile(
                notifier: DebugSwitches.failNextSave,
                title: LocaleKeys.settings_fail_save.tr(),
                subtitle: LocaleKeys.settings_fail_save_subtitle.tr(),
              ),
              Divider(height: 1, color: palette.border),
              _DebugSwitchTile(
                notifier: DebugSwitches.emptyNextLoad,
                title: LocaleKeys.settings_empty_response.tr(),
                subtitle: LocaleKeys.settings_empty_response_subtitle.tr(),
                onChanged: DebugSwitches.setEmptyNextLoad,
              ),
              Divider(height: 1, color: palette.border),
              ListTile(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg.w,
                  vertical: AppSpacing.xxs.h,
                ),
                leading: _IconTileBadge(iconPath: Assets.icons.icCheckAll.path),
                title: Text(
                  LocaleKeys.settings_reset_notices.tr(),
                  style: TextFontStyle.textStyle15c0F2530Poppins700.copyWith(
                    color: palette.textPrimary,
                  ),
                ),
                subtitle: Text(
                  LocaleKeys.settings_reset_notices_subtitle.tr(),
                  style: TextFontStyle.textStyle12c5B6B75Poppins400.copyWith(
                    color: palette.textSecondary,
                  ),
                ),
                trailing: Icon(
                  Icons.refresh_rounded,
                  color: palette.primary,
                  size: 22.r,
                ),
                onTap: () async {
                  await ref
                      .read(noticesControllerProvider.notifier)
                      .resetReadState();
                  if (context.mounted) {
                    CustomToast.show(
                      context,
                      message: LocaleKeys.snackbar_notices_reset.tr(),
                    );
                  }
                },
              ),
            ],
          ),
          UIHelper.verticalSpace(AppSpacing.xl.h),

          // About section
          _SectionTitle(title: LocaleKeys.settings_about.tr()),
          UIHelper.verticalSpace(AppSpacing.sm.h),
          _SettingsCard(
            children: [
              Padding(
                padding: EdgeInsets.all(AppSpacing.lg.w),
                child: Row(
                  children: [
                    _IconTileBadge(iconPath: Assets.icons.icInfo.path),
                    UIHelper.horizontalSpace(AppSpacing.md.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${LocaleKeys.app_name.tr()} · ${LocaleKeys.app_powered_by.tr()}',
                            style: TextFontStyle.textStyle14c0F2530Poppins400
                                .copyWith(
                                  color: palette.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          Text(
                            LocaleKeys.settings_version.tr(args: [kAppVersion]),
                            style: TextFontStyle.textStyle12c5B6B75Poppins400
                                .copyWith(color: palette.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextFontStyle.textStyle12c5B6B75Poppins700.copyWith(
        color: context.palette.textSecondary,
        letterSpacing: 0.4,
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg.r),
        border: Border.all(color: palette.border),
      ),
      child: Column(children: children),
    );
  }
}

class _IconTileBadge extends StatelessWidget {
  const _IconTileBadge({required this.iconPath});
  final String iconPath;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      width: 38.r,
      height: 38.r,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: palette.primaryTint,
        borderRadius: BorderRadius.circular(AppRadius.md.r),
      ),
      child: SvgPicture.asset(
        iconPath,
        width: 18.r,
        height: 18.r,
        colorFilter: ColorFilter.mode(palette.primary, BlendMode.srcIn),
      ),
    );
  }
}

class _ChoicePill extends StatelessWidget {
  const _ChoicePill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.md.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(vertical: 9.h),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? palette.primary : palette.background,
          borderRadius: BorderRadius.circular(AppRadius.md.r),
          border: Border.all(
            color: selected ? palette.primary : palette.border,
          ),
        ),
        child: Text(
          label,
          style: selected
              ? TextFontStyle.textStyle13cFFFFFFPoppins600.copyWith(
                  color: palette.surface,
                )
              : TextFontStyle.textStyle13c5B6B75Poppins500.copyWith(
                  color: palette.textSecondary,
                ),
        ),
      ),
    );
  }
}

class _DebugSwitchTile extends StatelessWidget {
  const _DebugSwitchTile({
    required this.notifier,
    required this.title,
    required this.subtitle,
    this.onChanged,
  });

  final ValueNotifier<bool> notifier;
  final String title;
  final String subtitle;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return ValueListenableBuilder<bool>(
      valueListenable: notifier,
      builder: (context, enabled, _) => SwitchListTile.adaptive(
        value: enabled,
        activeTrackColor: palette.primary,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppSpacing.lg.w,
          vertical: AppSpacing.xxs.h,
        ),
        secondary: _IconTileBadge(iconPath: Assets.icons.icBug.path),
        title: Text(
          title,
          style: TextFontStyle.textStyle15c0F2530Poppins700.copyWith(
            color: palette.textPrimary,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextFontStyle.textStyle12c5B6B75Poppins400.copyWith(
            color: palette.textSecondary,
          ),
        ),
        onChanged: (value) =>
            onChanged != null ? onChanged!(value) : (notifier.value = value),
      ),
    );
  }
}
