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
  // Water Persistence
  // ==========================
  static Future<void> saveWater(int amountMl) async {
    await _box.put('water_intake_ml', amountMl);
    await _box.flush();
  }

  static int loadWater() {
    if (!Hive.isBoxOpen(taskBox)) return 0;
    return _box.get('water_intake_ml', defaultValue: 0) as int;
  }

  // ==========================
  // InBody Data
  // ==========================
  static Future<void> saveInBody(Map<String, dynamic> data) async {
    await _box.put('latest_inbody', data);
    await _box.flush();
  }

  static Map<String, dynamic>? loadInBody() {
    if (!Hive.isBoxOpen(taskBox)) return null;
    final data = _box.get('latest_inbody');
    if (data == null) return null;
    return Map<String, dynamic>.from(data as Map);
  }
}
