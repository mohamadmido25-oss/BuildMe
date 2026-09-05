import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';

enum TaskTabFilter { today, upcoming, completed, habits }

class TaskCategoryTabs extends StatelessWidget {
  final TaskTabFilter selectedFilter;
  final ValueChanged<TaskTabFilter> onFilterChanged;

  const TaskCategoryTabs({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _Tab(
            title: "Today",
            selected: selectedFilter == TaskTabFilter.today,
            onTap: () => onFilterChanged(TaskTabFilter.today),
          ),
          const SizedBox(width: AppSpacing.sm),
          _Tab(
            title: "Upcoming",
            selected: selectedFilter == TaskTabFilter.upcoming,
            onTap: () => onFilterChanged(TaskTabFilter.upcoming),
          ),
          const SizedBox(width: AppSpacing.sm),
          _Tab(
            title: "Completed",
            selected: selectedFilter == TaskTabFilter.completed,
            onTap: () => onFilterChanged(TaskTabFilter.completed),
          ),
          const SizedBox(width: AppSpacing.sm),
          _Tab(
            title: "Habits",
            selected: selectedFilter == TaskTabFilter.habits,
            onTap: () => onFilterChanged(TaskTabFilter.habits),
          ),
        ],
      ),
    );
  }
}

class _Tab extends StatelessWidget {
  final String title;
  final bool selected;
  final VoidCallback onTap;

  const _Tab({
    required this.title,
    this.selected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.pill,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.white.withOpacity(0.06),
          borderRadius: AppRadius.pill,
          border: Border.all(
            color: selected ? AppColors.primary : Colors.white10,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: selected ? Colors.white : Colors.white70,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
