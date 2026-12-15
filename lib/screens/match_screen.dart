import 'package:flutter/material.dart';

import '../data/letters.dart';
import '../services/progress.dart';

/// Memory game: pair each letter with its name.
class MatchScreen extends StatefulWidget {
  const MatchScreen({super.key});

  @override
  State<MatchScreen> createState() => _MatchScreenState();
}

class _MatchScreenState extends State<MatchScreen> {
  /// (pair id, text on the card)
  late List<(int, String)> _cards;
  final Set<int> _matched = {};
  final List<int> _open = [];
  int _moves = 0;
  int _round = 0;

  @override
  void initState() {
    super.initState();
    _deal();
  }

  void _deal() {
    final chosen = ([...letters]..shuffle()).take(6).toList();
    _cards = [
      for (var i = 0; i < chosen.length; i++) ...[
        (i, chosen[i].char),
        (i, chosen[i].name),
      ],
    ]..shuffle();
    _matched.clear();
    _open.clear();
    _moves = 0;
    _round++;
  }

  Future<void> _tap(int i) async {
    if (_open.length == 2 ||
        _open.contains(i) ||
        _matched.contains(_cards[i].$1)) {
      return;
    }
    setState(() => _open.add(i));
    if (_open.length < 2) return;

    _moves++;
    final round = _round;
    final same = _cards[_open[0]].$1 == _cards[_open[1]].$1;
    await Future<void>.delayed(Duration(milliseconds: same ? 300 : 900));
    if (!mounted || round != _round) return;
    setState(() {
      if (same) _matched.add(_cards[i].$1);
      _open.clear();
    });
    if (_matched.length == 6) await Progress.practised();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('জোড়া মেলান')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            _matched.length == 6
                ? 'মাশাআল্লাহ! $_moves চালে শেষ'
                : 'চাল: $_moves',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              for (var i = 0; i < _cards.length; i++)
                _card(
                  i,
                  _open.contains(i) || _matched.contains(_cards[i].$1),
                  colors,
                ),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () => setState(_deal),
            child: const Text('নতুন খেলা'),
          ),
        ],
      ),
    );
  }

  Widget _card(int i, bool shown, ColorScheme colors) => Material(
        color: shown ? colors.secondaryContainer : colors.primary,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: () => _tap(i),
          child: Center(
            child: Text(
              shown ? _cards[i].$2 : '؟',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: shown && _cards[i].$2.length > 2 ? 18 : 36,
                color: shown ? colors.onSecondaryContainer : colors.onPrimary,
              ),
            ),
          ),
        ),
      );
}
