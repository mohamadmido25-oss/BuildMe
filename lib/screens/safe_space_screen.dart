import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';

class SafeSpaceScreen extends StatefulWidget {
  const SafeSpaceScreen({super.key});

  @override
  State<SafeSpaceScreen> createState() => _SafeSpaceScreenState();
}

class _SafeSpaceScreenState extends State<SafeSpaceScreen> {
  final TextEditingController _thoughtController = TextEditingController();
  final List<String> _gratitudeList = [];

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppStateProvider>(context);
    final isDark = app.isDarkMode;
    final cardBg = isDark ? const Color(0xFF14131D) : Colors.white;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          app.locale == 'ar' ? 'مساحتي الآمنة' : 'Safe Space',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // كارت التخلص من الأفكار السلبية
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.cloud_outlined, color: Colors.blueAccent),
                    const SizedBox(width: 8),
                    Text(
                      app.locale == 'ar' ? 'دع الفكرة تتلاشى ☁️' : 'Let it Fade Away ☁️',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  app.locale == 'ar'
                      ? 'اكتب أي فكرة أو قلق يشتتك الآن، واضغط للتخلص منها.'
                      : 'Write down any overwhelming thought, then let it vanish.',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _thoughtController,
                  decoration: InputDecoration(
                    hintText: app.locale == 'ar' ? 'ما الذي يقلقك؟...' : 'What is on your mind?...',
                    filled: true,
                    fillColor: isDark ? const Color(0xFF1E1C2B) : const Color(0xFFF3F4F6),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF7C3AED),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () {
                      if (_thoughtController.text.isNotEmpty) {
                        _thoughtController.clear();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(app.locale == 'ar' ? 'تلاشت الفكرة بهدوء... ركّز في حاضرك 🌿' : 'Thought released into the void 🌿'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      }
                    },
                    child: Text(app.locale == 'ar' ? 'تفريغ وتلاشي' : 'Release', style: const TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // تمرين التنفس
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0x2210B981),
                  child: Icon(Icons.air, color: Colors.tealAccent),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        app.locale == 'ar' ? 'تمرين التنفس المربع' : 'Box Breathing (4-4-4-4)',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        app.locale == 'ar' ? 'دقيقتان لاستعادة التركيز والهدوء' : '2 minutes to reset focus & calm down',
                        style: const TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.play_circle_fill, color: Color(0xFF7C3AED), size: 36),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
