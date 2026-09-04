import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class CircularProgress extends StatelessWidget {
  final double value;
  final double size;
  final double strokeWidth;
  final Widget? child;
  final Color? progressColor;
  final Color? backgroundColor;

  const CircularProgress({
    super.key,
    required this.value,
    this.size = 90,
    this.strokeWidth = 8,
    this.child,
    this.progressColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final progress = value.clamp(0.0, 1.0);

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: 1,
              strokeWidth: strokeWidth,
              valueColor: AlwaysStoppedAnimation(
                backgroundColor ?? AppColors.darkSurface,
              ),
            ),
          ),

          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: progress,
              strokeWidth: strokeWidth,
              strokeCap: StrokeCap.round,
              valueColor: AlwaysStoppedAnimation(
                progressColor ?? AppColors.primary,
              ),
              backgroundColor: Colors.transparent,
            ),
          ),

          child ?? const SizedBox(),
        ],
      ),
    );
  }
}