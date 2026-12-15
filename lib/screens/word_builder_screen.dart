import 'package:flutter/material.dart';

import '../data/words.dart';
import '../services/progress.dart';

/// Tap the letters in reading order (right to left) to build the word.
class WordBuilderScreen extends StatefulWidget {
  const WordBuilderScreen({super.key});

  @override
  State<WordBuilderScreen> createState() => _WordBuilderScreenState();
}

class _WordBuilderScreenState extends State<WordBuilderScreen> {
  final List<(String, String)> _queue = [...words]..shuffle();
  int _index = 0;
  late List<String> _parts;
  late List<String> _tiles;
  final List<int> _picked = [];
  String _message = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _parts = _queue[_index].$2.split(' ');
    _tiles = [..._parts]..shuffle();
    _picked.clear();
    _message = '';
  }

  Future<void> _tap(int i) async {
    if (_tiles[i] != _parts[_picked.length]) {
      setState(() => _message = 'আবার চেষ্টা করুন');
      return;
    }
    setState(() {
      _picked.add(i);
      _message = _picked.length == _parts.length ? 'মাশাআল্লাহ, সঠিক!' : '';
    });
    if (_picked.length == _parts.length) await Progress.practised();
  }

  @override
  Widget build(BuildContext context) {
    const arabic = TextStyle(fontFamily: 'Amiri', fontSize: 40);
    final done = _picked.length == _parts.length;
    return Scaffold(
      appBar: AppBar(title: const Text('শব্দ গঠন')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('ডান থেকে বামে, ক্রমানুসারে হরফগুলো চাপুন'),
          Text(_queue[_index].$1,
              textAlign: TextAlign.center,
              style: arabic.copyWith(fontSize: 64, height: 2)),
          Text(_picked.map((i) => _tiles[i]).join('  '),
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: arabic),
          const SizedBox(height: 16),
          Wrap(
            textDirection: TextDirection.rtl,
            alignment: WrapAlignment.center,
            spacing: 12,
            children: [
              for (var i = 0; i < _tiles.length; i++)
                FilledButton.tonal(
                  onPressed: _picked.contains(i) ? null : () => _tap(i),
                  child: Text(_tiles[i], style: arabic),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(_message, textAlign: TextAlign.center),
          if (done)
            FilledButton(
              onPressed: () => setState(() {
                _index = (_index + 1) % _queue.length;
                _load();
              }),
              child: const Text('পরের শব্দ'),
            ),
        ],
      ),
    );
  }
}
