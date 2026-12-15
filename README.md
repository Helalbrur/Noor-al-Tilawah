![Noor al-Tilawah](docs/logo.png)

# Noor al-Tilawah (نور التلاوة)

A Flutter app, in Bangla, for learning to read the Quran from zero.

> Status: early development. An app cannot replace a qualified teacher. Recite to one to confirm your pronunciation.

## Features
- 28 Arabic letters in 7 lessons, with isolated, initial, medial and final forms
- Lesson quizzes (80% unlocks the next lesson) and 1/3/7 day revision
- Rules for harakat, madd, tajweed, waqf and basic grammar
- Listening quiz, letter tracing and joined-word reading
- Voice recording, playback and sharing with a teacher
- Short surahs, placement test and daily streak
- Light and dark themes

## Requirements
- Flutter (stable channel)
- Android Studio with the Android SDK and command-line tools
- A JDK with a compiler (21 is a good choice)

## Run
```bash
git clone <your-repository-url>
cd <repository-folder>
flutter pub get
flutter run
```

If the `android/` folder is missing, run `flutter create .` first, then add this inside `<manifest>` in `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.RECORD_AUDIO"/>
<queries>
  <intent>
    <action android:name="android.intent.action.TTS_SERVICE"/>
  </intent>
</queries>
```

On Linux desktop, install the audio libraries first:

```bash
sudo apt install libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev
```

Synthetic speech and file sharing do not work on Linux desktop.

## Configuration
Project name, version, application ID and developer details are read from `.env`:

```bash
cp .env.example .env
flutter run --dart-define-from-file=.env
```

`.env` is not committed. Do not store secrets in it, because the values are built into the app.

## Build an APK
```bash
flutter build apk --release --dart-define-from-file=.env
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

## Audio
Put reciter recordings in `assets/audio/`, using the file names in `docs/recording_list.csv`. Without a recording, letters, words and rule examples use the phone's synthetic Arabic voice, which is not a pronunciation standard. Surahs are never read by the synthetic voice.

## Project layout
```
lib/
  data/       letters, rules, words, surahs
  screens/    app screens
  services/   progress and audio
  widgets/    listen and record controls
```

## Before release
- Have a qualified qari and Arabic teacher review the lesson content
- Compare the Quran text with a printed mushaf
- Change the `com.example` application ID and set up a signing key

## Credits
- Quran text: [quran-json](https://github.com/risan/quran-json) by Risan Bagja Pradana (CC BY-SA 4.0), sourced from quranenc.com
- Fonts: Amiri, Amiri Quran and Hind Siliguri (SIL Open Font License)

## License
The source code is released under the [MIT License](LICENSE). The Quran text and fonts keep their own licenses, listed in Credits.
