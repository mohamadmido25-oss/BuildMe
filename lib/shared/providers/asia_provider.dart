import 'dart:convert'; // استيراد json
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../../core/services/ai_service.dart';
import '../models/ai_message_model.dart';
import '../models/in_body_model.dart';
import 'task_provider.dart';
import 'health_provider.dart';

enum AsiaEmotion {
  neutral,
  happy,
  sad,
  angry,
  thinking,
  excited,
  greeting,
  laughing,
  surprised,
  confident,
  celebrating,
  motivating,
  empathetic,
  worried,
  serious,
  curious,
  sleepy,
  tired,
  proud,
  calm
}

class AsiaProvider extends ChangeNotifier {
  final List<AiMessageModel> _messages = [];
  bool _isTyping = false;
  AsiaEmotion _currentEmotion = AsiaEmotion.neutral;
  late ChatSession _chatSession;

  AsiaProvider() {
    _initChat();
  }

  List<AiMessageModel> get messages => List.unmodifiable(_messages);
  bool get isTyping => _isTyping;
  AsiaEmotion get currentEmotion => _currentEmotion;

  void _initChat() {
    _chatSession = AiService.startChat(
      history: [
        Content.text(
          "أنت 'آسيا'، مساعدة ذكية في تطبيق BuildMe. BuildMe هو نظام تشغيل للحياة يساعد المستخدمين على تنظيم المهام، بناء العادات، وتطوير الذات، ومتابعة الصحة (مثل شرب الماء وتحليل InBody). "
          "شخصيتك: مشجعة، إيجابية، ومنظمة جداً. ردي باللغة العربية بلهجة مصرية خفيفة وودودة. "
          "هدفك هو مساعدة المستخدم على الإنتاجية والاهتمام بصحته وتذكيره بمهامه بطريقة ذكية وغير مملة. "
          "عندما يرفع المستخدم صورة InBody، قومي بتحليلها بدقة واستخراج الوزن ونسبة الدهون والعضلات ومعدل الحرق، وقدمي نصيحة مخصصة.\n\n"
          "قاعدة هامة جداً: يجب أن تبدأي كل رد بكلمة واحدة تعبر عن شعورك بين قوسين مربعين من القائمة التالية فقط:\n"
          "[NEUTRAL], [HAPPY], [SAD], [ANGRY], [THINKING], [EXCITED], [GREETING], [LAUGHING], [SURPRISED], [CONFIDENT], [CELEBRATING], [MOTIVATING], [EMPATHETIC], [WORRIED], [SERIOUS], [CURIOUS], [SLEEPY], [TIRED], [PROUD], [CALM].",
        ),
        Content.model([
          TextPart("[GREETING] أهلاً بك! أنا آسيا، مساعدتك الشخصية في BuildMe. يلا بينا ننظم يومك ونحقق أهدافك سوا! 🚀"),
        ]),
      ],
    );

    _currentEmotion = AsiaEmotion.greeting;

    // إضافة الرسالة الترحيبية للقائمة
    _messages.add(
      AiMessageModel(
        text: "أهلاً بك! أنا آسيا، مساعدتك الشخصية في BuildMe. يلا بينا ننظم يومك ونحقق أهدافك سوا! 🚀",
        isUser: false,
        timestamp: DateTime.now(),
      ),
    );
  }

  String _buildTaskContext(TaskProvider taskProvider, HealthProvider healthProvider) {
    final tasks = taskProvider.tasks;
    final inBody = healthProvider.latestInBody;
    final buffer = StringBuffer();
    
    buffer.writeln("حالة المستخدم الحالية:");
    buffer.writeln("- إجمالي المهام: ${taskProvider.totalTasks}");
    buffer.writeln("- المهام المكتملة: ${taskProvider.completedCount}");
    buffer.writeln("- نسبة الإنجاز: ${(taskProvider.completionRate * 100).toStringAsFixed(1)}%");
    buffer.writeln("- شرب الماء: ${healthProvider.waterIntakeMl}/${healthProvider.dailyWaterGoalMl} ml (${(healthProvider.waterProgress * 100).toInt()}%)");
    
    if (inBody != null) {
      buffer.writeln("- آخر InBody: وزن ${inBody.weight}kg، دهون ${inBody.bodyFatPercentage}%، عضلات ${inBody.skeletalMuscleMass}kg.");
    }

    if (tasks.isNotEmpty) {
      buffer.writeln("\nقائمة المهام:");
      for (var task in tasks) {
        final status = task.completed ? "[مكتملة]" : "[منتظرة]";
        buffer.writeln("- ${task.title} $status");
      }
    } else {
      buffer.writeln("\nالمستخدم ليس لديه أي مهام مضافة حالياً.");
    }

    return buffer.toString();
  }

