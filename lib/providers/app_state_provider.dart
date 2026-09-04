import 'package:flutter/material.dart';

class TaskItem {
  final String id;
  final String title;
  final String description;
  final String category;
  final String time;
  final String priority;
  bool isCompleted;

  TaskItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.time,
    required this.priority,
    this.isCompleted = false,
  });
}

class AppStateProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.dark;
  String _locale = 'en';

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  String get locale => _locale;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setLocale(String langCode) {
    _locale = langCode;
    notifyListeners();
  }

  int _xp = 2450;
  final int _streak = 17;
  int _level = 8;

  int get xp => _xp;
  int get streak => _streak;
  int get level => _level;

  final List<TaskItem> _tasks = [
    TaskItem(
      id: '1',
      title: 'Workout',
      description: '45 min workout session',
      category: 'Health',
      time: '07:00 AM',
      priority: 'High',
      isCompleted: true,
    ),
    TaskItem(
      id: '2',
      title: 'Read 20 minutes',
      description: 'Read your book',
      category: 'Personal Growth',
      time: '10:30 AM',
      priority: 'Medium',
      isCompleted: false,
    ),
    TaskItem(
      id: '3',
      title: 'Finish Flutter Lesson',
      description: 'Complete animations chapter',
      category: 'Learning',
      time: '03:00 PM',
      priority: 'High',
      isCompleted: false,
    ),
  ];

  List<TaskItem> get tasks => _tasks;
  int get completedTasksCount => _tasks.where((t) => t.isCompleted).length;
  double get completionRate => _tasks.isEmpty ? 0 : completedTasksCount / _tasks.length;

  void toggleTask(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index].isCompleted = !_tasks[index].isCompleted;
      if (_tasks[index].isCompleted) {
        _xp += 50;
        if (_xp >= (_level * 350) + 1000) {
          _level += 1;
        }
      } else {
        _xp = (_xp >= 50) ? _xp - 50 : 0;
      }
      notifyListeners();
    }
  }

  void addTask(String title, String desc, String category, String time, String priority) {
    _tasks.add(
      TaskItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        description: desc,
        category: category,
        time: time,
        priority: priority,
        isCompleted: false,
      ),
    );
    _xp += 20;
    notifyListeners();
  }

  String tr(String key) {
    final Map<String, Map<String, String>> localized = {
      'Home': {'en': 'Home', 'ar': 'الرئيسية'},
      'Tasks': {'en': 'Tasks', 'ar': 'المهام'},
      'AI Coach': {'en': 'AI Coach', 'ar': 'آسيا'},
      'Safe Space': {'en': 'Safe Space', 'ar': 'مساحتي'},
      'Stats': {'en': 'Stats', 'ar': 'الإحصائيات'},
      'Profile': {'en': 'Profile', 'ar': 'حسابي'},
      'Good Morning': {'en': 'Good Morning,', 'ar': 'صباح الخير،'},
      'Start My Day': {'en': 'Start My Day', 'ar': 'ابدأ يومي'},
      'Today Plan': {'en': "Today's Plan", 'ar': 'خطة اليوم'},
      'Today Missions': {'en': "Today's Missions", 'ar': 'مهام اليوم'},
      'Day Streak': {'en': 'Day Streak', 'ar': 'أيام متتالية'},
      'Add New Task': {'en': 'Add New Task', 'ar': 'إضافة مهمة جديدة'},
      'Theme': {'en': 'Theme', 'ar': 'المظهر'},
      'Language': {'en': 'Language', 'ar': 'اللغة'},
      'Upgrade': {'en': 'Upgrade', 'ar': 'ترقية'},
    };
    return localized[key]?[_locale] ?? key;
  }
}
