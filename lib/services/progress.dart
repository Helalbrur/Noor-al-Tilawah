import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Stores unlocked lessons and the 1/3/7 day revision schedule on the device.
class Progress {
  static const _unlockedKey = 'unlockedLessons';
  static const _reviewKey = 'reviews';
  static const _gaps = [1, 3, 7];

  static String _day(DateTime d) => '${d.year}-${d.month}-${d.day}';

  /// Call when the learner finishes a quiz.
  static Future<void> practised() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final last = prefs.getString('lastDay');
    if (last == _day(now)) return;
    final yesterday = _day(DateTime(now.year, now.month, now.day - 1));
    final streak = last == yesterday ? (prefs.getInt('streak') ?? 0) + 1 : 1;
    await prefs.setInt('streak', streak);
    await prefs.setString('lastDay', _day(now));
  }

  static Future<int> streak() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final last = prefs.getString('lastDay');
    final yesterday = _day(DateTime(now.year, now.month, now.day - 1));
    if (last != _day(now) && last != yesterday) return 0;
    return prefs.getInt('streak') ?? 0;
  }

  static Future<int> unlocked() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_unlockedKey) ?? 1;
  }

  static Future<void> unlockAfter(int lesson) async {
    final prefs = await SharedPreferences.getInstance();
    final next = lesson + 2;
    if (next > (prefs.getInt(_unlockedKey) ?? 1)) {
      await prefs.setInt(_unlockedKey, next);
    }
  }

  static Future<Map<String, dynamic>> _reviews(SharedPreferences prefs) async =>
      jsonDecode(prefs.getString(_reviewKey) ?? '{}') as Map<String, dynamic>;

  /// A wrong answer restarts the schedule. A correct answer on a due letter
  /// moves it to the next gap, and removes it after the last one.
  static Future<void> record(String char, bool correct) async {
    final prefs = await SharedPreferences.getInstance();
    final data = await _reviews(prefs);
    final now = DateTime.now();
    final item = data[char] as Map<String, dynamic>?;

    int? stage;
    if (!correct) {
      stage = 0;
    } else if (item != null && _isDue(item, now)) {
      stage = (item['stage'] as int) + 1;
    } else {
      return;
    }

    if (stage >= _gaps.length) {
      data.remove(char);
    } else {
      final day = DateTime(now.year, now.month, now.day + _gaps[stage]);
      data[char] = {'stage': stage, 'due': day.toIso8601String()};
    }
    await prefs.setString(_reviewKey, jsonEncode(data));
  }

  static bool _isDue(Map<String, dynamic> item, DateTime now) =>
      !DateTime.parse(item['due'] as String).isAfter(now);

  static Future<List<String>> due() async {
    final prefs = await SharedPreferences.getInstance();
    final data = await _reviews(prefs);
    final now = DateTime.now();
    return data.entries
        .where((e) => _isDue(e.value as Map<String, dynamic>, now))
        .map((e) => e.key)
        .toList();
  }
}
