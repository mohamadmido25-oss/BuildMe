import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_spacing.dart';
import '../../models/task_model.dart';
import '../../shared/providers/task_provider.dart';
import '../../shared/widgets/app_scaffold.dart';
import 'dialogs/add_task_dialog.dart';
import 'widgets/add_task_button.dart';
import 'widgets/completed_task_card.dart';
import 'widgets/progress_header.dart';
import 'widgets/task_card.dart';
import 'widgets/task_category_tabs.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  void _showEditTaskDialog(BuildContext context, TaskModel task) {
    showDialog(
      context: context,
      builder: (context) => AddTaskDialog(task: task),
    );
  }

  void _confirmDeleteTask(BuildContext context, TaskModel task) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text("Delete Task"),
        content: Text("Are you sure you want to delete '${task.title}'?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              await context.read<TaskProvider>().removeTask(task.id);
            },
            child: const Text(
              "Delete",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Consumer<TaskProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              const ProgressHeader(),
              const SizedBox(height: AppSpacing.lg),
              const TaskCategoryTabs(),
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child: provider.tasks.isEmpty
                    ? const Center(
                  child: Text(
                    "No Tasks Yet\nPress Add New Task",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18,
                    ),
                  ),
                )
                    : ListView.builder(
                  itemCount: provider.tasks.length,
                  itemBuilder: (context, index) {
                    final task = provider.tasks[index];

                    if (task.completed) {
                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: AppSpacing.md,
                        ),
                        child: CompletedTaskCard(
                          title: task.title,
                          subtitle: task.description ?? "",
                          onTap: () => _showEditTaskDialog(context, task),
                          onEdit: () => _showEditTaskDialog(context, task),
                          onDelete: () => _confirmDeleteTask(context, task),
                        ),
                      );
                    }

                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.md,
                      ),
                      child: TaskCard(
                        // التعديل: تمرير كائن task بالكامل بدلاً من المتغيرات المنفصلة
                        task: task,
                        onTap: () => _showEditTaskDialog(context, task),
                        onToggle: () => provider.toggleTask(task),
                        onEdit: () => _showEditTaskDialog(context, task),
                        onDelete: () => _confirmDeleteTask(context, task),
                      ),
                    );
                  },
                ),
              ),
              const AddTaskButton(),
            ],
          );
        },
      ),
    );
  }
}