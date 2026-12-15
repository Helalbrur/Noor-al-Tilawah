import 'package:flutter/material.dart';

import '../services/audio.dart';
import '../services/progress.dart';

class Question {
  final String prompt;
  final String show;
  final String answer;
  final List<String> options;

  /// Audio file name and fallback text, for listening questions.
  final (String, String)? sound;

  Question(
      {required this.prompt,
      this.show = '',
      required this.answer,
      required this.options,
      this.sound});
}

/// Ten multiple choice questions with feedback and a final score.
class DrillScreen extends StatefulWidget {
  final String title;
  final List<Question> Function() build10;
  const DrillScreen({super.key, required this.title, required this.build10});

  @override
  State<DrillScreen> createState() => _DrillScreenState();
}

class _DrillScreenState extends State<DrillScreen> {
  late List<Question> _questions = widget.build10();
  int _index = 0;
  int _score = 0;
  String? _chosen;

  void _play() {
    final sound = _questions[_index].sound;
    if (sound != null) Audio.play(sound.$1, sound.$2);
  }

  void _choose(String option) {
    if (_chosen != null) return;
    setState(() {
      _chosen = option;
      if (option == _questions[_index].answer) _score++;
    });
  }

  Future<void> _next() async {
    if (_index + 1 == _questions.length) await Progress.practised();
    if (!mounted) return;
    setState(() {
      _index++;
      _chosen = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: _index >= _questions.length ? _result() : _question(),
    );
  }

  Widget _result() => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('$_score/${_questions.length}',
                style: Theme.of(context).textTheme.displayMedium),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => setState(() {
                _questions = widget.build10();
                _index = 0;
                _score = 0;
              }),
              child: const Text('আবার অনুশীলন'),
            ),
          ],
        ),
      );

  Widget _question() {
    final q = _questions[_index];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        LinearProgressIndicator(value: _index / _questions.length),
        const SizedBox(height: 16),
        Text(q.prompt, style: Theme.of(context).textTheme.titleMedium),
        if (q.show.isNotEmpty)
          Text(q.show,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                  fontFamily: 'Amiri', fontSize: 64, height: 2)),
        if (q.sound != null)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: FilledButton.icon(
              onPressed: _play,
              icon: const Icon(Icons.volume_up),
              label: const Text('শুনুন'),
            ),
          ),
        for (final option in q.options)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.all(14),
                backgroundColor: _chosen == null
                    ? null
                    : option == q.answer
                        ? Colors.green.withValues(alpha: 0.25)
                        : option == _chosen
                            ? Colors.red.withValues(alpha: 0.25)
                            : null,
              ),
              onPressed: () => _choose(option),
              child: Text(option, style: const TextStyle(fontSize: 22)),
            ),
          ),
        if (_chosen != null)
          FilledButton(onPressed: _next, child: const Text('পরেরটি')),
      ],
    );
  }
}
