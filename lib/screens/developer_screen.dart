import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app_info.dart';

class DeveloperScreen extends StatelessWidget {
  const DeveloperScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const contacts = [
      (Icons.email_outlined, developerEmail),
      (Icons.phone_outlined, developerPhone),
      (Icons.language, developerWebsite),
      (Icons.code, repoUrl),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('ডেভেলপার')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(radius: 44, child: Icon(Icons.person, size: 48)),
          const SizedBox(height: 12),
          Center(
              child: Text(developerName,
                  style: Theme.of(context).textTheme.headlineSmall)),
          const Center(child: Text(developerRole)),
          const SizedBox(height: 20),
          for (final (icon, value) in contacts)
            if (value.isNotEmpty)
              Card(
                child: ListTile(
                  leading: Icon(icon),
                  title: Text(value),
                  trailing: const Icon(Icons.copy),
                  onTap: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    await Clipboard.setData(ClipboardData(text: value));
                    messenger.showSnackBar(
                        const SnackBar(content: Text('কপি হয়েছে')));
                  },
                ),
              ),
        ],
      ),
    );
  }
}
