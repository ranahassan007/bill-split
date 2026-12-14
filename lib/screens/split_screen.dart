import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../database/split_database.dart';
import '../models/split_record.dart';
import '../services/settings_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/brand_logo.dart';
import 'history_screen.dart';

class SplitScreen extends StatefulWidget {
  const SplitScreen({super.key});

  @override
  State<SplitScreen> createState() => _SplitScreenState();
}

class _SplitScreenState extends State<SplitScreen> {
  static const tipPresets = [10.0, 15.0, 18.0, 20.0, 25.0];

  final _settings = SettingsService.instance;
  final _billController = TextEditingController(text: '48.50');
  final _peopleController = TextEditingController(text: '3');
  final _noteController = TextEditingController();

  double _tipPercent = 18;
  double _taxPercent = 0;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _bootstrap();
    _billController.addListener(_onChanged);
    _peopleController.addListener(_onChanged);
  }

  Future<void> _bootstrap() async {
    await _settings.load();
    setState(() {
      _tipPercent = _settings.defaultTipPercent;
      _taxPercent = _settings.defaultTaxPercent;
      _ready = true;
    });
  }

  Future<void> _reloadSettings() async {
    await _settings.load();
    setState(() {
      _tipPercent = _settings.defaultTipPercent;
      _taxPercent = _settings.defaultTaxPercent;
    });
  }

  void _onChanged() => setState(() {});

  @override
  void dispose() {
    _billController
      ..removeListener(_onChanged)
      ..dispose();
    _peopleController
      ..removeListener(_onChanged)
      ..dispose();
    _noteController.dispose();
    super.dispose();
  }

  double get _bill => double.tryParse(_billController.text) ?? 0;
  int get _people {
    final value = int.tryParse(_peopleController.text) ?? 1;
    return value < 1 ? 1 : value;
  }

  double get _taxAmount => _bill * (_taxPercent / 100);
  double get _subtotalAfterTax => _bill + _taxAmount;
  double get _tipAmount => _subtotalAfterTax * (_tipPercent / 100);
  double get _grandTotal => _subtotalAfterTax + _tipAmount;
  double get _perPersonRaw => _grandTotal / _people;
  double get _perPerson {
    if (!_settings.roundUpPerPerson) {
      return double.parse(_perPersonRaw.toStringAsFixed(2));
    }
    return _perPersonRaw.ceilToDouble();
  }

  Future<void> _saveSplit() async {
    final record = SplitRecord(
      billAmount: _bill,
      people: _people,
      tipPercent: _tipPercent,
      taxPercent: _taxPercent,
      tipAmount: _tipAmount,
      taxAmount: _taxAmount,
      grandTotal: _grandTotal,
      perPerson: _perPerson,
      createdAt: DateTime.now(),
      note: _noteController.text.trim(),
    );
    await SplitDatabase.instance.insert(record);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Split saved to history')),
    );
  }

  Future<void> _maybeAutoSave() async {
    if (_settings.saveHistoryAutomatically && _bill > 0) {
      await _saveSplit();
    }
  }

  @override
  Widget build(BuildContext context) {
    final money = _settings.money;

    return Scaffold(
      drawer: AppDrawer(onSettingsChanged: _reloadSettings),
      appBar: AppBar(
        title: const Row(
          children: [
            BrandIconMark(size: 28),
            SizedBox(width: 10),
            Text('Bill Split', style: TextStyle(fontWeight: FontWeight.w800)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'History',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
            },
            icon: const Icon(Icons.history),
          ),
        ],
      ),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                children: [
                  const Text(
                    'FORMS · TIPS · MONEY FORMATTING · SQLITE',
                    style: TextStyle(
                      color: BillColors.muted,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Enter the bill, people, tax and tip — see each person’s share instantly.',
                    style: TextStyle(color: BillColors.muted, height: 1.4),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _billController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9.]'),
                            ),
                          ],
                          decoration: const InputDecoration(
                            labelText: 'Bill total',
                            filled: true,
                            fillColor: Colors.white70,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _peopleController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          decoration: const InputDecoration(
                            labelText: 'People',
                            filled: true,
                            fillColor: Colors.white70,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Tax (${_taxPercent.toStringAsFixed(0)}%)',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  Slider(
                    value: _taxPercent,
                    min: 0,
                    max: 20,
                    divisions: 20,
                    label: '${_taxPercent.toStringAsFixed(0)}%',
                    activeColor: BillColors.navy,
                    onChanged: (v) => setState(() => _taxPercent = v),
                  ),
                  const SizedBox(height: 8),
                  const Text('Tip', style: TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: tipPresets.map((preset) {
                      final selected = _tipPercent == preset;
                      return ChoiceChip(
                        label: Text('${preset.toStringAsFixed(0)}%'),
                        selected: selected,
                        selectedColor: BillColors.navy,
                        labelStyle: TextStyle(
                          color: selected
                              ? const Color(0xFFF0F4F8)
                              : BillColors.ink,
                          fontWeight: FontWeight.w600,
                        ),
                        onSelected: (_) => setState(() => _tipPercent = preset),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Text('Custom tip'),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 88,
                        child: TextField(
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            hintText: _tipPercent.toStringAsFixed(0),
                            border: const OutlineInputBorder(),
                            isDense: true,
                          ),
                          onChanged: (value) {
                            final parsed = double.tryParse(value);
                            if (parsed == null) return;
                            setState(
                              () => _tipPercent = parsed.clamp(0, 100),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text('%'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _noteController,
                    decoration: const InputDecoration(
                      labelText: 'Note (optional)',
                      hintText: 'Dinner with friends',
                      filled: true,
                      fillColor: Colors.white70,
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 22),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: BillColors.navy,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'EACH PERSON PAYS',
                          style: TextStyle(
                            color: BillColors.gold,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          money(_perPerson),
                          style: const TextStyle(
                            color: Color(0xFFF0F4F8),
                            fontSize: 44,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            _stat('Tax', money(_taxAmount)),
                            _stat('Tip', money(_tipAmount)),
                            _stat('Total', money(_grandTotal)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Split across $_people ${_people == 1 ? 'person' : 'people'}'
                          '${_settings.roundUpPerPerson ? ' · rounded up' : ''}',
                          style: TextStyle(
                            color: const Color(0xFFF0F4F8)
                                .withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _bill <= 0 ? null : _saveSplit,
                    icon: const Icon(Icons.save_outlined),
                    label: const Text('Save split to history'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: _bill <= 0
                        ? null
                        : () async {
                            final messenger = ScaffoldMessenger.of(context);
                            final shareText =
                                'Share tip: each pays ${money(_perPerson)}';
                            await _maybeAutoSave();
                            messenger.showSnackBar(
                              SnackBar(content: Text(shareText)),
                            );
                          },
                    icon: const Icon(Icons.ios_share),
                    label: const Text('Quick share summary'),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _stat(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: const Color(0xFFF0F4F8).withValues(alpha: 0.65),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFFF0F4F8),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
