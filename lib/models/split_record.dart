class SplitRecord {
  const SplitRecord({
    this.id,
    required this.billAmount,
    required this.people,
    required this.tipPercent,
    required this.taxPercent,
    required this.tipAmount,
    required this.taxAmount,
    required this.grandTotal,
    required this.perPerson,
    required this.createdAt,
    this.note = '',
  });

  final int? id;
  final double billAmount;
  final int people;
  final double tipPercent;
  final double taxPercent;
  final double tipAmount;
  final double taxAmount;
  final double grandTotal;
  final double perPerson;
  final DateTime createdAt;
  final String note;

  Map<String, dynamic> toMap() => {
        'id': id,
        'bill_amount': billAmount,
        'people': people,
        'tip_percent': tipPercent,
        'tax_percent': taxPercent,
        'tip_amount': tipAmount,
        'tax_amount': taxAmount,
        'grand_total': grandTotal,
        'per_person': perPerson,
        'created_at': createdAt.toIso8601String(),
        'note': note,
      };

  factory SplitRecord.fromMap(Map<String, dynamic> map) {
    return SplitRecord(
      id: map['id'] as int?,
      billAmount: (map['bill_amount'] as num).toDouble(),
      people: map['people'] as int,
      tipPercent: (map['tip_percent'] as num).toDouble(),
      taxPercent: (map['tax_percent'] as num).toDouble(),
      tipAmount: (map['tip_amount'] as num).toDouble(),
      taxAmount: (map['tax_amount'] as num).toDouble(),
      grandTotal: (map['grand_total'] as num).toDouble(),
      perPerson: (map['per_person'] as num).toDouble(),
      createdAt: DateTime.parse(map['created_at'] as String),
      note: (map['note'] as String?) ?? '',
    );
  }
}
