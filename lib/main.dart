import 'package:flutter/material.dart';

import 'app_info.dart';
import 'screens/shell.dart';
import 'theme.dart';

void main() => runApp(const ArabicApp());

class ArabicApp extends StatelessWidget {
  const ArabicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: appName,
      debugShowCheckedModeBanner: false,
      theme: appTheme(Brightness.light),
      darkTheme: appTheme(Brightness.dark),
      home: const Shell(),
    );
  }
}
