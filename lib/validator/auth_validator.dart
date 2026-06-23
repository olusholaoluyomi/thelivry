import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:thelivry_mobile_app/generated/auth/mutations.gql.dart';
import 'package:thelivry_mobile_app/graphql/auth/index.dart';
import 'package:thelivry_mobile_app/providers/home.dart';
import 'package:thelivry_mobile_app/screens/auth/login.dart';
import 'package:thelivry_mobile_app/navigation.dart';
import 'package:thelivry_mobile_app/utils/gql_client.dart';

import 'package:thelivry_mobile_app/providers/partner_mode.dart';

// Provider that owns all guard logic
final authGuardProvider = NotifierProvider<AuthGuard, bool>(AuthGuard.new);

class AuthGuard extends Notifier<bool> {
  bool _active = false;
  bool _navigatingToAuth = false;
  bool _refreshInFlight = false;
  bool _isAuthRoute = false;

  Timer? _userRefreshTimer;
  Timer? _partnerGuardTimer;
  DateTime _lastActivity = DateTime.now();

  static const _idleTimeout = Duration(minutes: 5);
  static const _partnerGuardInterval = Duration(seconds: 15);
  static const _userRefreshEvery = Duration(minutes: 5);
  static const _refreshSoonThreshold = Duration(seconds: 60);

  @override
  bool build() {
    // React to partnerMode change immediately (re-arm timers/loops)
    ref.listen<bool>(partnerModeProvider, (prev, next) {
      if (_active) _setupGuards();
    });

    ref.onDispose(() {
      _deactivateIfNeeded();
    });
    return false;
  }

  void setRouteIsAuth(bool isAuthRoute) {
    _isAuthRoute = isAuthRoute;
    if (_isAuthRoute) {
      _deactivateIfNeeded();
    } else {
      _activateIfNeeded();
    }
  }

  Future<void> onUserActivity() async {
    await _checkIdleAndPossiblyLogout();
    _lastActivity = DateTime.now();
  }

  Future<void> onAppResumed() async {
    await _checkIdleAndPossiblyLogout();
  }

  void _activateIfNeeded() {
    if (_active) return;
    _active = true;
    state = true;
    _validateTokenInBackground();
    _setupGuards();
  }

  void _deactivateIfNeeded() {
    _userRefreshTimer?.cancel();
    _partnerGuardTimer?.cancel();
    _userRefreshTimer = null;
    _partnerGuardTimer = null;
    _active = false;
    state = false;
  }

  Future<void> _setupGuards() async {
    final partnerMode = ref.read(partnerModeProvider);

    _userRefreshTimer?.cancel();
    _partnerGuardTimer?.cancel();

    debugPrint('[AuthGuard] setupGuards → partnerMode=$partnerMode');

    if (partnerMode) {
      _startPartnerGuardLoop();
    } else {
      await _refreshTokens();
      _userRefreshTimer = Timer.periodic(_userRefreshEvery, (_) async {
        await _refreshTokens();
      });
    }
  }

