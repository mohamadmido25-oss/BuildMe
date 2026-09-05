import 'package:hive_flutter/hive_flutter.dart';
import '../models/task_model.dart';

class TaskRepository {
  static const String _boxName = 'tasks_box';

  Future<Box> _getBox() async {
    if (Hive.isBoxOpen(_boxName)) {
      return Hive.box(_boxName);
    }
    return await Hive.openBox(_boxName);
  }

  Future<List<TaskModel>> getTasks() async {
    final box = await _getBox();
    final List<TaskModel> tasks = [];

    for (var key in box.keys) {
      // تجنب قراءة المفاتيح الخاصة بالماء والبيانات الأخرى
      if (key == 'water_intake_ml' || key == 'latest_inbody' || key == 'tasks') {
        continue;
      }
      final map = box.get(key);
      if (map != null && map is Map) {
        final Map<String, dynamic> typedMap = Map<String, dynamic>.from(map);
        tasks.add(TaskModel.fromMap(typedMap));
      }
    }

    return tasks;
  }

  Future<void> addTask(TaskModel task) async {
    final box = await _getBox();
    await box.put(task.id, task.toMap());
    await box.flush();
  }

  Future<void> updateTask(TaskModel task) async {
    final box = await _getBox();
    await box.put(task.id, task.toMap());
    await box.flush();
  }

  Future<void> deleteTask(String id) async {
    final box = await _getBox();
    await box.delete(id);
    await box.flush();
  }

  Future<void> clearTasks() async {
    final box = await _getBox();
    final keysToDelete = box.keys.where((k) => k != 'water_intake_ml' && k != 'latest_inbody').toList();
    await box.deleteAll(keysToDelete);
    await box.flush();
  }
}
