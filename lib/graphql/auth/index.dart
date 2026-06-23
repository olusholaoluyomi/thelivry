import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

final useUserHandler = () async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');

  if (token != null) {
    final parts = token.split('.');
    if (parts.length != 3) return true;

    final payload =
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
    final payloadMap = json.decode(payload);

    return payloadMap;
  }

  return null;
};

final isTokenExpired = (String key) async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString(key);

  if (token != null) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return true; // Invalid token format

      final payload =
          utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
      final payloadMap = json.decode(payload);

      if (payloadMap is! Map || !payloadMap.containsKey('exp')) return true;

      final exp = payloadMap['exp'] as int;
      final expiryDate = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
      final now = DateTime.now();

      return now.isAfter(expiryDate);
    } catch (e) {
      return true; // Treat malformed tokens as expired
    }
  }

  return true;
};

final onUserSignOut = () async {
  final prefs = await SharedPreferences.getInstance();
  prefs.remove('token');
};
