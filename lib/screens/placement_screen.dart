import 'package:flutter/material.dart';

import '../data/letters.dart';
import '../services/progress.dart';

/// (question, options with the correct one first, level: 0 letters,
/// 1 vowels and joining, 2 tajweed)
const _questions = [
  ('ج হরফটির নাম কী?', ['জীম', 'হা', 'খা'], 0),
  ('ق হরফটির নাম কী?', ['ক্বাফ', 'ফা', 'কাফ'], 0),
  ('ض হরফটির নাম কী?', ['দোয়াদ', 'ছোয়াদ', 'যোয়া'], 0),
  ('بِ কীভাবে পড়বেন?', ['বি', 'বা', 'বু'], 1),
  ('مِنْ কীভাবে পড়বেন?', ['মিন', 'মান', 'মিনা'], 1),
  ('رَبِّ তে কোন চিহ্ন আছে?', ['তাশদীদ', 'তানভীন', 'মাদ'], 1),
  ('ইকলাবের হরফ কোনটি?', ['ب', 'م', 'ن'], 2),
  ('মাদ্দে লাযিম কত হরকত?', ['৬', '২', '৪'], 2),
];

class PlacementScreen extends StatefulWidget {
  const PlacementScreen({super.key});

  @override
  State<PlacementScreen> createState() => _PlacementScreenState();
}

class _PlacementScreenState extends State<PlacementScreen> {
  int _index = 0;
  final _wrongLevels = <int>{};
  List<String> _options = [..._questions.first.$2]..shuffle();

  Future<void> _choose(String choice) async {
    final (_, options, level) = _questions[_index];
    if (choice != options.first) _wrongLevels.add(level);
    final next = _index + 1;
    if (next == _questions.length && !_wrongLevels.contains(0)) {
      await Progress.unlockAfter(lessonCount - 2);
    }
    if (!mounted) return;
    setState(() {
      _index = next;
      if (next < _questions.length) {
        _options = [..._questions[next].$2]..shuffle();
      }
    });
  }

  String get _advice {
    if (_wrongLevels.contains(0)) return 'পাঠ ১ থেকে হরফ শেখা শুরু করুন।';
    if (_wrongLevels.contains(1)) {
      return 'হরফের পাঠ খোলা হয়েছে। হরকত ও শব্দ অনুশীলন করুন।';
    }
    if (_wrongLevels.contains(2)) return 'তাজবীদের পাঠ থেকে শুরু করুন।';
    return 'ছোট সূরা পড়ে শিক্ষককে শোনান।';
  }

  @override
  Widget build(BuildContext context) {
    final done = _index >= _questions.length;
    return Scaffold(
      appBar: AppBar(title: const Text('লেভেল যাচাই')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: done
            ? [Text(_advice, style: const TextStyle(fontSize: 22))]
            : [
                Text(_questions[_index].$1,
                    style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 16),
                for (final option in _options)
                  OutlinedButton(
                    onPressed: () => _choose(option),
                    child: Text(option, style: const TextStyle(fontSize: 20)),
                  ),
              ],
      ),
    );
  }
}
