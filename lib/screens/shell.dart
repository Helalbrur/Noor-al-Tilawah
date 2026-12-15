import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'more_screen.dart';
import 'practice_hub_screen.dart';
import 'rules_screen.dart';
import 'surah_screen.dart';

/// Bottom navigation. A tab is rebuilt when opened, so progress stays fresh.
class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _tab = 0;

  static const _pages = [
    HomeScreen(),
    PracticeHubScreen(),
    RulesScreen(),
    SurahListScreen(),
    MoreScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'হোম'),
          NavigationDestination(
              icon: Icon(Icons.mic_none),
              selectedIcon: Icon(Icons.mic),
              label: 'অনুশীলন'),
          NavigationDestination(
              icon: Icon(Icons.school_outlined),
              selectedIcon: Icon(Icons.school),
              label: 'নিয়ম'),
          NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book),
              label: 'সূরা'),
          NavigationDestination(icon: Icon(Icons.more_horiz), label: 'আরও'),
        ],
      ),
    );
  }
}
