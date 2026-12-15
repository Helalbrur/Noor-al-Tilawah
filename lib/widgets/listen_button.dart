import 'package:flutter/material.dart';

import '../services/audio.dart';

class ListenButton extends StatelessWidget {
  final String id, text, label;
  const ListenButton(
      {super.key, required this.id, required this.text, required this.label});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      icon: const Icon(Icons.volume_up),
      label: Text(label, style: const TextStyle(fontSize: 22)),
      onPressed: () async {
        final messenger = ScaffoldMessenger.of(context);
        final recorded = await Audio.play(id, text);
        if (!recorded) {
          messenger
            ..hideCurrentSnackBar()
            ..showSnackBar(const SnackBar(
              duration: Duration(seconds: 2),
              content: Text('যান্ত্রিক কণ্ঠ: বিশুদ্ধ উচ্চারণের মানদণ্ড নয়'),
            ));
        }
      },
    );
  }
}
