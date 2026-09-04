import 'package:hive_flutter/hive_flutter.dart';

import '../models/task_model.dart';

class TaskRepository {
  // اسم الصندوق (الجدول) اللي هنحفظ فيه المهام
  static const String _boxName = 'tasks_box';

  // دالة مساعدة لفتح الصندوق أو استدعائه لو مفتوح
  Future<Box> _getBox() async {
    if (Hive.isBoxOpen(_boxName)) {
      return Hive.box(_boxName);
    }
    return await Hive.openBox(_boxName);
  }

  // جلب كل المهام من قاعدة البيانات
  Future<List<TaskModel>> getTasks() async {
    final box = await _getBox();
    final List<TaskModel> tasks = [];

    for (var key in box.keys) {
      final map = box.get(key);
      if (map != null) {
        // تحويل البيانات الراجعة من Hive لـ Map صريح عشان الـ fromMap يقرأها صح
        final Map<String, dynamic> typedMap = Map<String, dynamic>.from(map as Map);
        tasks.add(TaskModel.fromMap(typedMap));
      }
    }

    return tasks;
  }

  // إضافة مهمة جديدة
  Future<void> addTask(TaskModel task) async {
    final box = await _getBox();
    // بنستخدم الـ id كمفتاح عشان يسهل علينا التعديل والحذف بعدين
    await box.put(task.id, task.toMap());
  }

  // تعديل مهمة موجودة
  Future<void> updateTask(TaskModel task) async {
    final box = await _getBox();
    await box.put(task.id, task.toMap());
  }

  // حذف مهمة
  Future<void> deleteTask(String id) async {
    final box = await _getBox();
    await box.delete(id);
  }

  // حذف كل المهام (تصفير)
  Future<void> clearTasks() async {
    final box = await _getBox();
    await box.clear();
  }
}