  void _goToLogin() {
    if (_navigatingToAuth || _isAuthRoute) return;
    _navigatingToAuth = true;
    _deactivateIfNeeded();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final nav = navigatorKey.currentState;
      if (nav == null) return;
      nav.pushNamedAndRemoveUntil(LoginScreen.route, (route) => false);
      _navigatingToAuth = false;
    });
  }

  void _startPartnerGuardLoop() {
    _partnerGuardTimer = Timer.periodic(_partnerGuardInterval, (_) async {
      final partnerMode = ref.read(partnerModeProvider);

      if (!partnerMode) {
        _setupGuards();
        return;
      }

      // If idle >= 5 minutes → logout
      final idleFor = DateTime.now().difference(_lastActivity);
      if (idleFor >= _idleTimeout) {
        try {
          await onUserSignOut();
        } catch (_) {}
        if (_isAuthRoute) return;
        _goToLogin();
        return;
      }

      // If active, refresh when close to expiry
      final left = await _timeLeftOnAccessToken();
      if (left != null && left <= _refreshSoonThreshold) {
        await _refreshTokens();
      }
    });
  }

  Future<Duration?> _timeLeftOnAccessToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) return null;

      final parts = token.split('.');
      if (parts.length != 3) return null;

      final payload =
          utf8.decode(base64Url.decode(base64Url.normalize(parts[1])));
      final payloadMap = json.decode(payload);

      if (payloadMap is! Map<String, dynamic> ||
          !payloadMap.containsKey('exp')) {
        return null;
      }

      final expVal = payloadMap['exp'];
      final exp = expVal is num ? expVal.toInt() : int.tryParse('$expVal');
      if (exp == null) return null;

      final expiryDate = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
      final now = DateTime.now();
      return expiryDate.difference(now);
    } catch (_) {
      return null;
    }
  }

  Future<void> _refreshTokens() async {
    try {
      if (_refreshInFlight) return;
      _refreshInFlight = true;

      final prefs = await SharedPreferences.getInstance();
      final refresh = prefs.getString('refresh') ?? '';
      final partnerMode = ref.read(partnerModeProvider);

      if (refresh.isEmpty) {
        try {
          await onUserSignOut();
        } catch (_) {}
        if (_isAuthRoute) return;
        _goToLogin();
        return;
      }

      final res = await clientRefresh(refresh).mutate$RefreshTokens();

      if (res.hasException) {
        if (_looksUnauthorized(res.exception) && partnerMode) {
          try {
            await onUserSignOut();
          } catch (_) {}
          if (_isAuthRoute) return;
          _goToLogin();
        }
        return;
      }

      final tokens = res.parsedData?.refreshTokens;
      if (tokens != null) {
        await prefs.setString('token', tokens.accessToken);
        await prefs.setString('refresh', tokens.refreshToken);
      }
    } catch (_) {
      // ignore background failures
    } finally {
      _refreshInFlight = false;
    }
  }

  Future<void> _checkIdleAndPossiblyLogout() async {
    if (_isAuthRoute) return;
    try {
      final partnerMode = ref.read(partnerModeProvider);
      if (!partnerMode) return;

      final idleFor = DateTime.now().difference(_lastActivity);
      if (idleFor >= _idleTimeout) {
        try {
          await onUserSignOut();
        } catch (_) {}
        _goToLogin();
      }
    } catch (_) {}
  }

  Future<void> _validateTokenInBackground() async {
    if (_isAuthRoute) return;

    final prefs = await SharedPreferences.getInstance();
    final refresh = prefs.getString('refresh') ?? '';
    if (refresh.isEmpty) {
      try {
        await onUserSignOut();
      } catch (_) {}
      if (_isAuthRoute) return;
      _goToLogin();
      return;
    }

    try {
      ref.read(userProvider.notifier).loadUser();
    } catch (_) {}
  }

  bool _looksUnauthorized(dynamic exception) {
    try {
      if (exception == null) return false;

      final gqlErrors = exception.graphqlErrors as List<dynamic>? ?? const [];
      final hasGqlUnauthed = gqlErrors.any((e) {
        final code = (e.extensions?['code'] ?? '').toString().toUpperCase();
        final msg = (e.message ?? '').toString().toUpperCase();
        return code == 'UNAUTHENTICATED' ||
            code == 'FORBIDDEN' ||
            msg.contains('UNAUTHENTICATED') ||
            msg.contains('UNAUTHORIZED') ||
            msg.contains('FORBIDDEN');
      });

      if (hasGqlUnauthed) return true;

      final le = exception.linkException?.toString().toUpperCase() ?? '';
      if (le.contains('401') ||
          le.contains('403') ||
          le.contains('UNAUTHORIZED') ||
          le.contains('UNAUTHENTICATED') ||
          le.contains('FORBIDDEN')) {
        return true;
      }
    } catch (_) {}
    return false;
  }
}

// Thin widget wrapper that forwards route/lifecycle/user-activity to the provider
class AuthValidator extends ConsumerStatefulWidget {
  const AuthValidator({super.key, required this.child});
  final Widget? child;

  @override
  ConsumerState<AuthValidator> createState() => _AuthValidatorState();
}

class _AuthValidatorState extends ConsumerState<AuthValidator>
    with WidgetsBindingObserver {
  bool _ran = false;

  bool get _isAuthOrSignupPage {
    final name = ModalRoute.of(context)?.settings.name ?? '';
    return name == LoginScreen.route ||
        name == '/getting-started' ||
        name.startsWith('/auth/');
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_ran) return;
      _ran = true;
      ref.read(authGuardProvider.notifier).setRouteIsAuth(_isAuthOrSignupPage);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(authGuardProvider.notifier).setRouteIsAuth(_isAuthOrSignupPage);
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(authGuardProvider.notifier).onAppResumed();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(authGuardProvider.notifier).setRouteIsAuth(_isAuthOrSignupPage);
    });

    return Listener(
      onPointerDown: (_) =>
          ref.read(authGuardProvider.notifier).onUserActivity(),
      behavior: HitTestBehavior.translucent,
      child: widget.child ?? const SizedBox.shrink(),
    );
  }
}
