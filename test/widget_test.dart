import 'package:arabic_app/data/letters.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('28 letters in 7 lessons, 6 do not join forward', () {
    expect(letters.length, 28);
    expect(lessonCount, 7);
    expect(letters.where((l) => !l.joinsNext).length, 6);
  });
}
