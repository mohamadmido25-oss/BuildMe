import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';

class AnalyticsTabs extends StatelessWidget {
  const AnalyticsTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.05),
        borderRadius: AppRadius.xl,
        border: Border.all(
          color: Colors.white.withOpacity(.06),
        ),
      ),
      child: Row(
        children: const [
          _TabItem(
            title: "Overview",
            selected: true,
          ),
          _TabItem(title: "Weekly"),
          _TabItem(title: "Monthly"),
          _TabItem(title: "Yearly"),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String title;
  final bool selected;

  const _TabItem({
    required this.title,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AnimatedContainer(
        duration: Duration(milliseconds: 250),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary
              : Colors.transparent,
          borderRadius: AppRadius.lg,
        ),
        child: Text(
          title,
          style: selected
              ? AppTextStyles.labelLarge.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          )
              : AppTextStyles.subtitleDark(
            AppTextStyles.labelLarge,
          ),
        ),
      ),
    );
  }
}