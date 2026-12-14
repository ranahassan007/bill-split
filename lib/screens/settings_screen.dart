import 'package:flutter/material.dart';

import '../services/settings_service.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _settings = SettingsService.instance;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await _settings.load();
    setState(() => _ready = true);
  }

  Future<void> _persist() async {
    await _settings.save();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings saved')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                const Text(
                  'CURRENCY & FORMATTING',
                  style: TextStyle(
                    color: BillColors.muted,
                    letterSpacing: 1.1,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _settings.currencyCode,
                  decoration: const InputDecoration(
                    labelText: 'Currency',
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white70,
                  ),
                  items: const [
                    DropdownMenuItem(value: 'USD', child: Text('USD (\$)')),
                    DropdownMenuItem(value: 'EUR', child: Text('EUR (€)')),
                    DropdownMenuItem(value: 'GBP', child: Text('GBP (£)')),
                    DropdownMenuItem(value: 'PKR', child: Text('PKR (Rs)')),
                    DropdownMenuItem(value: 'INR', child: Text('INR (₹)')),
                    DropdownMenuItem(value: 'CAD', child: Text('CAD (C\$)')),
                    DropdownMenuItem(value: 'AUD', child: Text('AUD (A\$)')),
                  ],
                  onChanged: (value) async {
                    if (value == null) return;
                    setState(() => _settings.currencyCode = value);
                    await _persist();
                  },
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  title: const Text('Show currency symbol'),
                  subtitle: const Text('Prefix amounts with \$, €, £, etc.'),
                  value: _settings.showCurrencySymbol,
                  activeColor: BillColors.navy,
                  onChanged: (v) async {
                    setState(() => _settings.showCurrencySymbol = v);
                    await _persist();
                  },
                ),
                SwitchListTile(
                  title: const Text('Thousands separator'),
                  subtitle: const Text('Format 1,234.56 instead of 1234.56'),
                  value: _settings.useThousandsSeparator,
                  activeColor: BillColors.navy,
                  onChanged: (v) async {
                    setState(() => _settings.useThousandsSeparator = v);
                    await _persist();
                  },
                ),
                const Divider(height: 32),
                const Text(
                  'DEFAULTS',
                  style: TextStyle(
                    color: BillColors.muted,
                    letterSpacing: 1.1,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    'Default tip: ${_settings.defaultTipPercent.toStringAsFixed(0)}%',
                  ),
                  subtitle: Slider(
                    value: _settings.defaultTipPercent,
                    min: 0,
                    max: 40,
                    divisions: 40,
                    label: '${_settings.defaultTipPercent.toStringAsFixed(0)}%',
                    activeColor: BillColors.navy,
                    onChanged: (v) {
                      setState(() => _settings.defaultTipPercent = v);
                    },
                    onChangeEnd: (_) => _persist(),
                  ),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(
                    'Default tax: ${_settings.defaultTaxPercent.toStringAsFixed(0)}%',
                  ),
                  subtitle: Slider(
                    value: _settings.defaultTaxPercent,
                    min: 0,
                    max: 20,
                    divisions: 20,
                    label: '${_settings.defaultTaxPercent.toStringAsFixed(0)}%',
                    activeColor: BillColors.navy,
                    onChanged: (v) {
                      setState(() => _settings.defaultTaxPercent = v);
                    },
                    onChangeEnd: (_) => _persist(),
                  ),
                ),
                SwitchListTile(
                  title: const Text('Round up per person'),
                  subtitle: const Text(
                    'Ceil each share to the next whole unit',
                  ),
                  value: _settings.roundUpPerPerson,
                  activeColor: BillColors.navy,
                  onChanged: (v) async {
                    setState(() => _settings.roundUpPerPerson = v);
                    await _persist();
                  },
                ),
                SwitchListTile(
                  title: const Text('Auto-save on share'),
                  subtitle: const Text(
                    'Save a history row when you use Quick share',
                  ),
                  value: _settings.saveHistoryAutomatically,
                  activeColor: BillColors.navy,
                  onChanged: (v) async {
                    setState(() => _settings.saveHistoryAutomatically = v);
                    await _persist();
                  },
                ),
              ],
            ),
    );
  }
}
