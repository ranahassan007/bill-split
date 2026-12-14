import 'package:bill_split/models/split_record.dart';
import 'package:bill_split/services/settings_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('SplitRecord maps to and from database rows', () {
    final record = SplitRecord(
      id: 1,
      billAmount: 48.5,
      people: 3,
      tipPercent: 18,
      taxPercent: 8,
      tipAmount: 9.4,
      taxAmount: 3.88,
      grandTotal: 61.78,
      perPerson: 20.59,
      createdAt: DateTime(2026, 12, 13, 21, 0),
      note: 'Dinner',
    );

    final map = record.toMap();
    final restored = SplitRecord.fromMap(map);

    expect(restored.id, 1);
    expect(restored.billAmount, 48.5);
    expect(restored.people, 3);
    expect(restored.tipPercent, 18);
    expect(restored.note, 'Dinner');
  });

  test('SettingsService formats money with defaults', () {
    final settings = SettingsService.instance;
    expect(settings.defaultTipPercent, greaterThan(0));
    expect(settings.currencyCode, 'USD');
    expect(settings.money(12.5), contains('12.50'));
  });
}
