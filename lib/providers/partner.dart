import 'package:flutter_riverpod/flutter_riverpod.dart';

class _PartnerOnlineNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void set(bool value) => state = value;
  void toggle() => state = !state;
}

final isPartnerOnline =
    NotifierProvider<_PartnerOnlineNotifier, bool>(_PartnerOnlineNotifier.new);
