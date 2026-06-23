import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:thelivry_mobile_app/graphql/error_control.dart';

// Debug link to log operations, variables, and responses.
final Link debugLink = Link.function((request, [forward]) {
  // Identify operation type
  String type = 'QUERY';
  try {
    if (request.isSubscription) {
      type = 'SUBSCRIPTION';
    } else if (request.isMutation) {
      type = 'MUTATION';
    }
  } catch (_) {}
  final name = request.operation.operationName ?? '<unnamed>';
  if (kDebugMode) {
    debugPrint('[GQL][$type][REQ] $name vars=${request.variables}');
  }

  final next = forward?.call(request) ?? const Stream.empty();
  return next.transform(StreamTransformer.fromHandlers(
    handleData: (resp, sink) {
      if (kDebugMode) {
        if (resp.errors != null && resp.errors!.isNotEmpty) {
          debugPrint('[GQL][$type][ERR] $name errors=${resp.errors}');
        } else {
          final keys = resp.data?.keys.toList();
          debugPrint('[GQL][$type][RES] $name dataKeys=$keys');
        }
      }
      sink.add(resp);
    },
    handleError: (error, stack, sink) {
      if (kDebugMode) {
        debugPrint('[GQL][$type][EXC] $name error=$error');
      }
      sink.addError(error, stack);
    },
  ));
});

final httpLink = HttpLink(
  'https://thelivry-backend.onrender.com/graphql',
  // 'http://192.168.1.41:5001/graphql',
);

final wsLink = WebSocketLink(
  // Use wss in production/over HTTPS
  'wss://thelivry-backend.onrender.com/graphql',
  // 'ws://192.168.1.41:5001/graphql',
  subProtocol: GraphQLProtocol.graphqlTransportWs,
  config: SocketClientConfig(
    autoReconnect: true,
    inactivityTimeout: const Duration(minutes: 1),
    initialPayload: () async {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');
      if (token == null || token.isEmpty) return {};
      return {
        HttpHeaders.authorizationHeader: 'Bearer $token',
      };
    },
    onConnectionLost: (code, reason) {
      print('Connection lost: $code, reason: $reason');
      return null;
    },
  ),
);

final errorLink = ErrorLink(
  onGraphQLError: (request, forward, response) {
    final opts = request.context.entry<GqlErrorOptions>();
    for (final err in response.errors ?? const []) {
      final code = err.extensions?['code']?.toString();
      final e = GqlRequestError(
        message: opts?.overrideMessage ?? err.message,
        isNetwork: false,
        code: code,
        original: err,
      );
      opts?.onError?.call(e);
      if (opts?.showToast ?? true) {
        showToast(e.message, isNetwork: false, code: code);
      }
      debugPrint('GraphQL Error: ${err.message} (code: $code)');
      print('GraphQL Error: ${err.message} (code: $code)');
    }
    return null; // do not retry; propagate the original result
  },
  onException: (request, forward, exception) {
    final opts = request.context.entry<GqlErrorOptions>();
    final friendly = opts?.overrideMessage ??
        (exception is NetworkException
            ? 'Network error. Check your connection.'
            : exception is ServerException
                ? 'Server error. Please try again.'
                : 'Unexpected network error.');
    final e = GqlRequestError(
      message: friendly,
      isNetwork: true,
      code: exception.runtimeType.toString(),
      original: exception,
    );
    opts?.onError?.call(e);
    if (opts?.showToast ?? true) {
      showToast(e.message, isNetwork: true, code: e.code);
    }
    debugPrint('Network Error: $exception');
    return null; // do not retry; propagate the original error
  },
);

final authLink = AuthLink(
  getToken: () async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    // print(token);
    return (token == null || token.isEmpty) ? null : 'Bearer $token';
  },
);

final _link = Link.from([
  debugLink,
  errorLink,
  Link.split(
    (request) => request.isSubscription,
    wsLink,
    authLink.concat(httpLink),
  ),
]);

final GraphQLClient client = GraphQLClient(
  link: _link,
  cache: GraphQLCache(store: InMemoryStore()),
  queryRequestTimeout: Duration(seconds: 60),
  defaultPolicies: DefaultPolicies(
    query: Policies(
      fetch: FetchPolicy.cacheAndNetwork,
      cacheReread: CacheRereadPolicy.mergeOptimistic,
      error: ErrorPolicy.none,
    ),
    watchQuery: Policies(
      fetch: FetchPolicy.cacheAndNetwork,
      cacheReread: CacheRereadPolicy.mergeOptimistic,
      error: ErrorPolicy.none,
    ),
    mutate: Policies(
      fetch: FetchPolicy.networkOnly,
      error: ErrorPolicy.none,
    ),
    subscribe: Policies(
      fetch: FetchPolicy.noCache,
      error: ErrorPolicy.none,
    ),
    watchMutation: Policies(
      fetch: FetchPolicy.noCache,
      error: ErrorPolicy.none,
    ),
  ),
);

//  get-graphql-schema https://thelivry-backend.onrender.com/graphql > ./lib/graphql/schema.graphql
//  get-graphql-schema https://192.168.1.41:5001/graphql > ./lib/graphql/schema.graphql
// dart run build_runner build
