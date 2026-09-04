import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();
  
  static final FlutterTts _tts = FlutterTts();

  static Future<void> init() async {
    // تهيئة المناطق الزمنية
    tz.initializeTimeZones();

    // إعدادات الإشعارات التقليدية
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
    );

    await _notificationsPlugin.initialize(initializationSettings);

    // إعدادات صوت آسيا (TTS) بشكل ذكي
    try {
      final List<dynamic> voices = await _tts.getVoices;
      Map<dynamic, dynamic>? selectedVoice;
      
      for (var voice in voices) {
        final String locale = voice["locale"].toString().toLowerCase();
        final String name = voice["name"].toString().toLowerCase();
        
        if (locale.contains("ar-eg") || locale.contains("ar_eg")) {
          selectedVoice = voice;
          break; 
        }
        if (locale.startsWith("ar") && name.contains("female")) {
          selectedVoice = voice;
        }
      }

      if (selectedVoice != null) {
        await _tts.setVoice({
          "name": selectedVoice["name"],
          "locale": selectedVoice["locale"]
        });
      } else {
        await _tts.setLanguage("ar");
      }

      await _tts.setPitch(1.2); 
      await _tts.setSpeechRate(0.45);
      
    } catch (e) {
      print("❌ Error initializing Asia's voice: $e");
    }
  }

  static Future<void> speak(String text) async {
    if (text.isEmpty) return;
    await _tts.speak(text);
  }

  static Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    bool shouldSpeak = true,
  }) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'buildme_channel',
      'BuildMe Reminders',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await _notificationsPlugin.show(id, title, body, notificationDetails);

    if (shouldSpeak) {
      await speak("يا محمد، $title. $body");
    }
  }

  static Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    bool shouldSpeak = true,
  }) async {
    await _notificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledDate, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'buildme_scheduled_channel',
          'BuildMe Scheduled',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );

    // ملحوظة: الـ TTS لا يعمل في الخلفية العميقة بدون foreground service
    // لكنه سيعمل لو التطبيق مفتوح أو في الـ background البسيط
  }

  static Future<void> scheduleNagReminders({
    required int baseId,
    required String title,
    required String body,
    required DateTime startTime,
    int nagCount = 3,
    int intervalMinutes = 15,
  }) async {
    // 1. الإشعار الأول في الموعد
    await scheduleNotification(
      id: baseId,
      title: title,
      body: body,
      scheduledDate: startTime,
    );

    // 2. إشعارات المتابعة (Nag)
    for (int i = 1; i <= nagCount; i++) {
      final nagTime = startTime.add(Duration(minutes: i * intervalMinutes));
      if (nagTime.isAfter(DateTime.now())) {
        await scheduleNotification(
          id: baseId + i,
          title: "تذكير: $title",
          body: "لسه المهمة دي مخلصتش يا محمد، وراك حاجة؟ 😇",
          scheduledDate: nagTime,
        );
      }
    }
  }

  static Future<void> cancelNagReminders(int baseId, {int nagCount = 3}) async {
    for (int i = 0; i <= nagCount; i++) {
      await cancel(baseId + i);
    }
  }

  static Future<void> cancelAll() async {
    await _notificationsPlugin.cancelAll();
  }

  static Future<void> cancel(int id) async {
    await _notificationsPlugin.cancel(id);
  }
}