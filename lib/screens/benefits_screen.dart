import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BenefitsScreen extends StatelessWidget {
  const BenefitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Benefits')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: const [
          _Benefit(
            icon: Icons.calculate_outlined,
            title: 'Clear math at the table',
            body:
                'No mental gymnastics with tip and tax. Everyone sees the same per-person number.',
          ),
          _Benefit(
            icon: Icons.attach_money,
            title: 'Money formatting practice',
            body:
                'Currency symbols, decimals, and thousands separators — useful patterns for real forms.',
          ),
          _Benefit(
            icon: Icons.edit_note_outlined,
            title: 'Forms & validation habits',
            body:
                'Number fields, sliders, chips, and optional notes mirror everyday Flutter form UX.',
          ),
          _Benefit(
            icon: Icons.storage_outlined,
            title: 'Local SQLite history',
            body:
                'Saved splits stay on device. Review past dinners without an account or cloud.',
          ),
          _Benefit(
            icon: Icons.tune,
            title: 'Defaults that fit you',
            body:
                'Set tip, tax, rounding, and currency once — new splits start from your preferences.',
          ),
        ],
      ),
    );
  }
}

class _Benefit extends StatelessWidget {
  const _Benefit({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: BillColors.navy, size: 28),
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
