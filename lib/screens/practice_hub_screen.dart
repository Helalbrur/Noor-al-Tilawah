import 'package:flutter/material.dart';

import 'listening_screen.dart';
import 'practice_screen.dart';
import 'words_screen.dart';

class PracticeHubScreen extends StatelessWidget {
  const PracticeHubScreen({super.key});

  Widget _tile(BuildContext context, IconData icon, String title, String hint,
          Widget screen) =>
      Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => Navigator.push(
              context, MaterialPageRoute(builder: (_) => screen)),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                CircleAvatar(radius: 26, child: Icon(icon)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: Theme.of(context).textTheme.titleMedium),
                      Text(hint),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('অনুশীলন')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _tile(context, Icons.hearing, 'শুনে হরফ চিনুন',
              'কান দিয়ে পার্থক্য বুঝুন', const ListeningScreen()),
          _tile(context, Icons.draw, 'লেখা ও উচ্চারণ',
              'আঙুলে লিখুন, রেকর্ড করুন', const PracticeScreen()),
          _tile(context, Icons.link, 'হরফ জোড়া দিয়ে শব্দ',
              'বানান করে পড়ুন', const WordsScreen()),
        ],
      ),
    );
  }
}
