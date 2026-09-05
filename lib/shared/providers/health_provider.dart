import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../core/services/storage_service.dart';
import '../../core/services/database_service.dart';
import '../../core/services/health_connector_service.dart';
import '../../core/services/notification_service.dart';
import '../models/in_body_model.dart';

class HealthProvider extends ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  int _waterIntakeMl = 0;
  final int _dailyWaterGoalMl = 2000;
  int _steps = 0;
  InBodyModel? _latestInBody;
  bool _waterRemindersEnabled = true;

  HealthProvider() {
    _loadData();
    syncWithWearable(); // مزامنة تلقائية عند التشغيل
    _setupWaterReminders();
  }

  int get waterIntakeMl => _waterIntakeMl;
  int get dailyWaterGoalMl => _dailyWaterGoalMl;
  int get steps => _steps;
  InBodyModel? get latestInBody => _latestInBody;
  bool get waterRemindersEnabled => _waterRemindersEnabled;

  double get waterProgress => (_waterIntakeMl / _dailyWaterGoalMl).clamp(0.0, 1.0);

  Future<void> syncFromCloud() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final healthData = await _dbService.fetchData(
      userId: user.uid,
      collection: 'health',
    );

    for (var doc in healthData) {
      if (doc['weight'] != null) {
        _latestInBody = InBodyModel.fromMap(doc);
        await StorageService.saveInBody(doc);
      }
    }

    notifyListeners();
  }

  void _setupWaterReminders() {
    if (_waterRemindersEnabled) {
      final now = DateTime.now();
      for (int i = 1; i <= 8; i++) {
        final scheduledTime = now.add(Duration(hours: i * 2));
        if (scheduledTime.hour < 22) {
          NotificationService.scheduleNotification(
            id: 200 + i,
            title: "وقت شرب الماء 🥤",
            body: "آسيا بتقولك متنساش تشرب ميه عشان تفضل مركز ومصحصح!",
            scheduledDate: scheduledTime,
          );
        }
      }
    }
  }

  void toggleWaterReminders(bool value) {
    _waterRemindersEnabled = value;
    if (!value) {
      // إلغاء تذكيرات الماء (تحتاج لمنطق في NotificationService)
    } else {
      _setupWaterReminders();
    }
    notifyListeners();
  }

  Future<void> syncWithWearable() async {
    final stats = await HealthConnectorService.fetchDailyStats();
    if (stats.containsKey('steps')) {
      _steps = stats['steps'];
      notifyListeners();
    }
  }

  void _loadData() {
    _waterIntakeMl = StorageService.loadWater();
    final inBodyData = StorageService.loadInBody();
    if (inBodyData != null) {
      _latestInBody = InBodyModel.fromMap(inBodyData);
    }
  }

  Future<void> updateInBody(InBodyModel model) async {
    _latestInBody = model;
    await StorageService.saveInBody(model.toMap());

    // Cloud Sync
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      await _dbService.syncData(
        userId: user.uid,
        collection: 'health',
        docId: 'latest_inbody',
        data: model.toMap(),
      );
    }
    notifyListeners();
  }

  void addWater(int amountMl) {
    _waterIntakeMl += amountMl;
    StorageService.saveWater(_waterIntakeMl);
    notifyListeners();
  }

  void resetWater() {
    _waterIntakeMl = 0;
    StorageService.saveWater(0);
    notifyListeners();
  }
}