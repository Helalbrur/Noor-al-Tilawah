import 'dart:math';

import 'package:flutter/material.dart';

import '../data/letters.dart';
import '../data/sounds.dart';
import '../services/audio.dart';
import '../services/progress.dart';

class ListeningScreen extends StatefulWidget {
  const ListeningScreen({super.key});

  @override
  State<ListeningScreen> createState() => _ListeningScreenState();
}

class _ListeningScreenState extends State<ListeningScreen> {
  final _random = Random();
  late int _answer;
  late List<int> _options;
  String _message = '';

  @override
  void initState() {
    super.initState();
    _next();
  }

  void _next() {
    final all = List.generate(letters.length, (i) => i)..shuffle(_random);
    _options = all.take(4).toList();
    _answer = _options[_random.nextInt(4)];
  }

  void _play() => Audio.play('l${(_answer + 1).toString().padLeft(2, '0')}_name',
      letterNames[_answer]);

  Future<void> _choose(int i) async {
    final correct = i == _answer;
    await Progress.record(letters[_answer].char, correct);
    if (correct) await Progress.practised();
    if (!mounted) return;
    setState(() {
      _message = correct ? 'সঠিক! পরেরটি শুনুন' : 'আবার শুনে চেষ্টা করুন';
      if (correct) _next();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('শুনে হরফ চিনুন')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FilledButton.icon(
            onPressed: _play,
            icon: const Icon(Icons.volume_up),
            label: const Text('শুনুন'),
          ),
          const SizedBox(height: 16),
          for (final i in _options)
            OutlinedButton(
              onPressed: () => _choose(i),
              child: Text(letters[i].char, style: const TextStyle(fontSize: 40)),
            ),
          Text(_message, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
