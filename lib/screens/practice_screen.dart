import 'package:flutter/material.dart';

import '../data/letters.dart';
import '../data/sounds.dart';
import '../widgets/listen_button.dart';
import '../widgets/record_panel.dart';

class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  int _index = 0;
  final List<Offset?> _points = [];

  void _go(int step) => setState(() {
        _index = (_index + step) % letters.length;
        _points.clear();
      });

  @override
  Widget build(BuildContext context) {
    final letter = letters[_index];
    final id = 'l${(_index + 1).toString().padLeft(2, '0')}_name';
    return Scaffold(
      appBar: AppBar(title: Text(letter.name)),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Expanded(
              child: GestureDetector(
                onPanUpdate: (d) =>
                    setState(() => _points.add(d.localPosition)),
                onPanEnd: (_) => _points.add(null),
                child: ClipRect(
                  child: CustomPaint(
                    foregroundPainter: _Ink(_points),
                    child: Container(
                      width: double.infinity,
                      alignment: Alignment.center,
                      color: Colors.black12,
                      child: Text(letter.char,
                          style: const TextStyle(
                              fontSize: 220, color: Colors.black26)),
                    ),
                  ),
                ),
              ),
            ),
            TextButton(
              onPressed: () => setState(_points.clear),
              child: const Text('লেখা মুছুন'),
            ),
            ListenButton(id: id, text: letterNames[_index], label: 'শুনুন'),
            RecordPanel(key: ValueKey(id), id: id),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                    onPressed: () => _go(-1), child: const Text('আগের')),
                TextButton(onPressed: () => _go(1), child: const Text('পরের')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Ink extends CustomPainter {
  final List<Offset?> points;
  _Ink(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.teal
      ..strokeWidth = 8
      ..strokeCap = StrokeCap.round;
    for (var i = 1; i < points.length; i++) {
      final a = points[i - 1], b = points[i];
      if (a != null && b != null) canvas.drawLine(a, b, paint);
    }
  }

  @override
  bool shouldRepaint(_Ink oldDelegate) => true;
}
