import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthState {
  String? email;
  String? phone;
  bool isPhoneVerify;
  AuthState({
    this.email,
    this.phone,
    this.isPhoneVerify = false,
  });
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => AuthState();

  void set({
    String? email,
    String? phone,
    bool? isPhoneVerify,
  }) {
    state = AuthState(
      email: email ?? state.email,
      phone: phone ?? state.phone,
      isPhoneVerify: isPhoneVerify ?? state.isPhoneVerify,
    );
  }
}

final authProvider =
    NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);
