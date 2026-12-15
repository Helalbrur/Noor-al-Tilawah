# আরবি শিখি (পর্যায় ১)

## চালানোর নিয়ম
1. Flutter SDK ইনস্টল করুন (docs.flutter.dev)।
2. এই ফোল্ডারে: `flutter create .`
3. `flutter pub get`
4. ফোন যুক্ত করে: `flutter run`

## এখন যা আছে
- ২৮টি হরফ, ৭টি পাঠ, চার আকৃতি
- প্রতি পাঠে কুইজ, ৮০% পেলে পরের পাঠ খোলে
- ভুল হরফের ১, ৩, ৭ দিনের রিভিশন
- হরকত, মাদ, তাজবীদ ও প্রাথমিক ব্যাকরণের পাঠ ও প্রশ্ন (প্রকাশের আগে যোগ্য ক্বারী ও আরবি শিক্ষক দিয়ে যাচাই করুন)

## বাকি
- ক্বারীর অডিও ও উচ্চারণ যাচাই
- হরকত থেকে আয়াত পর্যন্ত কায়দার পাঠ
- হোমওয়ার্ক, লগইন ও সিঙ্ক

## অডিও
- `assets/audio/`-এ রেকর্ডিং রাখলে সেটি বাজবে, না থাকলে ফোনের যান্ত্রিক আরবি কণ্ঠ।
- ফোনে আরবি Text-to-speech ভাষা ইনস্টল থাকতে হবে।
- Android 11+ এ `flutter create .` চালানোর পর `android/app/src/main/AndroidManifest.xml`-এর `<manifest>` এর ভেতরে যোগ করুন:

```xml
<queries>
  <intent>
    <action android:name="android.intent.action.TTS_SERVICE" />
  </intent>
</queries>
```

## রেকর্ডিং অনুমতি
- Android: `AndroidManifest.xml`-এর `<manifest>` এর ভেতরে `<uses-permission android:name="android.permission.RECORD_AUDIO" />`
- iOS: `Info.plist`-এ `NSMicrophoneUsageDescription`

## কুরআনের টেক্সট
`lib/data/surahs.dart` quran-json 3.1.2 (CC BY-SA 4.0, Risan Bagja Pradana; উৎস quranenc.com) থেকে তৈরি। অ্যাপে কৃতজ্ঞতা উল্লেখ করুন, প্রকাশের আগে মুসহাফের সাথে মিলিয়ে নিন এবং একটি কুরআনিক ফন্ট যোগ করুন।