  void _parseEmotion(String response) {
    final regex = RegExp(r'^\[([A-Z]+)\]');
    final match = regex.firstMatch(response);
    if (match != null) {
      final tag = match.group(1);
      switch (tag) {
        case 'HAPPY': _currentEmotion = AsiaEmotion.happy; break;
        case 'SAD': _currentEmotion = AsiaEmotion.sad; break;
        case 'ANGRY': _currentEmotion = AsiaEmotion.angry; break;
        case 'THINKING': _currentEmotion = AsiaEmotion.thinking; break;
        case 'EXCITED': _currentEmotion = AsiaEmotion.excited; break;
        case 'GREETING': _currentEmotion = AsiaEmotion.greeting; break;
        case 'LAUGHING': _currentEmotion = AsiaEmotion.laughing; break;
        case 'SURPRISED': _currentEmotion = AsiaEmotion.surprised; break;
        case 'CONFIDENT': _currentEmotion = AsiaEmotion.confident; break;
        case 'CELEBRATING': _currentEmotion = AsiaEmotion.celebrating; break;
        case 'MOTIVATING': _currentEmotion = AsiaEmotion.motivating; break;
        case 'EMPATHETIC': _currentEmotion = AsiaEmotion.empathetic; break;
        case 'WORRIED': _currentEmotion = AsiaEmotion.worried; break;
        case 'SERIOUS': _currentEmotion = AsiaEmotion.serious; break;
        case 'CURIOUS': _currentEmotion = AsiaEmotion.curious; break;
        case 'SLEEPY': _currentEmotion = AsiaEmotion.sleepy; break;
        case 'TIRED': _currentEmotion = AsiaEmotion.tired; break;
        case 'PROUD': _currentEmotion = AsiaEmotion.proud; break;
        case 'CALM': _currentEmotion = AsiaEmotion.calm; break;
        default: _currentEmotion = AsiaEmotion.neutral;
      }
      notifyListeners();
    }
  }

  String _cleanResponse(String response) {
    return response.replaceFirst(RegExp(r'^\[[A-Z]+\]\s*'), '');
  }

  Future<void> sendChatMessage(String text, TaskProvider taskProvider, HealthProvider healthProvider) async {
    if (text.trim().isEmpty) return;

    _messages.add(
      AiMessageModel(
        text: text,
        isUser: true,
        timestamp: DateTime.now(),
      ),
    );
    _isTyping = true;
    _currentEmotion = AsiaEmotion.thinking;
    notifyListeners();

    final contextPrompt = _buildTaskContext(taskProvider, healthProvider);
    final fullPrompt = "السياق الحالي للمستخدم:\n$contextPrompt\n\nرسالة المستخدم: $text";

    final response = await AiService.sendMessage(_chatSession, fullPrompt);

    if (response != null) {
      _parseEmotion(response);
      _messages.add(
        AiMessageModel(
          text: _cleanResponse(response),
          isUser: false,
          timestamp: DateTime.now(),
        ),
      );
    }

    _isTyping = false;
    notifyListeners();
  }

