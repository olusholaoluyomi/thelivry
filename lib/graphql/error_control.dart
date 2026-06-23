import 'package:graphql_flutter/graphql_flutter.dart';

class GqlErrorOptions extends ContextEntry {
  const GqlErrorOptions({
    this.showToast = true,
    this.overrideMessage,
    this.onError, // per-request callback
  });

  final bool showToast;
  final String? overrideMessage;
  final void Function(GqlRequestError error)? onError;

  @override
  List<Object?> get fieldsForEquality => [showToast, overrideMessage, onError];
}

class GqlRequestError {
  GqlRequestError({
    required this.message,
    required this.isNetwork,
    this.code,
    this.original,
  });

  final String message;
  final bool isNetwork; // true for LinkException
  final String? code; // extensions['code']
  final Object? original;
}

// Plug in your own toast function once (e.g., from your widget util)
typedef GqlToastFn = void Function(String message,
    {bool isNetwork, String? code});
GqlToastFn? _toast;

void setGqlToastHandler(GqlToastFn fn) => _toast = fn;
void showToast(String message, {required bool isNetwork, String? code}) {
  final t = _toast;
  if (t != null) t(message, isNetwork: isNetwork, code: code);
}
