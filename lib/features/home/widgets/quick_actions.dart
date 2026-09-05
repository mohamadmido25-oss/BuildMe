import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';
import 'quick_action_item.dart';
import '../../../shared/providers/app_provider.dart';
import '../../tasks/dialogs/add_task_dialog.dart';
import '../../focus/focus_screen.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {
    final appProvider = context.read<AppProvider>();

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Quick Actions",
            style: AppTextStyles.onDark(
              AppTextStyles.headlineSmall,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Row(
            children: [
              QuickActionItem(
                icon: Icons.add_task_rounded,
                title: "Add Task",
                color: AppColors.primary,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => const AddTaskDialog(),
                  );
                },
              ),
              const SizedBox(width: AppSpacing.lg),
              QuickActionItem(
                icon: Icons.auto_awesome_rounded,
                title: "Ask Asia",
                color: Colors.purple,
                onTap: () => appProvider.setTab(2), // الانتقال لتبويب آسيا
              ),
              const SizedBox(width: AppSpacing.lg),
              QuickActionItem(
                icon: Icons.timer_rounded,
                title: "Focus Mode",
                color: Colors.orangeAccent,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const FocusScreen()),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
