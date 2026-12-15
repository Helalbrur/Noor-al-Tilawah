import 'package:flutter/material.dart';

import '../data/vocab.dart';
import '../data/vocab_drills.dart';
import '../widgets/listen_button.dart';
import 'drill_screen.dart';

const _icons = <IconData>[
  Icons.short_text,
  Icons.people_outline,
  Icons.mosque,
  Icons.accessibility_new,
  Icons.local_dining,
  Icons.local_florist,
  Icons.pets,
  Icons.wb_sunny,
  Icons.family_restroom,
  Icons.palette,
  Icons.pin,
  Icons.schedule,
  Icons.swap_horiz,
];

const _arabic = TextStyle(fontFamily: 'Amiri', fontSize: 26, height: 1.6);

class VocabHomeScreen extends StatelessWidget {
  const VocabHomeScreen({super.key});

  void _open(BuildContext context, Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    final all = [for (final c in vocabCategories) ...c.words];
    return Scaffold(
      appBar: AppBar(title: const Text('কুরআনের শব্দভাণ্ডার')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                'এখানের শব্দগুলো কুরআনে বহুল পরিচিত শব্দ থেকে বাছাই করা; '
                'এটি কোনো গণনা-করা ফ্রিকোয়েন্সি তালিকা নয়। কুরআনে ফুলের নাম খুব '
                'কম, তাই "গাছপালা ও ফুল" অংশে গাছ ও লতাপাতাই বেশি। কোনো শব্দ নিয়ে '
                'সন্দেহ হলে যোগ্য আলেম বা শিক্ষকের কাছে যাচাই করুন।',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            color: Theme.of(context).colorScheme.primaryContainer,
            child: ListTile(
              leading: const Icon(Icons.swap_vert),
              title: const Text('ক্রিয়া: অতীত · বর্তমান · ভবিষ্যৎ'),
              subtitle: Text('${verbs.length}টি ক্রিয়া'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(context, const VerbsScreen()),
            ),
          ),
          for (var i = 0; i < vocabCategories.length; i++)
            Card(
              child: ListTile(
                leading: Icon(_icons[vocabCategories[i].iconCode]),
                title: Text(vocabCategories[i].name),
                subtitle: Text(
                    '${vocabCategories[i].hint} · ${vocabCategories[i].words.length}টি শব্দ'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    _open(context, VocabCategoryScreen(vocabCategories[i], i)),
              ),
            ),
          const SizedBox(height: 8),
          FilledButton.icon(
            icon: const Icon(Icons.quiz),
            label: const Text('সব শব্দ থেকে কুইজ'),
            onPressed: () => _open(
                context,
                DrillScreen(
                    title: 'শব্দ কুইজ', build10: () => wordQuestions(all))),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            icon: const Icon(Icons.quiz_outlined),
            label: const Text('ক্রিয়া কুইজ'),
            onPressed: () => _open(
                context,
                DrillScreen(title: 'ক্রিয়া কুইজ', build10: verbQuestions)),
          ),
        ],
      ),
    );
  }
}

class VocabCategoryScreen extends StatelessWidget {
  final VocabCategory category;
  final int index;
  const VocabCategoryScreen(this.category, this.index, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(category.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FilledButton.icon(
            icon: const Icon(Icons.quiz),
            label: const Text('এই অংশের কুইজ'),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DrillScreen(
                    title: category.name,
                    build10: () => wordQuestions(category.words)),
              ),
            ),
          ),
          const SizedBox(height: 8),
          for (var j = 0; j < category.words.length; j++)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(category.words[j].ar,
                              style: _arabic,
                              textDirection: TextDirection.rtl),
                          Text(category.words[j].pr,
                              style: TextStyle(
                                  color: Theme.of(context).colorScheme.primary,
                                  fontWeight: FontWeight.w600)),
                          Text(category.words[j].bn),
                        ],
                      ),
                    ),
                    ListenButton(
                        id: 'v${index}_$j',
                        text: category.words[j].ar,
                        label: 'শুনুন'),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class VerbsScreen extends StatelessWidget {
  const VerbsScreen({super.key});

  Widget _row(
          BuildContext context, String label, String ar, String pr, String bn,
          String id) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            SizedBox(width: 64, child: Text(label)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(ar, style: _arabic, textDirection: TextDirection.rtl),
                  Text(pr,
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w600)),
                  Text(bn),
                ],
              ),
            ),
            ListenButton(id: id, text: ar, label: 'শুনুন'),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ক্রিয়া')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                'রূপগুলো সে (পুং, একবচন) অনুযায়ী। ভবিষ্যৎ = "সَ" + বর্তমান রূপ, '
                'এটি শেখার সুবিধার নিয়ম। বাংলা উচ্চারণ আনুমানিক; সঠিক উচ্চারণ শুনে ও শিক্ষকের কাছে শিখুন। সব রূপ কুরআনে এই আকারে নাও আসতে পারে।',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ),
          for (var i = 0; i < verbs.length; i++)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    _row(context, 'অতীত', verbs[i].past, verbs[i].prPast,
                        verbs[i].bnPast, 'vb${i}_p'),
                    _row(context, 'বর্তমান', verbs[i].present, verbs[i].prPresent,
                        verbs[i].bnPresent, 'vb${i}_m'),
                    _row(context, 'ভবিষ্যৎ', verbs[i].future, verbs[i].prFuture,
                        verbs[i].bnFuture, 'vb${i}_f'),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
