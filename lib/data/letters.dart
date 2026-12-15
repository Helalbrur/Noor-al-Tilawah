/// Zero Width Joiner: asks the font to draw the connected shape.
const String _zwj = '‍';

class ArabicLetter {
  final String char;
  final String name;
  final bool joinsNext;

  const ArabicLetter(this.char, this.name, {this.joinsNext = true});

  String get isolated => char;
  String get initial => joinsNext ? '$char$_zwj' : char;
  String get medial => joinsNext ? '$_zwj$char$_zwj' : '$_zwj$char';
  String get finalForm => '$_zwj$char';
}

const List<ArabicLetter> letters = [
  ArabicLetter('ا', 'আলিফ', joinsNext: false),
  ArabicLetter('ب', 'বা'),
  ArabicLetter('ت', 'তা'),
  ArabicLetter('ث', 'ছা'),
  ArabicLetter('ج', 'জীম'),
  ArabicLetter('ح', 'হা (হুত্তি)'),
  ArabicLetter('خ', 'খা'),
  ArabicLetter('د', 'দাল', joinsNext: false),
  ArabicLetter('ذ', 'যাল', joinsNext: false),
  ArabicLetter('ر', 'রা', joinsNext: false),
  ArabicLetter('ز', 'যা', joinsNext: false),
  ArabicLetter('س', 'সীন'),
  ArabicLetter('ش', 'শীন'),
  ArabicLetter('ص', 'ছোয়াদ'),
  ArabicLetter('ض', 'দোয়াদ'),
  ArabicLetter('ط', 'ত্বোয়া'),
  ArabicLetter('ظ', 'যোয়া'),
  ArabicLetter('ع', 'আইন'),
  ArabicLetter('غ', 'গাইন'),
  ArabicLetter('ف', 'ফা'),
  ArabicLetter('ق', 'ক্বাফ'),
  ArabicLetter('ك', 'কাফ'),
  ArabicLetter('ل', 'লাম'),
  ArabicLetter('م', 'মীম'),
  ArabicLetter('ن', 'নূন'),
  ArabicLetter('ه', 'হা (হাওয়ায)'),
  ArabicLetter('و', 'ওয়াও', joinsNext: false),
  ArabicLetter('ي', 'ইয়া'),
];

const int lettersPerLesson = 4;
int get lessonCount => (letters.length / lettersPerLesson).ceil();

List<ArabicLetter> lettersOfLesson(int lesson) =>
    letters.skip(lesson * lettersPerLesson).take(lettersPerLesson).toList();
