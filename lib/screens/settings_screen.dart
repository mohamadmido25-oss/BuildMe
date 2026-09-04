import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('الإعدادات', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: Icon(Icons.person_outline),
            title: Text('الملف الشخصي'),
            trailing: Icon(Icons.arrow_forward_ios, size: 14),
          ),
          ListTile(
            leading: Icon(Icons.notifications_outlined),
            title: Text('التنبيهات والمواعيد'),
            trailing: Icon(Icons.arrow_forward_ios, size: 14),
          ),
          ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('عن تطبيق BuildMe'),
            subtitle: Text('الإصدار 1.0.0'),
          ),
        ],
      ),
    );
  }
}
