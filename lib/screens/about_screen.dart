import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';
import '../widgets/brand_logo.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _email() async {
    final uri = Uri(
      scheme: 'mailto',
      path: 'ranahassan007@yahoo.com',
      queryParameters: {'subject': 'Bill Split feedback'},
    );
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
        children: [
          const Center(child: BrandLogo(height: 72)),
          const SizedBox(height: 20),
          const Text(
            'Bill Split',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: BillColors.navy,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'by RHproductions',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: BillColors.gold.withValues(alpha: 0.95),
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'A practice Flutter app for splitting restaurant bills with tip, tax, currency formatting, and SQLite history — built the same way as Focus Timer.',
            textAlign: TextAlign.center,
            style: TextStyle(color: BillColors.muted, height: 1.5),
          ),
          const SizedBox(height: 28),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.email_outlined, color: BillColors.navy),
            title: const Text('Contact'),
            subtitle: const Text('ranahassan007@yahoo.com'),
            onTap: _email,
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.code, color: BillColors.navy),
            title: Text('Built with'),
            subtitle: Text('Flutter · Dart · Material 3 · sqflite'),
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.info_outline, color: BillColors.navy),
            title: Text('Version'),
            subtitle: Text('1.0.0'),
          ),
        ],
      ),
    );
  }
}
