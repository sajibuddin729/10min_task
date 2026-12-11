import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_constants.dart';
import '../constants/custome_theme.dart';
import 'waiting_widget.dart';

/// Reusable network image with a shimmer placeholder and clean fallback icon.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.borderRadius,
    this.fit = BoxFit.cover,
  });

  final String url;
  final double? width;
  final double? height;
  final double? borderRadius;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? AppRadius.md.r;
    final palette = context.palette;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.network(
        url,
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return WaitingWidget(
            child: ShimmerBox(
              width: width ?? double.infinity,
              height: height ?? 48.h,
              radius: radius,
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => Container(
          width: width,
          height: height,
          alignment: Alignment.center,
          color: palette.primaryTint,
          child: Icon(
            Icons.image_not_supported_outlined,
            color: palette.primary,
            size: 20.r,
          ),
        ),
      ),
    );
  }
}
