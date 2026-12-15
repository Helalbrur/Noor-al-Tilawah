import 'dart:math';

import '../screens/drill_screen.dart';
import 'vocab.dart';

final _rnd = Random();

List<String> _options(String answer, Iterable<String> pool) {
  final others = pool.where((e) => e != answer).toSet().toList()..shuffle(_rnd);
  return ([answer, ...others.take(3)])..shuffle(_rnd);
}

/// Arabic word -> Bangla meaning, ten questions from [pool].
List<Question> wordQuestions(List<Word> pool) {
  final all = [for (final c in vocabCategories) ...c.words];
  final picked = ([...pool]..shuffle(_rnd)).take(10).toList();
  final distractors = pool.length >= 4 ? pool : all;
  return [
    for (final w in picked)
      Question(
        prompt: 'এই শব্দের অর্থ কী?',
        show: w.ar,
        answer: w.bn,
        options: _options(w.bn, distractors.map((e) => e.bn)),
        sound: ('', w.ar),
      ),
  ];
}

/// Verb meaning and future-form questions.
List<Question> verbQuestions() {
  final picked = ([...verbs]..shuffle(_rnd)).take(10).toList();
  final result = <Question>[];
  for (var i = 0; i < picked.length; i++) {
    final v = picked[i];
    if (i.isEven) {
      result.add(Question(
        prompt: 'এই ক্রিয়ার (অতীত) অর্থ কী?',
        show: v.past,
        answer: v.bnPast,
        options: _options(v.bnPast, verbs.map((e) => e.bnPast)),
        sound: ('', v.past),
      ));
    } else {
      result.add(Question(
        prompt: '"${v.bnFuture}" — ভবিষ্যৎ রূপ কোনটি?',
        show: v.past,
        answer: v.future,
        options: _options(v.future, verbs.map((e) => e.future)),
        sound: ('', v.future),
      ));
    }
  }
  return result;
}
