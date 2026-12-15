import 'package:flutter/material.dart';

import '../data/surahs.dart';
import '../services/audio.dart';
import '../widgets/record_panel.dart';

class SurahListScreen extends StatelessWidget {
  const SurahListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ছোট সূরা')),
      body: ListView(
        children: [
          for (final surah in surahs)
            ListTile(
              title: Text(surah.name),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SurahScreen(surah: surah)),
              ),
            ),
        ],
      ),
    );
  }
}

class SurahScreen extends StatelessWidget {
  final Surah surah;
  const SurahScreen({super.key, required this.surah});

  String _id(int i) => 's${surah.number.toString().padLeft(3, '0')}_'
      '${(i + 1).toString().padLeft(3, '0')}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(surah.name)),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          for (var i = 0; i < surah.ayahs.length; i++)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text(surah.ayahs[i],
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: const TextStyle(
                            fontFamily: 'AmiriQuran',
                            fontSize: 30,
                            height: 2.2)),
                    TextButton.icon(
                      icon: const Icon(Icons.volume_up),
                      label: Text('আয়াত ${i + 1} শুনুন'),
                      onPressed: () async {
                        final messenger = ScaffoldMessenger.of(context);
                        final found = await Audio.play(_id(i), surah.ayahs[i],
                            tts: false);
                        if (!found) {
                          messenger.showSnackBar(const SnackBar(
                              content: Text('ক্বারীর রেকর্ডিং যোগ করা হয়নি')));
                        }
                      },
                    ),
                    RecordPanel(id: _id(i)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
