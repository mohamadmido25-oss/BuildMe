import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import 'calendar_button.dart';
import 'filter_button.dart';

class AnalyticsHeader extends StatelessWidget {
  const AnalyticsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Analytics",
                style: AppTextStyles.onDark(
                  AppTextStyles.headlineLarge,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "Track your productivity",
                style: AppTextStyles.subtitleDark(
                  AppTextStyles.bodyMedium,
                ),
              ),
            ],
          ),
        ),
        const CalendarButton(),
        const SizedBox(width: AppSpacing.md),
        const FilterButton(),
      ],
    );
  }
}