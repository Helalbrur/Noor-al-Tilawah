import 'package:flutter/material.dart';

import '../app_info.dart';
import '../data/letters.dart';
import '../services/progress.dart';
import '../theme.dart';
import 'lesson_screen.dart';
import 'placement_screen.dart';
import 'quiz_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _unlocked = 1;
  int _streak = 0;
  List<String> _due = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final unlocked = await Progress.unlocked();
    final due = await Progress.due();
    final streak = await Progress.streak();
    if (!mounted) return;
    setState(() {
      _unlocked = unlocked;
      _due = due;
      _streak = streak;
    });
  }

  Future<void> _open(Widget screen) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
    await _load();
  }

  Widget _header() {
    // Lessons passed: everything before the newest unlocked one.
    final passed = (_unlocked - 1).clamp(0, lessonCount);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [seed, Color(0xFF0A4638)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text('رَبِّ زِدْنِي عِلْمًا',
                textDirection: TextDirection.rtl,
                style: TextStyle(
                    fontFamily: 'Amiri', fontSize: 30, color: gold)),
          ),
          const SizedBox(height: 12),
          Text('টানা $_streak দিন অনুশীলন',
              style: const TextStyle(color: Colors.white, fontSize: 18)),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: passed / lessonCount,
            minHeight: 8,
            borderRadius: BorderRadius.circular(8),
            backgroundColor: Colors.white24,
            color: gold,
          ),
          const SizedBox(height: 6),
          Text('$lessonCountটির মধ্যে $passedটি পাঠ খোলার পরীক্ষা পাস',
              style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
  }

  Widget _lesson(int i) {
    final open = i < _unlocked;
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: CircleAvatar(
          backgroundColor:
              open ? colors.primary : colors.surfaceContainerHighest,
          foregroundColor: open ? colors.onPrimary : colors.outline,
          child: open ? Text('${i + 1}') : const Icon(Icons.lock, size: 18),
        ),
        title: Text('পাঠ ${i + 1}'),
        trailing: Text(
          lettersOfLesson(i).map((l) => l.char).join('  '),
          textDirection: TextDirection.rtl,
          style: TextStyle(
              fontFamily: 'Amiri',
              fontSize: 26,
              color: open ? colors.onSurface : colors.outline),
        ),
        onTap: open
            ? () => _open(LessonScreen(lesson: i))
            : () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text('আগের পাঠের কুইজে ৮০% পেলে খুলবে'))),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(appName)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _header(),
          const SizedBox(height: 12),
          if (_due.isNotEmpty)
            Card(
              child: ListTile(
                leading: const Icon(Icons.refresh, color: gold),
                title: Text('আজকের রিভিশন: ${_due.length}টি হরফ'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _open(QuizScreen(
                  pool: letters.where((l) => _due.contains(l.char)).toList(),
                )),
              ),
            ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.flag_outlined),
              title: const Text('আমার লেভেল যাচাই'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(const PlacementScreen()),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
            child: Text('পাঠসমূহ',
                style: Theme.of(context).textTheme.titleLarge),
          ),
          for (var i = 0; i < lessonCount; i++) _lesson(i),
        ],
      ),
    );
  }
}
