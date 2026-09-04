import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';

class TaskCategoryTabs extends StatelessWidget {
  const TaskCategoryTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: const [
          _Tab(
            title: "Today",
            selected: true,
          ),

          SizedBox(width: AppSpacing.sm),

          _Tab(
            title: "Upcoming",
          ),

          SizedBox(width: AppSpacing.sm),

          _Tab(
            title: "Completed",
          ),

          SizedBox(width: AppSpacing.sm),

          _Tab(
            title: "Habits",
          ),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  final String title;
  final bool selected;

  const _Tab({
    required this.title,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.primary
            : Colors.white.withOpacity(.05),
        borderRadius: AppRadius.xl,
        border: Border.all(
          color: selected
              ? AppColors.primary
              : Colors.white.withOpacity(.08),
        ),
      ),
      child: Text(
        title,
        style: TextStyle(
          color: Colors.white,
          fontWeight:
          selected ? FontWeight.bold : FontWeight.w500,
        ),
      ),
    );
  }
}