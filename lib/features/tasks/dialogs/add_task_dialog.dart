import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../models/task_model.dart';
// تم تصحيح المسار ليتطابق مع شجرة ملفاتك
import '../../../shared/providers/task_provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_radius.dart';
import '../../../core/constants/app_spacing.dart';

class AddTaskDialog extends StatefulWidget {
  final TaskModel? task; // رجعنا استقبال المهمة عشان ندعم التعديل

  const AddTaskDialog({
    super.key,
    this.task,
  });

  @override
  State<AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<AddTaskDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descController;

  DateTime? _selectedDate;
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;
  TaskCategory _selectedCategory = TaskCategory.work;
  TaskRecurrence _selectedRecurrence = TaskRecurrence.none;
  String? _selectedLocation; // Home, Work, Gym

  // للتحقق هل نحن في وضع التعديل أم الإضافة
  bool get isEdit => widget.task != null;

  @override
  void initState() {
    super.initState();
    // تهيئة الحقول بالبيانات القديمة لو كنا في وضع التعديل
    _titleController = TextEditingController(text: widget.task?.title ?? "");
    _descController = TextEditingController(text: widget.task?.description ?? "");

    if (isEdit) {
      _selectedDate = widget.task?.dueDate;
      _selectedCategory = widget.task?.category ?? TaskCategory.work;
      _selectedRecurrence = widget.task?.recurrence ?? TaskRecurrence.none;
      _selectedLocation = widget.task?.locationTag;

      if (widget.task?.startTime != null) {
        _startTime = TimeOfDay.fromDateTime(widget.task!.startTime!);
      }
      if (widget.task?.endTime != null) {
        _endTime = TimeOfDay.fromDateTime(widget.task!.endTime!);
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _saveTask() {
    if (_formKey.currentState!.validate()) {
      final now = DateTime.now();

      DateTime? startDateTime;
      DateTime? endDateTime;

      if (_selectedDate != null) {
        if (_startTime != null) {
          startDateTime = DateTime(
            _selectedDate!.year,
            _selectedDate!.month,
            _selectedDate!.day,
            _startTime!.hour,
            _startTime!.minute,
          );
        }
        if (_endTime != null) {
          endDateTime = DateTime(
            _selectedDate!.year,
            _selectedDate!.month,
            _selectedDate!.day,
            _endTime!.hour,
            _endTime!.minute,
          );
        }
      }

      final provider = Provider.of<TaskProvider>(context, listen: false);

      if (isEdit) {
        // تحديث المهمة الحالية
        final updatedTask = widget.task!.copyWith(
          title: _titleController.text.trim(),
          description: _descController.text.trim().isEmpty ? null : _descController.text.trim(),
          dueDate: _selectedDate,
          startTime: startDateTime,
          endTime: endDateTime,
          category: _selectedCategory,
          recurrence: _selectedRecurrence,
          locationTag: _selectedLocation,
          isHabit: _selectedRecurrence != TaskRecurrence.none,
        );
        provider.updateTask(updatedTask);
      } else {
        // إضافة مهمة جديدة
        final newTask = TaskModel(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: _titleController.text.trim(),
          description: _descController.text.trim().isEmpty ? null : _descController.text.trim(),
          createdAt: now,
          dueDate: _selectedDate,
          startTime: startDateTime,
          endTime: endDateTime,
          category: _selectedCategory,
          recurrence: _selectedRecurrence,
          locationTag: _selectedLocation,
          isHabit: _selectedRecurrence != TaskRecurrence.none,
        );
        provider.addTask(newTask);
      }

      Navigator.pop(context);
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickTime({required bool isStart}) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: isStart
          ? (_startTime ?? TimeOfDay.now())
          : (_endTime ?? TimeOfDay.now()),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startTime = picked;
        } else {
          _endTime = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: AppRadius.xl),
      insetPadding: const EdgeInsets.all(AppSpacing.lg),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isEdit ? "Edit Mission" : "New Mission",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),

              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(hintText: "What do you want to achieve?"),
                validator: (val) => val == null || val.isEmpty ? "Required" : null,
              ),
              const SizedBox(height: AppSpacing.md),

              TextFormField(
                controller: _descController,
                decoration: const InputDecoration(hintText: "Details (Optional)"),
                maxLines: 3,
              ),
              const SizedBox(height: AppSpacing.lg),

              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.calendar_today, color: AppColors.primary),
                title: Text(_selectedDate == null ? "Select Date" : "${_selectedDate!.toLocal()}".split(' ')[0]),
                onTap: _pickDate,
              ),

              Row(
                children: [
                  Expanded(
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.access_time, color: AppColors.primary),
                      title: Text(_startTime == null ? "Start" : _startTime!.format(context)),
                      onTap: () => _pickTime(isStart: true),
                    ),
                  ),
                  Expanded(
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.timer_off_outlined, color: AppColors.primary),
                      title: Text(_endTime == null ? "End" : _endTime!.format(context)),
                      onTap: () => _pickTime(isStart: false),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.md),

              DropdownButtonFormField<TaskCategory>(
                value: _selectedCategory,
                decoration: const InputDecoration(labelText: "Category"),
                items: TaskCategory.values.map((cat) {
                  return DropdownMenuItem(
                    value: cat,
                    child: Text(cat.name.toUpperCase()),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedCategory = val);
                },
              ),

              const SizedBox(height: AppSpacing.md),

              DropdownButtonFormField<TaskRecurrence>(
                value: _selectedRecurrence,
                decoration: const InputDecoration(labelText: "Repeat"),
                items: TaskRecurrence.values.map((rec) {
                  return DropdownMenuItem(
                    value: rec,
                    child: Text(rec.name.toUpperCase()),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedRecurrence = val);
                },
              ),

              const SizedBox(height: AppSpacing.md),

              DropdownButtonFormField<String>(
                value: _selectedLocation,
                decoration: const InputDecoration(labelText: "Auto-check Location"),
                items: ["Home", "Work", "Gym"].map((loc) {
                  return DropdownMenuItem(
                    value: loc,
                    child: Text(loc),
                  );
                }).toList(),
                onChanged: (val) => setState(() => _selectedLocation = val),
              ),

              const SizedBox(height: AppSpacing.xl),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white70,
                        side: const BorderSide(color: Colors.white24),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: _saveTask,
                      child: Text(isEdit ? 'Update Mission' : 'Create Mission'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}