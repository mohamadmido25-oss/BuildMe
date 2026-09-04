import 'package:flutter/material.dart';

import '../../../models/task_model.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../shared/widgets/glass_card.dart';

class TaskCard extends StatelessWidget {
  final TaskModel task; // نستقبل الموديل بالكامل بدلاً من نصوص متفرقة

  final VoidCallback? onTap;
  final VoidCallback? onToggle;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const TaskCard({
    super.key,
    required this.task,
    this.onTap,
    this.onToggle,
    this.onEdit,
    this.onDelete,
  });

  // دوال مساعدة لاستخراج الأيقونات والألوان بناءً على التصنيف
  IconData _getCategoryIcon(TaskCategory category) {
    switch (category) {
      case TaskCategory.work: return Icons.work_outline;
      case TaskCategory.personal: return Icons.person_outline;
      case TaskCategory.health: return Icons.favorite_border;
      case TaskCategory.learning: return Icons.menu_book_outlined;
      case TaskCategory.other: return Icons.label_outline;
    }
  }

  Color _getCategoryColor(TaskCategory category) {
    switch (category) {
      case TaskCategory.work: return Colors.blueAccent;
      case TaskCategory.personal: return Colors.orangeAccent;
      case TaskCategory.health: return Colors.redAccent;
      case TaskCategory.learning: return Colors.greenAccent;
      case TaskCategory.other: return Colors.grey;
    }
  }

  // دالة مساعدة لتنسيق الوقت
  String _formatTime(BuildContext context, DateTime? time) {
    if (time == null) return "";
    return TimeOfDay.fromDateTime(time).format(context);
  }

  @override
  Widget build(BuildContext context) {
    final bool isCompleted = task.completed;
    final String startTimeStr = _formatTime(context, task.startTime);
    final String endTimeStr = _formatTime(context, task.endTime);
    final bool hasTime = startTimeStr.isNotEmpty || endTimeStr.isNotEmpty;

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: GlassCard(
        child: Row(
          children: [
            // زر الإنجاز (Checkbox)
            GestureDetector(
              onTap: onToggle,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCompleted ? AppColors.primary : Colors.transparent,
                  border: Border.all(
                    color: isCompleted ? AppColors.primary : Colors.white38,
                    width: 2,
                  ),
                ),
                child: isCompleted
                    ? const Icon(Icons.check, color: Colors.white, size: 18)
                    : null,
              ),
            ),

            const SizedBox(width: AppSpacing.lg),

            // تفاصيل المهمة
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // العنوان + أيقونة التكرار (لو موجودة)
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          task.title,
                          style: AppTextStyles.onDark(
                            AppTextStyles.titleMedium,
                          ).copyWith(
                            decoration: isCompleted
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),
                      ),
                      if (task.recurrence != TaskRecurrence.none)
                        const Icon(
                          Icons.repeat_rounded,
                          color: AppColors.primary,
                          size: 16,
                        ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // شريط التفاصيل (الوصف، الوقت، التصنيف)
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      // عرض التصنيف (Category)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _getCategoryIcon(task.category),
                            color: _getCategoryColor(task.category),
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            task.category.name.toUpperCase(),
                            style: AppTextStyles.subtitleDark(
                              AppTextStyles.bodySmall,
                            ).copyWith(
                              fontSize: 10,
                              color: _getCategoryColor(task.category),
                            ),
                          ),
                        ],
                      ),

                      // عرض الوقت (Timeblocking)
                      if (hasTime) ...[
                        Text(
                          "•",
                          style: TextStyle(color: Colors.white.withOpacity(0.3)),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.access_time, color: Colors.white54, size: 12),
                            const SizedBox(width: 4),
                            Text(
                              startTimeStr.isNotEmpty && endTimeStr.isNotEmpty
                                  ? "$startTimeStr - $endTimeStr"
                                  : (startTimeStr.isNotEmpty ? startTimeStr : endTimeStr),
                              style: AppTextStyles.subtitleDark(AppTextStyles.bodySmall).copyWith(
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),

                  // عرض الوصف لو موجود
                  if (task.description != null && task.description!.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      task.description!,
                      style: AppTextStyles.subtitleDark(AppTextStyles.bodySmall),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),

            // قائمة التعديل والحذف
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert_rounded, color: Colors.white38),
              onSelected: (value) {
                switch (value) {
                  case "edit": onEdit?.call(); break;
                  case "delete": onDelete?.call(); break;
                }
              },
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: "edit",
                  child: Row(
                    children: [
                      Icon(Icons.edit_outlined),
                      SizedBox(width: 10),
                      Text("Edit"),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: "delete",
                  child: Row(
                    children: [
                      Icon(Icons.delete_outline, color: Colors.red),
                      SizedBox(width: 10),
                      Text("Delete", style: TextStyle(color: Colors.red)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}