import 'package:flutter/material.dart';

import '../data/rules.dart';
import '../widgets/listen_button.dart';

class RulesScreen extends StatelessWidget {
  const RulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = rules.map((r) => r.category).toSet();
    return Scaffold(
      appBar: AppBar(title: const Text('নিয়ম ও ব্যাকরণ')),
      body: ListView(
        children: [
          for (final category in categories)
            ExpansionTile(
              title: Text(category),
              children: [
                for (final rule in rules.where((r) => r.category == category))
                  ListTile(
                    title: Text(rule.title),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => RuleScreen(rule: rule)),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class RuleScreen extends StatefulWidget {
  final Rule rule;
  const RuleScreen({super.key, required this.rule});

  @override
  State<RuleScreen> createState() => _RuleScreenState();
}

class _RuleScreenState extends State<RuleScreen> {
  late final List<String> _options = [...widget.rule.options]..shuffle();
  String? _chosen;

  @override
  Widget build(BuildContext context) {
    final rule = widget.rule;
    final answer = rule.options.first;
    return Scaffold(
      appBar: AppBar(title: Text(rule.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(rule.body, style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 16),
          Text(rule.example,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: const TextStyle(fontSize: 34, height: 2)),
          Center(
            child: ListenButton(
              id: 'r${(rules.indexOf(rule) + 1).toString().padLeft(2, '0')}',
              text: rule.example,
              label: 'উদাহরণ',
            ),
          ),
          const Divider(height: 32),
          Text(rule.question, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final option in _options)
            OutlinedButton(
              onPressed: () => setState(() => _chosen = option),
              child: Text(option),
            ),
          if (_chosen != null)
            Text(_chosen == answer ? 'সঠিক' : 'ভুল। উত্তর: $answer',
                textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
