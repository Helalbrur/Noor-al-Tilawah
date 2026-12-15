import 'package:flutter/material.dart';

import 'about_screen.dart';
import 'developer_screen.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  Widget _item(BuildContext context, IconData icon, String title,
          VoidCallback onTap) =>
      Card(
        child: ListTile(
          leading: Icon(icon),
          title: Text(title),
          trailing: const Icon(Icons.chevron_right),
          onTap: onTap,
        ),
      );

  void _open(BuildContext context, Widget screen) => Navigator.push(
      context, MaterialPageRoute(builder: (_) => screen));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('আরও')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _item(context, Icons.info_outline, 'অ্যাপ সম্পর্কে',
              () => _open(context, const AboutScreen())),
          _item(context, Icons.code, 'ডেভেলপার',
              () => _open(context, const DeveloperScreen())),
        ],
      ),
    );
  }
}
