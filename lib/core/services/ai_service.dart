import 'dart:typed_data';
import 'package:google_generative_ai/google_generative_ai.dart';

class AiService {
  // 🔑 استخدام مفتاحك الـ AQ مباشرة مع الموديل الجديد
  static const String _apiKey = 'AQ.Ab8RN6I74tHO2HqjtEGarE6Bpe-w0SC0MsPUhxoHgw1KLuh8rg';

  static final GenerativeModel _model = GenerativeModel(
    model: 'gemini-3.5-flash', // التحديث للموديل الأحدث في 2026
    apiKey: _apiKey,
  );

  static ChatSession startChat({List<Content>? history}) {
    return _model.startChat(history: history);
  }

  static Future<String?> sendMessage(ChatSession session, String message) async {
    try {
      final response = await session.sendMessage(Content.text(message));
      return response.text;
    } catch (e) {
      print('Gemini Error: $e');
      return 'خطأ في الاتصال: $e';
    }
  }

  static Future<String?> analyzeImage(Uint8List imageBytes, String prompt) async {
    try {
      final content = [
        Content.multi([
          TextPart(prompt),
          DataPart('image/jpeg', imageBytes),
        ])
      ];
      final response = await _model.generateContent(content);
      return response.text;
    } catch (e) {
      print('Gemini Vision Error: $e');
      return null;
    }
  }
}