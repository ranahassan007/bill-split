import 'package:flutter/material.dart';

import '../database/split_database.dart';
import '../models/split_record.dart';
import '../services/settings_service.dart';
import '../theme/app_theme.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late Future<List<SplitRecord>> _future;

  @override
  void initState() {
    super.initState();
    _future = SplitDatabase.instance.getAll();
  }

  Future<void> _refresh() async {
    setState(() {
      _future = SplitDatabase.instance.getAll();
    });
  }

  Future<void> _clearAll() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear history?'),
        content: const Text('This permanently deletes every saved split.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (confirm != true) return;
    await SplitDatabase.instance.clear();
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final money = SettingsService.instance.money;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Split history'),
        actions: [
          IconButton(
            tooltip: 'Clear all',
            onPressed: _clearAll,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
      body: FutureBuilder<List<SplitRecord>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          final records = snapshot.data ?? [];
          if (records.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text(
                  'No splits saved yet.\nCalculate a bill and tap Save.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: BillColors.muted, height: 1.5),
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              itemCount: records.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final r = records[index];
                final when =
                    '${r.createdAt.year}-${r.createdAt.month.toString().padLeft(2, '0')}-${r.createdAt.day.toString().padLeft(2, '0')} '
                    '${r.createdAt.hour.toString().padLeft(2, '0')}:${r.createdAt.minute.toString().padLeft(2, '0')}';
                return Dismissible(
                  key: ValueKey(r.id ?? index),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    decoration: BoxDecoration(
                      color: Colors.red.shade400,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  onDismissed: (_) async {
                    if (r.id != null) {
                      await SplitDatabase.instance.delete(r.id!);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: BillColors.mist),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                money(r.perPerson),
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w800,
                                  color: BillColors.navy,
                                ),
                              ),
                            ),
                            Text(
                              'each · ${r.people} people',
                              style: const TextStyle(
                                color: BillColors.muted,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Bill ${money(r.billAmount)} · tip ${r.tipPercent.toStringAsFixed(0)}% · tax ${r.taxPercent.toStringAsFixed(0)}%',
                          style: const TextStyle(color: BillColors.muted),
                        ),
                        if (r.note.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            r.note,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ],
                        const SizedBox(height: 4),
                        Text(
                          when,
                          style: const TextStyle(
                            color: BillColors.muted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
