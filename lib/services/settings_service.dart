import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  SettingsService._();
  static final SettingsService instance = SettingsService._();

  double defaultTipPercent = 18;
  double defaultTaxPercent = 0;
  String currencyCode = 'USD';
  bool showCurrencySymbol = true;
  bool useThousandsSeparator = true;
  bool roundUpPerPerson = false;
  bool saveHistoryAutomatically = true;

  static const _symbols = {
    'USD': '\$',
    'EUR': '€',
    'GBP': '£',
    'PKR': 'Rs',
    'INR': '₹',
    'CAD': 'C\$',
    'AUD': 'A\$',
  };

  String get currencySymbol => _symbols[currencyCode] ?? currencyCode;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    defaultTipPercent = prefs.getDouble('tip') ?? 18;
    defaultTaxPercent = prefs.getDouble('tax') ?? 0;
    currencyCode = prefs.getString('currency_code') ?? 'USD';
    showCurrencySymbol = prefs.getBool('show_symbol') ?? true;
    useThousandsSeparator = prefs.getBool('thousands') ?? true;
    roundUpPerPerson = prefs.getBool('round_up') ?? false;
    saveHistoryAutomatically = prefs.getBool('auto_save') ?? true;
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('tip', defaultTipPercent);
    await prefs.setDouble('tax', defaultTaxPercent);
    await prefs.setString('currency_code', currencyCode);
    await prefs.setBool('show_symbol', showCurrencySymbol);
    await prefs.setBool('thousands', useThousandsSeparator);
    await prefs.setBool('round_up', roundUpPerPerson);
    await prefs.setBool('auto_save', saveHistoryAutomatically);
  }

  String money(double value) {
    final pattern = useThousandsSeparator ? '#,##0.00' : '0.00';
    final formatted = NumberFormat(pattern).format(value);
    if (!showCurrencySymbol) return formatted;
    return '$currencySymbol$formatted';
  }
}
