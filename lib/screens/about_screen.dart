import 'package:flutter/material.dart';

import '../app_info.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Widget _section(BuildContext context, String title, String body) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(body),
            ],
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('অ্যাপ সম্পর্কে')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
              child: Text(appName,
                  style: Theme.of(context).textTheme.headlineMedium)),
          const Center(child: Text('ভার্সন $appVersion')),
          const SizedBox(height: 16),
          _section(context, 'উদ্দেশ্য',
              'শূন্য থেকে ধাপে ধাপে হরফ, তাজবীদ ও কুরআন পড়া শেখা।'),
          _section(context, 'যা আছে',
              'হরফ ও চার আকৃতি, কুইজ ও রিভিশন, মাদ ও তাজবীদের নিয়ম, লেখা ও রেকর্ড অনুশীলন, ছোট সূরা।'),
          _section(context, 'মনে রাখবেন',
              'বিশুদ্ধ তিলাওয়াতের জন্য একজন যোগ্য শিক্ষকের কাছে পড়া শুনিয়ে নিন। যান্ত্রিক কণ্ঠ উচ্চারণের মানদণ্ড নয়।'),
          _section(context, 'কৃতজ্ঞতা',
              'কুরআনের টেক্সট: quran-json (Risan Bagja Pradana), CC BY-SA 4.0; উৎস quranenc.com।\nফন্ট: Amiri, Amiri Quran, Hind Siliguri (SIL Open Font License)।'),
          TextButton(
            onPressed: () => showLicensePage(
                context: context,
                applicationName: appName,
                applicationVersion: appVersion),
            child: const Text('ওপেন সোর্স লাইসেন্স'),
          ),
        ],
      ),
    );
  }
}
