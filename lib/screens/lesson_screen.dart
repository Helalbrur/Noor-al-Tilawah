import 'package:flutter/material.dart';

import '../data/letters.dart';
import '../data/sounds.dart';
import '../widgets/listen_button.dart';
import 'quiz_screen.dart';

class LessonScreen extends StatelessWidget {
  final int lesson;
  const LessonScreen({super.key, required this.lesson});

  Widget _form(String label, String glyph) => Expanded(
        child: Column(
          children: [
            Text(glyph,
                textDirection: TextDirection.rtl,
                style: const TextStyle(fontSize: 44)),
            Text(label),
          ],
        ),
      );

  /// Buttons for the letter name and its fatha, kasra and damma sounds.
  List<Widget> _sounds(int i) {
    final char = letters[i].char;
    // Alif carries no vowel itself, so its sounds use hamza.
    final vowels = char == 'ا'
        ? ['أَ', 'إِ', 'أُ']
        : ['$char\u064E', '$char\u0650', '$char\u064F'];
    final n = (i + 1).toString().padLeft(2, '0');
    return [
      ListenButton(id: 'l${n}_name', text: letterNames[i], label: 'নাম'),
      ListenButton(id: 'l${n}_a', text: vowels[0], label: vowels[0]),
      ListenButton(id: 'l${n}_i', text: vowels[1], label: vowels[1]),
      ListenButton(id: 'l${n}_u', text: vowels[2], label: vowels[2]),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('পাঠ ${lesson + 1}')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          for (final letter in lettersOfLesson(lesson))
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text(letter.name,
                        style: Theme.of(context).textTheme.titleLarge),
                    Row(
                      textDirection: TextDirection.rtl,
                      children: [
                        _form('বিচ্ছিন্ন', letter.isolated),
                        _form('শুরু', letter.initial),
                        _form('মাঝে', letter.medial),
                        _form('শেষে', letter.finalForm),
                      ],
                    ),
                    Wrap(
                      spacing: 8,
                      alignment: WrapAlignment.center,
                      textDirection: TextDirection.rtl,
                      children: _sounds(letters.indexOf(letter)),
                    ),
                    if (!letter.joinsNext)
                      const Text('এই হরফ পরের হরফের সাথে যুক্ত হয় না'),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => QuizScreen(
                  pool: lettersOfLesson(lesson),
                  lesson: lesson,
                ),
              ),
            ),
            child: const Text('কুইজ দিন'),
          ),
        ],
      ),
    );
  }
}
