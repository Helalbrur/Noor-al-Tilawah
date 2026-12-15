import 'dart:math';

import 'package:flutter/material.dart';

import '../data/letters.dart';
import '../services/progress.dart';

class _Question {
  final ArabicLetter answer;
  final String glyph;
  final List<ArabicLetter> options;
  _Question(this.answer, this.glyph, this.options);
}

class QuizScreen extends StatefulWidget {
  final List<ArabicLetter> pool;

  /// Null for a revision quiz, which unlocks nothing.
  final int? lesson;

  const QuizScreen({super.key, required this.pool, this.lesson});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final _random = Random();
  late final List<_Question> _questions;
  int _index = 0;
  int _score = 0;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    // Two questions for each letter in the quiz.
    final asked = [...widget.pool, ...widget.pool]..shuffle(_random);
    _questions = asked.map(_build).toList();
  }

  _Question _build(ArabicLetter answer) {
    final forms = [
      answer.isolated,
      answer.initial,
      answer.medial,
      answer.finalForm,
    ];
    final others = letters.where((l) => l.char != answer.char).toList()
      ..shuffle(_random);
    final options = [answer, ...others.take(3)]..shuffle(_random);
    return _Question(answer, forms[_random.nextInt(forms.length)], options);
  }

  Future<void> _choose(ArabicLetter choice) async {
    if (_busy) return;
    _busy = true;
    final answer = _questions[_index].answer;
    final correct = choice.char == answer.char;
    await Progress.record(answer.char, correct);
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        duration: const Duration(seconds: 1),
        content: Text(correct ? 'সঠিক' : 'ভুল। উত্তর: ${answer.name}'),
      ));

    if (correct) _score++;
    final finished = _index + 1 == _questions.length;
    if (finished) await Progress.practised();
    if (finished && widget.lesson != null && _passed) {
      await Progress.unlockAfter(widget.lesson!);
    }
    if (!mounted) return;
    setState(() {
      _index++;
      _busy = false;
    });
  }

  bool get _passed => _score * 100 >= _questions.length * 80;

  @override
  Widget build(BuildContext context) {
    final done = _index >= _questions.length;
    return Scaffold(
      appBar: AppBar(title: const Text('কুইজ')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: done ? _result(context) : _question(context),
      ),
    );
  }

  Widget _question(BuildContext context) {
    final q = _questions[_index];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('প্রশ্ন ${_index + 1}/${_questions.length}: এটি কোন হরফ?'),
        Expanded(
          child: Center(
            child: Text(q.glyph,
                textDirection: TextDirection.rtl,
                style: const TextStyle(fontSize: 120)),
          ),
        ),
        for (final option in q.options)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: OutlinedButton(
              onPressed: () => _choose(option),
              child: Text(option.name, style: const TextStyle(fontSize: 18)),
            ),
          ),
      ],
    );
  }

  Widget _result(BuildContext context) {
    final message = widget.lesson == null
        ? 'রিভিশন শেষ'
        : _passed
            ? 'পাস করেছেন!'
            : '৮০% প্রয়োজন, পাঠটি আবার পড়ুন';
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('$_score/${_questions.length}',
              style: Theme.of(context).textTheme.displayMedium),
          Text(message),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
            child: const Text('পাঠ তালিকায় ফিরুন'),
          ),
        ],
      ),
    );
  }
}
