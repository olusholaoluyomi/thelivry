import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SavedAddress {
  String address;
  List<double> coordinates; // [lat, lon]
  bool lastSelection;
  SavedAddress({
    required this.address,
    required this.coordinates,
    this.lastSelection = true,
  });

  factory SavedAddress.fromJson(Map<String, dynamic> json) {
    final coordsRaw = json['coordinates'];
    return SavedAddress(
      address: json['address'] as String,
      lastSelection: (json['lastSelection'] as bool),
      coordinates:
          (coordsRaw as List).map((e) => (e as num).toDouble()).toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'address': address,
        'coordinates': coordinates,
        'lastSelection': lastSelection,
      };
}

class CurrentAddressNotifier extends Notifier<SavedAddress?> {
  static const _key = 'current_address';

  @override
  SavedAddress? build() {
    Future.microtask(loadAddress);
    return null;
  }

  Future<void> saveNew(SavedAddress val) async {
    state = val;
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(val.toJson());
    await prefs.setString(_key, encoded);
  }

  Future<void> loadAddress() async {
    final prefs = await SharedPreferences.getInstance();
    final add = prefs.getString(_key);
    if (add == null) return;
    final decoded = SavedAddress.fromJson(jsonDecode(add));
    state = decoded;
  }
}

final currentAddressProvider =
    NotifierProvider<CurrentAddressNotifier, SavedAddress?>(
        CurrentAddressNotifier.new);

class CachedAddressNotifier extends Notifier<List<SavedAddress>> {
  static const _key = 'cached_address';

  @override
  List<SavedAddress> build() {
    Future.microtask(loadAddress);
    return [];
  }

  Future<void> saveNew(SavedAddress val) async {
    final id = "${val.coordinates[0]}${val.coordinates[1]}";
    final find = state
        .where(
          (el) => "${el.coordinates[0]}${el.coordinates[1]}" == id,
        )
        .toList();

    if (find.isEmpty) {
      final newList = [
        val,
        ...state.map((el) {
          return SavedAddress(
            address: el.address,
            coordinates: el.coordinates,
            lastSelection: false,
          );
        })
      ];
      state = newList;
      final prefs = await SharedPreferences.getInstance();
      final encoded = newList.map((e) => jsonEncode(e.toJson())).toList();
      await prefs.setStringList(_key, encoded);
    }
  }

  Future<void> setAll(List<SavedAddress> items) async {
    final prefs = await SharedPreferences.getInstance();
    state = items;
    final encoded = items.map((e) => jsonEncode(e.toJson())).toList();
    await prefs.setStringList(_key, encoded);
  }

  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    state = [];
    await prefs.remove(_key);
  }

  Future<void> loadAddress() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key);
    if (list == null) return;
    final decoded = list
        .map((s) => jsonDecode(s) as Map<String, dynamic>)
        .map(SavedAddress.fromJson)
        .toList();
    state = decoded;
  }
}

final cachedAddressProvider =
    NotifierProvider<CachedAddressNotifier, List<SavedAddress>>(
        CachedAddressNotifier.new);
