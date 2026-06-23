import 'package:graphql_flutter/graphql_flutter.dart';

GraphQLClient clientRefresh(String token) {
  final httpLink = HttpLink(
    'https://thelivry-backend.onrender.com/graphql',
    defaultHeaders: <String, String>{'Authorization': 'Bearer $token'},
  );

  final GraphQLClient cl = GraphQLClient(
    link: httpLink,
    cache: GraphQLCache(store: InMemoryStore()),
    queryRequestTimeout: Duration(seconds: 30),
    defaultPolicies: DefaultPolicies(
      mutate: Policies(
        fetch: FetchPolicy.noCache,
        error: ErrorPolicy.none,
      ),
      query: Policies(
        fetch: FetchPolicy.noCache,
        error: ErrorPolicy.none,
      ),
    ),
  );

  return cl;
}
