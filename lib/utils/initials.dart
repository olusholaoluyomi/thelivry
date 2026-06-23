// Helper to safely compute initials
String initial(String v) {
  final trimmed = v.trim();
  if (trimmed.isEmpty) return '';
  // substring is safer than split('') and avoids RangeError
  return trimmed.substring(0, 1).toUpperCase();
}
