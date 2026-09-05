import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';

class AnalyticsTabs extends StatefulWidget {
  final ValueChanged<int>? onTabChanged;

  const AnalyticsTabs({super.key, this.onTabChanged});

  @override
  State<AnalyticsTabs> createState() => _AnalyticsTabsState();
}

class _AnalyticsTabsState extends State<AnalyticsTabs> {
  int _selectedIndex = 0;

  final List<String> _tabs = ["Overview", "Weekly", "Monthly", "Yearly"];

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
        children: List.generate(_tabs.length, (index) {
          final isSelected = _selectedIndex == index;
          return Expanded(
            child: InkWell(
              onTap: () {
                setState(() => _selectedIndex = index);
                widget.onTabChanged?.call(index);
              },
              borderRadius: AppRadius.lg,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  borderRadius: AppRadius.lg,
                ),
                child: Text(
                  _tabs[index],
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white70,
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
