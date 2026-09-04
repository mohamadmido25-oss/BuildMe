import 'package:hive_flutter/hive_flutter.dart';

import '../../models/task_model.dart';

class StorageService {
  StorageService._();

  static const String taskBox = 'tasks_box';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(taskBox);
  }

  static Box get _box => Hive.box(taskBox);

  // ==========================
  // Save Tasks
  // ==========================

  static Future<void> saveTasks(List<TaskModel> tasks) async {
    final data = tasks.map((task) => task.toMap()).toList();

    await _box.put('tasks', data);
  }

  // ==========================
  // Load Tasks
  // ==========================

  static List<TaskModel> loadTasks() {
    final data = _box.get('tasks');

    if (data == null) return [];

    return List<Map<String, dynamic>>.from(
      data.map(
            (e) => Map<String, dynamic>.from(e),
      ),
    ).map((e) => TaskModel.fromMap(e)).toList();
  }

  // ==========================
  // InBody Data
  // ==========================

  static Future<void> saveInBody(Map<String, dynamic> data) async {
    await _box.put('latest_inbody', data);
  }

  static Map<String, dynamic>? loadInBody() {
    final data = _box.get('latest_inbody');
    if (data == null) return null;
    return Map<String, dynamic>.from(data);
  }

  // ==========================
  // Clear Tasks
  // ==========================

  static Future<void> clearTasks() async {
    await _box.delete('tasks');
  }
}