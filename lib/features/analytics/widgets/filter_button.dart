import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';

class FilterButton extends StatelessWidget {
  const FilterButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(.12),
        borderRadius: AppRadius.lg,
        border: Border.all(
          color: AppColors.primary.withOpacity(.25),
        ),
      ),
      child: const Icon(
        Icons.tune_rounded,
        color: AppColors.primary,
        size: 22,
      ),
    );
  }
}