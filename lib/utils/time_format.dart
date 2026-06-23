import 'package:intl/intl.dart';

String formatTime(dynamic isoOrMillis) {
  try {
    DateTime dt;
    if (isoOrMillis is int) {
      dt = DateTime.fromMillisecondsSinceEpoch(isoOrMillis);
    } else if (isoOrMillis is String) {
      dt = DateTime.parse(isoOrMillis);
    } else {
      return '';
    }
    final hh = dt.hour.toString().padLeft(2, '0');
    final mm = dt.minute.toString().padLeft(2, '0');
    return '$hh:$mm';
  } catch (_) {
    return '';
  }
}

String formatDateLabel(dynamic isoOrMillis,
    {String? locale, bool upper = false}) {
  try {
    DateTime dt;
    if (isoOrMillis is int) {
      dt = DateTime.fromMillisecondsSinceEpoch(isoOrMillis);
    } else if (isoOrMillis is String) {
      dt = DateTime.parse(isoOrMillis);
    } else {
      return '';
    }
    // Adjust to local if your API returns UTC (optional):
    // dt = dt.toLocal();

    final s = DateFormat('EEE, d MMMM, y', locale).format(dt);
    return upper ? s.toUpperCase() : s;
  } catch (_) {
    return '';
  }
}

String _ordinal(int day) {
  if (day >= 11 && day <= 13) return '${day}th';
  switch (day % 10) {
    case 1:
      return '${day}st';
    case 2:
      return '${day}nd';
    case 3:
      return '${day}rd';
    default:
      return '${day}th';
  }
}

/// Returns 'Today', 'Yesterday', '2 days ago', or 'February 6th[, 2024]'
String formatRelativeDay(dynamic input, {String? locale, DateTime? now}) {
  try {
    DateTime dt;
    if (input is int) {
      dt = DateTime.fromMillisecondsSinceEpoch(input);
    } else if (input is String) {
      dt = DateTime.parse(input);
    } else if (input is DateTime) {
      dt = input;
    } else {
      return '';
    }

    final today = (now ?? DateTime.now()).toLocal();
    final date = dt.toLocal();

    // Compare by date only
    final a = DateTime(today.year, today.month, today.day);
    final b = DateTime(date.year, date.month, date.day);
    final diffDays = a.difference(b).inDays;

    if (diffDays <= 0) return 'Today';
    if (diffDays == 1) return 'Yesterday';
    if (diffDays <= 7) return '$diffDays days ago';

    final month = DateFormat('MMMM', locale).format(date);
    final day = _ordinal(date.day);
    if (date.year == today.year) {
      return '$month $day';
    } else {
      return '$month $day, ${date.year}';
    }
  } catch (_) {
    return '';
  }
}

String formatMmSs(int totalSeconds) {
  final m = totalSeconds ~/ 60;
  final s = totalSeconds % 60;
  return '$m:${s.toString().padLeft(2, '0')}';
}

const Duration negotiationTime = Duration(seconds: 30);
