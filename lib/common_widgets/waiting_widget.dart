import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../constants/custome_theme.dart';

/// Shimmer wrapper using the theme skeleton colours (light & dark).
class WaitingWidget extends StatelessWidget {
  const WaitingWidget({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Shimmer.fromColors(
      baseColor: palette.skeletonBase,
      highlightColor: palette.skeletonHighlight,
      period: const Duration(milliseconds: 1300),
      child: child,
    );
  }
}

/// A plain rounded block used inside [WaitingWidget].
class ShimmerBox extends StatelessWidget {
  const ShimmerBox({
    super.key,
    required this.width,
    required this.height,
    this.radius = 8,
  });

  final double width;
  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: context.palette.skeletonBase,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
