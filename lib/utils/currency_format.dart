import 'package:intl/intl.dart';

final NumberFormat _nairaFormat = NumberFormat.currency(
  locale: 'en_NG',
  symbol: '₦',
  decimalDigits: 0,
);

final NumberFormat _nairaCompact = NumberFormat.compactCurrency(
  locale: 'en_NG',
  symbol: '₦',
  decimalDigits: 1,
);

String formatAmount(String? amount) {
  final n = num.tryParse(amount ?? '');
  if (n == null) return '₦0';
  // Use compact for 1,000 and above; otherwise use the regular currency format
  return n.abs() >= 10000 ? _nairaCompact.format(n) : _nairaFormat.format(n);
}
