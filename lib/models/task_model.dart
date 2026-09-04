// تعريف التصنيفات والتكرار عشان نستخدمها في كل التطبيق
enum TaskCategory { work, personal, health, learning, other }
enum TaskRecurrence { none, daily, weekly, monthly }

class TaskModel {
  final String id;
  final String title;
  final String? description;
  final DateTime createdAt;
  final DateTime? dueDate;
  final DateTime? startTime;
  final DateTime? endTime;
  final bool completed;
  final bool isHabit;
  final int priority;
  final int snoozeCount; // عداد التأجيل لآسيا
  final int streakCount; // عداد الاستمرارية (Streaks)
  final DateTime? lastCompletedAt; // تاريخ آخر إنجاز للعادة
  final String? locationTag; // وسم المكان (Home, Work, Gym)
  final TaskCategory category;
  final TaskRecurrence recurrence;

  TaskModel({
    required this.id,
    required this.title,
    this.description,
    required this.createdAt,
    this.dueDate,
    this.startTime,
    this.endTime,
    this.completed = false,
    this.isHabit = false,
    this.priority = 1,
    this.snoozeCount = 0,
    this.streakCount = 0,
    this.lastCompletedAt,
    this.locationTag,
    this.category = TaskCategory.other,
    this.recurrence = TaskRecurrence.none,
  });

  // دالة لنسخ المهمة مع تعديل بعض القيم
  TaskModel copyWith({
    String? title,
    String? description,
    DateTime? dueDate,
    DateTime? startTime,
    DateTime? endTime,
    bool? completed,
    bool? isHabit,
    int? priority,
    int? snoozeCount,
    int? streakCount,
    DateTime? lastCompletedAt,
    String? locationTag,
    TaskCategory? category,
    TaskRecurrence? recurrence,
  }) {
    return TaskModel(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      createdAt: createdAt,
      dueDate: dueDate ?? this.dueDate,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      completed: completed ?? this.completed,
      isHabit: isHabit ?? this.isHabit,
      priority: priority ?? this.priority,
      snoozeCount: snoozeCount ?? this.snoozeCount,
      streakCount: streakCount ?? this.streakCount,
      lastCompletedAt: lastCompletedAt ?? this.lastCompletedAt,
      locationTag: locationTag ?? this.locationTag,
      category: category ?? this.category,
      recurrence: recurrence ?? this.recurrence,
    );
  }

  // تحويل المهمة لـ Map عشان Hive يقدر يحفظها بسهولة
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      // تحويل التواريخ لنصوص
      'createdAt': createdAt.toIso8601String(),
      'dueDate': dueDate?.toIso8601String(),
      'startTime': startTime?.toIso8601String(),
      'endTime': endTime?.toIso8601String(),
      'lastCompletedAt': lastCompletedAt?.toIso8601String(),
      'completed': completed,
      'isHabit': isHabit,
      'priority': priority,
      'snoozeCount': snoozeCount,
      'streakCount': streakCount,
      'locationTag': locationTag,
      // تحويل الـ Enums لنصوص
      'category': category.name,
      'recurrence': recurrence.name,
    };
  }

  // قراءة المهمة من الـ Map اللي راجع من Hive
  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'],

      createdAt: map['createdAt'] != null ? DateTime.parse(map['createdAt']) : DateTime.now(),
      dueDate: map['dueDate'] != null ? DateTime.parse(map['dueDate']) : null,
      startTime: map['startTime'] != null ? DateTime.parse(map['startTime']) : null,
      endTime: map['endTime'] != null ? DateTime.parse(map['endTime']) : null,
      lastCompletedAt: map['lastCompletedAt'] != null ? DateTime.parse(map['lastCompletedAt']) : null,

      completed: map['completed'] ?? false,
      isHabit: map['isHabit'] ?? false,
      priority: (map['priority'] as num?)?.toInt() ?? 1,
      snoozeCount: (map['snoozeCount'] as num?)?.toInt() ?? 0,
      streakCount: (map['streakCount'] as num?)?.toInt() ?? 0,
      locationTag: map['locationTag'],

      // إرجاع النصوص لـ Enums مرة تانية
      category: TaskCategory.values.firstWhere(
            (e) => e.name == map['category'],
        orElse: () => TaskCategory.other,
      ),
      recurrence: TaskRecurrence.values.firstWhere(
            (e) => e.name == map['recurrence'],
        orElse: () => TaskRecurrence.none,
      ),
    );
  }
}