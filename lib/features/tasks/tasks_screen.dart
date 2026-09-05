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

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  TaskTabFilter _currentFilter = TaskTabFilter.today;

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
        backgroundColor: const Color(0xFF1E1E2E),
        title: const Text("Delete Task", style: TextStyle(color: Colors.white)),
        content: Text("Are you sure you want to delete '${task.title}'?", style: const TextStyle(color: Colors.white70)),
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
            child: const Text("Delete", style: TextStyle(color: Colors.redAccent)),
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
          final now = DateTime.now();
          List<TaskModel> displayedTasks;

          switch (_currentFilter) {
            case TaskTabFilter.today:
              displayedTasks = provider.pendingTasks;
              break;
            case TaskTabFilter.upcoming:
              displayedTasks = provider.tasks.where((t) => !t.completed && t.startTime != null && t.startTime!.isAfter(now)).toList();
              if (displayedTasks.isEmpty) {
                displayedTasks = provider.pendingTasks;
              }
              break;
            case TaskTabFilter.completed:
              displayedTasks = provider.completedTasks;
              break;
            case TaskTabFilter.habits:
              displayedTasks = provider.tasks.where((t) => t.isHabit).toList();
              break;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ProgressHeader(),
                const SizedBox(height: AppSpacing.lg),
                TaskCategoryTabs(
                  selectedFilter: _currentFilter,
                  onFilterChanged: (filter) {
                    setState(() {
                      _currentFilter = filter;
                    });
                  },
                ),
                const SizedBox(height: AppSpacing.xl),
                const AddTaskButton(),
                const SizedBox(height: AppSpacing.xl),

                if (displayedTasks.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Center(
                      child: Column(
                        children: [
                          Icon(
                            _currentFilter == TaskTabFilter.completed ? Icons.done_all_rounded : Icons.inbox_rounded,
                            size: 50,
                            color: Colors.white30,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _currentFilter == TaskTabFilter.completed
                                ? "No completed tasks yet. Finish a task today!"
                                : "No tasks found in this section.",
                            style: const TextStyle(color: Colors.white54),
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: displayedTasks.length,
                    separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.md),
                    itemBuilder: (context, index) {
                      final task = displayedTasks[index];
                      if (task.completed) {
                        return CompletedTaskCard(
                          title: task.title,
                          subtitle: task.description ?? 'Completed mission',
                          onTap: () => provider.toggleTask(task),
                          onDelete: () => _confirmDeleteTask(context, task),
                        );
                      }
                      return InkWell(
                        onTap: () => _showEditTaskDialog(context, task),
                        child: TaskCard(
                          task: task,
                          onToggle: () => provider.toggleTask(task),
                          onDelete: () => _confirmDeleteTask(context, task),
                        ),
                      );
                    },
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
