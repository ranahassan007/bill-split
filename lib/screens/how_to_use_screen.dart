import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class HowToUseScreen extends StatelessWidget {
  const HowToUseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('How to use')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: const [
          _Step(
            number: '1',
            title: 'Enter the bill',
            body:
                'Type the subtotal before tip. Use a decimal point for cents (for example 48.50).',
          ),
          _Step(
            number: '2',
            title: 'Set people & tax',
            body:
                'Choose how many people share the bill. Slide tax if your receipt includes sales tax you want to include.',
          ),
          _Step(
            number: '3',
            title: 'Pick a tip',
            body:
                'Tap a preset (10–25%) or type a custom tip percent. Tip is calculated on bill + tax.',
          ),
          _Step(
            number: '4',
            title: 'Read each person’s share',
            body:
                'The navy summary card shows per-person amount with your currency formatting from Settings.',
          ),
          _Step(
            number: '5',
            title: 'Save or share',
            body:
                'Save to SQLite history for later, or use Quick share for a short summary. Swipe history rows to delete.',
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.number,
    required this.title,
    required this.body,
  });

  final String number;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: BillColors.navy,
            foregroundColor: BillColors.gold,
            child: Text(number, style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: BillColors.navy,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: const TextStyle(
                    color: BillColors.muted,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
