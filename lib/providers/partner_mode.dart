import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PartnerModeController extends Notifier<bool> {
  static const _key = 'partnerMode';

  @override
  bool build() {
    _loadInitial();
    return false; // default until SharedPreferences loads
  }

  Future<void> _loadInitial() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getBool(_key);
    if (saved != null && saved != state) {
      state = saved;
    }
  }

  Future<void> setPartnerMode(bool value) async {
    if (state == value) return;
    state = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }

  Future<void> toggle() => setPartnerMode(!state);
}

final partnerModeProvider =
    NotifierProvider<PartnerModeController, bool>(PartnerModeController.new);