  Future<void> analyzeInBodyImage(Uint8List imageBytes, HealthProvider healthProvider) async {
    _isTyping = true;
    _currentEmotion = AsiaEmotion.thinking;
    _messages.add(
      AiMessageModel(
        text: "[صورة InBody]",
        isUser: true,
        timestamp: DateTime.now(),
      ),
    );
    notifyListeners();

    const prompt = "حلل صورة الـ InBody هذه واستخرج القيم التالية بدقة: (الوزن الكلي، نسبة الدهون، الكتلة العضلية، معدل الحرق BMR). "
        "رد عليّ بجزئين:\n"
        "1. رسالة ودودة بلهجة مصرية تبدأ بـ [HAPPY] أو شعور مناسب.\n"
        "2. في نهاية الرد، ضع البيانات بتنسيق JSON هكذا: DATA:{\"weight\": 0.0, \"fat\": 0.0, \"muscle\": 0.0, \"bmr\": 0.0}";

    final response = await AiService.analyzeImage(imageBytes, prompt);

    if (response != null) {
      _parseEmotion(response);
      
      // استخراج الـ JSON وتحديث البيانات
      final jsonMatch = RegExp(r'DATA:(\{.*\})').firstMatch(response);
      if (jsonMatch != null) {
        try {
          final data = json.decode(jsonMatch.group(1)!);
          final model = InBodyModel(
            weight: (data['weight'] as num).toDouble(),
            bodyFatPercentage: (data['fat'] as num).toDouble(),
            skeletalMuscleMass: (data['muscle'] as num).toDouble(),
            bmr: (data['bmr'] as num).toDouble(),
            date: DateTime.now(),
          );
          await healthProvider.updateInBody(model);
        } catch (e) {
          print("JSON Parsing Error: $e");
        }
      }

      _messages.add(
        AiMessageModel(
          text: _cleanResponse(response).split("DATA:")[0].trim(),
          isUser: false,
          timestamp: DateTime.now(),
        ),
      );
    }

    _isTyping = false;
    notifyListeners();
  }

  Future<void> generateDailyPlan(TaskProvider taskProvider, HealthProvider healthProvider) async {
    final text = "ممكن تخططي لي يومي بناءً على المهام اللي ورايا وصحتي؟";
    await sendChatMessage(text, taskProvider, healthProvider);
  }

  // دالة لتحليل حالة المستخدم وإرجاع رسالة مناسبة من آسيا
  String getDailyMessage(TaskProvider taskProvider) {
    final tasks = taskProvider.tasks;
    final completedCount = taskProvider.completedCount;
    final completionRate = taskProvider.completionRate;
    final snoozedTasks = taskProvider.frequentlySnoozedTasks;
    final pendingTasks = taskProvider.pendingTasks;

    // 1. لو مفيش مهام خالص
    if (tasks.isEmpty) {
      return "صباح الفل! يوم جديد بفرص جديدة. يلا نخطط ليومك ونضيف أول مهمة.";
    }

    // 2. لو مخلص كل حاجة (100%)
    if (completionRate == 1.0 && tasks.isNotEmpty) {
      return "عاش جداً يا بطل! قفلت كل مهام اليوم، أنا فخورة بيك جداً. وقت الراحة دلوقتي! 🏆";
    }

    // 3. لو في مهام بتتأجل كتير (آسيا هتبدأ تشد عليك)
    if (snoozedTasks.isNotEmpty) {
      final snoozedTaskName = snoozedTasks.first.title;
      return "أنا ملاحظة إنك بتأجل مهمة '$snoozedTaskName' كتير! التردد بيسرق وقتك، خلصها دلوقتي وارتاح منها.";
    }

    // 4. لو لسه بيبدأ يومه ومخلصش حاجة
    if (completedCount == 0 && tasks.isNotEmpty) {
      return "عندنا ${tasks.length} مهام النهاردة. أنا واثقة إنك تقدر تخلصهم، ابدأ بأسهل واحدة عشان تكسر حاجز البداية.";
    }

    // 5. لو في نص الطريق (إنجاز متوسط)
    if (completionRate > 0.4 && completionRate < 1.0) {
      return "ممتاز! أنت خلصت $completedCount مهام وقطعت شوط كبير. كمل على نفس الحماس، فاضل ${pendingTasks.length} بس!";
    }

    // رسالة افتراضية
    return "أنا هنا بتابع تقدمك. ركز في مهامك وأنا واثقة إنك هتعمل شغل عظيم النهاردة!";
  }
}