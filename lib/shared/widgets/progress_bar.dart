import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';

class ProgressBar extends StatelessWidget {
  final double value;
  final double height;
  final Color? color;
  final Color? backgroundColor;

  const ProgressBar({
    super.key,
    required this.value,
    this.height = 10,
    this.color,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final progress = value.clamp(0.0, 1.0);

    return ClipRRect(
      borderRadius: AppRadius.pill,
      child: SizedBox(
        height: height,
        child: LinearProgressIndicator(
          value: progress,
          backgroundColor:
          backgroundColor ?? AppColors.darkSurface,
          valueColor: AlwaysStoppedAnimation<Color>(
            color ?? AppColors.primary,
          ),
        ),
      ),
    );
  }
}