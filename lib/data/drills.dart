import 'dart:math';

import '../screens/drill_screen.dart';
import 'letters.dart';
import 'rules.dart';
import 'sounds.dart';

final _random = Random();

const _signs = {
  'َ': 'যবর',
  'ِ': 'যের',
  'ُ': 'পেশ',
  'ْ': 'সাকিন',
  'ّ': 'তাশদীদ',
  'ً': 'দুই যবর',
  'ٍ': 'দুই যের',
  'ٌ': 'দুই পেশ',
};

/// Letter pairs that beginners often confuse.
const _pairs = [
  ('ت', 'ط'),
  ('س', 'ص'),
  ('ح', 'ه'),
  ('ق', 'ك'),
  ('ذ', 'ز'),
  ('ذ', 'ظ'),
  ('د', 'ض'),
  ('ث', 'س'),
  ('ا', 'ع'),
];

List<Question> harakatQuestions() => List.generate(10, (_) {
      // Alif takes hamza instead of carrying a vowel, so skip it.
      final letter = letters[1 + _random.nextInt(letters.length - 1)];
      final signs = _signs.keys.toList()..shuffle(_random);
      String label(String sign) => '${letter.name} + ${_signs[sign]}';
      return Question(
        prompt: 'এটি কী?',
        show: '${letter.char}${signs.first}',
        answer: label(signs.first),
        options: signs.take(4).map(label).toList()..shuffle(_random),
      );
    });

List<Question> similarQuestions() => List.generate(10, (_) {
      final pair = _pairs[_random.nextInt(_pairs.length)];
      final target = _random.nextBool() ? pair.$1 : pair.$2;
      final i = letters.indexWhere((l) => l.char == target);
      return Question(
        prompt: 'কোন হরফটি শুনলেন?',
        answer: target,
        options: [pair.$1, pair.$2],
        sound: ('l${(i + 1).toString().padLeft(2, '0')}_name', letterNames[i]),
      );
    });

List<Question> ruleQuestions() {
  final picked = [...rules]..shuffle(_random);
  return picked
      .take(10)
      .map((r) => Question(
            prompt: r.question,
            answer: r.options.first,
            options: [...r.options]..shuffle(_random),
          ))
      .toList();
}
