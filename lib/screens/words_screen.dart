import 'package:flutter/material.dart';

import '../data/words.dart';
import '../widgets/listen_button.dart';

class WordsScreen extends StatelessWidget {
  const WordsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('বানান করে পড়ুন')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: words.length,
        itemBuilder: (context, i) {
          final (word, spelled) = words[i];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Text(spelled,
                      textDirection: TextDirection.rtl,
                      style: const TextStyle(fontSize: 28)),
                  const Icon(Icons.arrow_downward),
                  ListenButton(
                    id: 'w${(i + 1).toString().padLeft(2, '0')}',
                    text: word,
                    label: word,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
