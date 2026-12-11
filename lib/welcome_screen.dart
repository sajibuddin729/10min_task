import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'common_widgets/brand_10ms_logo.dart';
import 'constants/app_constants.dart';
import 'constants/text_font_style.dart';
import 'gen/colors.gen.dart';
import 'gen/locale_keys.g.dart';
import 'helpers/ui_helpers.dart';

/// 10 Minute School branded welcome / splash view on a crisp white background,
/// featuring the official `10mslogo-svg.svg` wordmark and staggered animations.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<Offset> _textSlide;
  late final Animation<double> _textFade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();

    _logoScale = Tween<double>(begin: 0.82, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.65, curve: Curves.easeOutBack),
      ),
    );
    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
    );
    _textSlide = Tween<Offset>(begin: const Offset(0, 0.22), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.3, 0.9, curve: Curves.easeOutCubic),
          ),
        );
    _textFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.3, 0.85, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cFFFFFF,
      body: Stack(
        children: [
          // Soft ambient brand glow circles on white background
          Positioned(
            top: -80.h,
            right: -60.w,
            child: Container(
              width: 240.r,
              height: 240.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.cEB2026.withValues(alpha: 0.06),
              ),
            ),
          ),
          Positioned(
            bottom: -90.h,
            left: -70.w,
            child: Container(
              width: 260.r,
              height: 260.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.c0891B2.withValues(alpha: 0.07),
              ),
            ),
          ),

          SafeArea(
            child: SizedBox(
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppSpacing.xxl.w,
                  vertical: AppSpacing.xxl.h,
                ),
                child: Column(
                  children: [
                    const Spacer(),
                    // Official 10 Minute School SVG logo on white card
                    FadeTransition(
                      opacity: _logoFade,
                      child: ScaleTransition(
                        scale: _logoScale,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSpacing.xxl.w,
                            vertical: AppSpacing.xl.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.cFFFFFF,
                            borderRadius: BorderRadius.circular(24.r),
                            border: Border.all(color: AppColors.cE3E8EB),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.c0F2530.withValues(
                                  alpha: 0.06,
                                ),
                                blurRadius: 28,
                                offset: const Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Brand10MsLogo(height: 54.w),
                        ),
                      ),
                    ),
                    UIHelper.verticalSpace(AppSpacing.xxl.h),

                    // Staggered title + tagline entrance
                    FadeTransition(
                      opacity: _textFade,
                      child: SlideTransition(
                        position: _textSlide,
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppSpacing.md.w,
                                vertical: AppSpacing.xs.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.cE6F6FA,
                                borderRadius: BorderRadius.circular(
                                  AppRadius.pill.r,
                                ),
                              ),
                              child: Text(
                                LocaleKeys.app_name.tr(),
                                style:
                                    TextFontStyle.textStyle13c0891B2Poppins700,
                              ),
                            ),
                            UIHelper.verticalSpace(AppSpacing.sm.h),
                            Text(
                              LocaleKeys.app_tagline.tr(),
                              textAlign: TextAlign.center,
                              style: TextFontStyle.textStyle16c0F2530Poppins600,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Spacer(),

                    // Animated progress bar + loading caption
                    FadeTransition(
                      opacity: _textFade,
                      child: Column(
                        children: [
                          SizedBox(
                            width: 150.w,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(
                                AppRadius.pill.r,
                              ),
                              child: LinearProgressIndicator(
                                minHeight: 4.h,
                                backgroundColor: AppColors.cE6F6FA,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppColors.cEB2026,
                                ),
                              ),
                            ),
                          ),
                          UIHelper.verticalSpace(AppSpacing.md.h),
                          Text(
                            LocaleKeys.app_loading.tr(),
                            textAlign: TextAlign.center,
                            style: TextFontStyle.textStyle12c5B6B75Poppins400,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
