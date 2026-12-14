import 'package:flutter/material.dart';

import 'screens/split_screen.dart';
import 'services/settings_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SettingsService.instance.load();
  runApp(const BillSplitApp());
}

class BillSplitApp extends StatelessWidget {
  const BillSplitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bill Split',
      debugShowCheckedModeBanner: false,
      theme: buildBillTheme(),
      home: const SplitScreen(),
    );
  }
}
