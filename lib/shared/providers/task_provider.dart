import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/task_model.dart';
import '../../repositories/task_repository.dart';
import '../../core/services/database_service.dart';
import '../../core/services/notification_service.dart';
import '../../core/services/geofence_service.dart';
import 'user_provider.dart';

import 'package:intl/intl.dart';
import '../../core/services/prayer_service.dart';

class TaskProvider extends ChangeNotifier {
  final TaskRepository _repository = TaskRepository();
  final DatabaseService _dbService = DatabaseService();
  UserProvider? _userProvider;

  List<TaskModel> _tasks = [];

  // الـ Constructor اللي بيحمل المهام أول ما التطبيق يفتح
  TaskProvider() {
    loadTasks();
  }

  List<TaskModel> get tasks => List.unmodifiable(_tasks);

  List<TaskModel> get completedTasks =>
      _tasks.where((e) => e.completed).toList();

  List<TaskModel> get pendingTasks {
    final list = _tasks.where((e) => !e.completed).toList();
    // ترتيب حسب الأولوية (الأهم فوق)
    list.sort((a, b) => b.priority.compareTo(a.priority));
    return list;
  }

  List<TaskModel> get frequentlySnoozedTasks =>
      _tasks.where((e) => e.snoozeCount >= 3).toList();

  int get totalTasks => _tasks.length;

  int get completedCount => completedTasks.length;

  double get completionRate {
    if (_tasks.isEmpty) return 0;
    return completedCount / totalTasks;
  }

  int get globalStreak {
    if (_tasks.isEmpty) return 0;
    final habitStreaks = _tasks.where((e) => e.isHabit).map((e) => e.streakCount);
    if (habitStreaks.isEmpty) return 0;
    return habitStreaks.reduce((a, b) => a > b ? a : b);
  }

  void updateProviders(UserProvider up) {
    _userProvider = up;
  }

  Future<void> loadTasks() async {
    _tasks = await _repository.getTasks();
    await generatePrayerTasks(); // توليد مهام الصلاة
    _rescheduleAllNotifications();
    _reRegisterAllGeofences();
    notifyListeners();
  }

  Future<void> generatePrayerTasks() async {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final prayers = PrayerService.getTodayPrayers();
    
    bool added = false;
    for (var prayer in prayers) {
      final prayerId = "prayer_${today}_${prayer['name']}";
      
      // التأكد إن الصلاة مضافتش قبل كده النهاردة
      if (!_tasks.any((t) => t.id == prayerId)) {
        final task = TaskModel(
          id: prayerId,
          title: prayer['name'],
          description: "صلاة ${prayer['name']} في وقتها",
          createdAt: DateTime.now(),
          startTime: prayer['time'],
          priority: 5, // أعلى أولوية
          isHabit: true,
          category: TaskCategory.other,
        );
        _tasks.add(task);
        await _repository.addTask(task);
        added = true;
      }
    }
    if (added) notifyListeners();
  }

  void _reRegisterAllGeofences() {
    if (_userProvider?.user == null) return;
    
    final places = _userProvider!.user!.places;
    for (var task in _tasks) {
      if (!task.completed && task.locationTag != null) {
        final placeCoords = places[task.locationTag];
        if (placeCoords != null) {
          GeofenceService.registerZone(
            id: task.locationTag!,
            lat: placeCoords['lat']!,
            lng: placeCoords['lng']!,
          );
        }
      }
    }
  }

  Future<void> syncFromCloud() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final cloudTasksData = await _dbService.fetchData(
      userId: user.uid,
      collection: 'tasks',
    );

    final cloudTasks = cloudTasksData.map((e) => TaskModel.fromMap(e)).toList();

    // تحديث Hive بالبيانات السحابية
    await _repository.clearTasks();
    for (var task in cloudTasks) {
      await _repository.addTask(task);
    }

    await loadTasks();
  }

  void _rescheduleAllNotifications() {
    NotificationService.cancelAll();
    for (var task in _tasks) {
      if (!task.completed && task.startTime != null) {
        if (task.startTime!.isAfter(DateTime.now())) {
          // استخدام نظام الـ Nag لكل المهام ذات الموعد
          NotificationService.scheduleNagReminders(
            baseId: task.id.hashCode,
            title: task.title,
            body: task.priority == 5 ? "الأذان أذن، قوم صلي يا بطل! ✨" : "حان موعد تنفيذ مهمتك يا بطل!",
            startTime: task.startTime!,
          );
        } else if (task.startTime!.add(const Duration(minutes: 45)).isAfter(DateTime.now())) {
          // لو الموعد فات من أقل من 45 دقيقة، لسه نقدر نبعت باقي الـ Nags
          NotificationService.scheduleNagReminders(
            baseId: task.id.hashCode,
            title: task.title,
            body: task.priority == 5 ? "الأذان أذن، قوم صلي يا بطل! ✨" : "حان موعد تنفيذ مهمتك يا بطل!",
            startTime: task.startTime!,
          );
        }
      }
    }
  }

  Future<void> addTask(TaskModel task) async {
    await _repository.addTask(task);
    
    // Cloud Sync
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await _dbService.syncData(
        userId: user.uid,
        collection: 'tasks',
        docId: task.id,
        data: task.toMap(),
      );
    }
    
    await loadTasks();
  }

  Future<void> updateTask(TaskModel task) async {
    await _repository.updateTask(task);

    // Cloud Sync
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await _dbService.syncData(
        userId: user.uid,
        collection: 'tasks',
        docId: task.id,
        data: task.toMap(),
      );
    }

    await loadTasks();
  }

  Future<void> removeTask(String id) async {
    await _repository.deleteTask(id);

    // Cloud Sync
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await _dbService.deleteData(
        userId: user.uid,
        collection: 'tasks',
        docId: id,
      );
    }

    await loadTasks();
  }

  Future<void> toggleTask(TaskModel task) async {
    bool newStatus = !task.completed;
    int newStreak = task.streakCount;
    DateTime? newLastCompleted = task.lastCompletedAt;

    if (newStatus) {
      // إلغاء كل التنبيهات المتعلقة بهذه المهمة فور انتهائها
      NotificationService.cancelNagReminders(task.id.hashCode);

      if (task.isHabit) {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);

        if (task.lastCompletedAt == null) {
          newStreak = 1;
          newLastCompleted = today;
        } else {
          final lastDate = DateTime(
            task.lastCompletedAt!.year,
            task.lastCompletedAt!.month,
            task.lastCompletedAt!.day,
          );
          final difference = today.difference(lastDate).inDays;

          if (difference == 1) {
            newStreak += 1;
            newLastCompleted = today;
          } else if (difference > 1) {
            newStreak = 1;
            newLastCompleted = today;
          }
        }
      }
    } else {
      // لو المستخدم لغى الـ Complete، نرجع نجدول التنبيهات لو لسه وقتها مجاش
      if (task.startTime != null && task.startTime!.add(const Duration(minutes: 45)).isAfter(DateTime.now())) {
        NotificationService.scheduleNagReminders(
          baseId: task.id.hashCode,
          title: task.title,
          body: task.priority == 5 ? "الأذان أذن، قوم صلي يا بطل! ✨" : "حان موعد تنفيذ مهمتك يا بطل!",
          startTime: task.startTime!,
        );
      }
    }

    final updated = task.copyWith(
      completed: newStatus,
      streakCount: newStreak,
      lastCompletedAt: newLastCompleted,
    );

    await updateTask(updated);
  }

  Future<void> clearTasks() async {
    await _repository.clearTasks();
    await loadTasks();
  }
}