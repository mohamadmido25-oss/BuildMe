import 'package:flutter/material.dart';

class Habit {
  final String id;
  final String title;
  final String category;
  int streak;
  bool isCompletedToday;

  Habit({
    required this.id,
    required this.title,
    required this.category,
    this.streak = 0,
    this.isCompletedToday = false,
  });
}

class HabitProvider with ChangeNotifier {
  final List<Habit> _habits = [
    Habit(id: '1', title: 'جلسة تركيز ومذاكرة', category: 'تطوير', streak: 3),
    Habit(id: '2', title: 'شرب 2 لتر ماء', category: 'صحة', streak: 5),
    Habit(id: '3', title: 'تدوين 3 نعم (امتنان)', category: 'هدوء', streak: 2),
  ];

  List<Habit> get habits => _habits;

  void toggleHabit(String id) {
    final index = _habits.indexWhere((h) => h.id == id);
    if (index != -1) {
      _habits[index].isCompletedToday = !_habits[index].isCompletedToday;
      if (_habits[index].isCompletedToday) {
        _habits[index].streak += 1;
      } else {
        _habits[index].streak -= 1;
      }
      notifyListeners();
    }
  }
}
