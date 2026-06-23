import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetPartnerOfferByDelivery {
  factory Variables$Query$GetPartnerOfferByDelivery({
    required String deliveryId,
  }) =>
      Variables$Query$GetPartnerOfferByDelivery._({r'deliveryId': deliveryId});

  Variables$Query$GetPartnerOfferByDelivery._(this._$data);

  factory Variables$Query$GetPartnerOfferByDelivery.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$deliveryId = data['deliveryId'];
    result$data['deliveryId'] = (l$deliveryId as String);
    return Variables$Query$GetPartnerOfferByDelivery._(result$data);
  }

  Map<String, dynamic> _$data;

  String get deliveryId => (_$data['deliveryId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$deliveryId = deliveryId;
    result$data['deliveryId'] = l$deliveryId;
    return result$data;
  }

  CopyWith$Variables$Query$GetPartnerOfferByDelivery<
    Variables$Query$GetPartnerOfferByDelivery
  >
  get copyWith =>
      CopyWith$Variables$Query$GetPartnerOfferByDelivery(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetPartnerOfferByDelivery ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$deliveryId = deliveryId;
    final lOther$deliveryId = other.deliveryId;
    if (l$deliveryId != lOther$deliveryId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$deliveryId = deliveryId;
    return Object.hashAll([l$deliveryId]);
  }
}

abstract class CopyWith$Variables$Query$GetPartnerOfferByDelivery<TRes> {
  factory CopyWith$Variables$Query$GetPartnerOfferByDelivery(
    Variables$Query$GetPartnerOfferByDelivery instance,
    TRes Function(Variables$Query$GetPartnerOfferByDelivery) then,
  ) = _CopyWithImpl$Variables$Query$GetPartnerOfferByDelivery;

  factory CopyWith$Variables$Query$GetPartnerOfferByDelivery.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetPartnerOfferByDelivery;

  TRes call({String? deliveryId});
}

class _CopyWithImpl$Variables$Query$GetPartnerOfferByDelivery<TRes>
    implements CopyWith$Variables$Query$GetPartnerOfferByDelivery<TRes> {
  _CopyWithImpl$Variables$Query$GetPartnerOfferByDelivery(
    this._instance,
    this._then,
  );

  final Variables$Query$GetPartnerOfferByDelivery _instance;

  final TRes Function(Variables$Query$GetPartnerOfferByDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? deliveryId = _undefined}) => _then(
    Variables$Query$GetPartnerOfferByDelivery._({
      ..._instance._$data,
      if (deliveryId != _undefined && deliveryId != null)
        'deliveryId': (deliveryId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetPartnerOfferByDelivery<TRes>
    implements CopyWith$Variables$Query$GetPartnerOfferByDelivery<TRes> {
  _CopyWithStubImpl$Variables$Query$GetPartnerOfferByDelivery(this._res);

  TRes _res;

  call({String? deliveryId}) => _res;
}

class Query$GetPartnerOfferByDelivery {
  Query$GetPartnerOfferByDelivery({
    required this.getPartnerOfferByDelivery,
    this.$__typename = 'Query',
  });

  factory Query$GetPartnerOfferByDelivery.fromJson(Map<String, dynamic> json) {
    final l$getPartnerOfferByDelivery = json['getPartnerOfferByDelivery'];
    final l$$__typename = json['__typename'];
    return Query$GetPartnerOfferByDelivery(
      getPartnerOfferByDelivery:
          Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery.fromJson(
            (l$getPartnerOfferByDelivery as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery
  getPartnerOfferByDelivery;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getPartnerOfferByDelivery = getPartnerOfferByDelivery;
    _resultData['getPartnerOfferByDelivery'] = l$getPartnerOfferByDelivery
        .toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getPartnerOfferByDelivery = getPartnerOfferByDelivery;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getPartnerOfferByDelivery, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetPartnerOfferByDelivery ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getPartnerOfferByDelivery = getPartnerOfferByDelivery;
    final lOther$getPartnerOfferByDelivery = other.getPartnerOfferByDelivery;
    if (l$getPartnerOfferByDelivery != lOther$getPartnerOfferByDelivery) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetPartnerOfferByDelivery
    on Query$GetPartnerOfferByDelivery {
  CopyWith$Query$GetPartnerOfferByDelivery<Query$GetPartnerOfferByDelivery>
  get copyWith => CopyWith$Query$GetPartnerOfferByDelivery(this, (i) => i);
}

abstract class CopyWith$Query$GetPartnerOfferByDelivery<TRes> {
  factory CopyWith$Query$GetPartnerOfferByDelivery(
    Query$GetPartnerOfferByDelivery instance,
    TRes Function(Query$GetPartnerOfferByDelivery) then,
  ) = _CopyWithImpl$Query$GetPartnerOfferByDelivery;

  factory CopyWith$Query$GetPartnerOfferByDelivery.stub(TRes res) =
      _CopyWithStubImpl$Query$GetPartnerOfferByDelivery;

  TRes call({
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery?
    getPartnerOfferByDelivery,
    String? $__typename,
  });
  CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery<TRes>
  get getPartnerOfferByDelivery;
}

class _CopyWithImpl$Query$GetPartnerOfferByDelivery<TRes>
    implements CopyWith$Query$GetPartnerOfferByDelivery<TRes> {
  _CopyWithImpl$Query$GetPartnerOfferByDelivery(this._instance, this._then);

  final Query$GetPartnerOfferByDelivery _instance;

  final TRes Function(Query$GetPartnerOfferByDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getPartnerOfferByDelivery = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetPartnerOfferByDelivery(
      getPartnerOfferByDelivery:
          getPartnerOfferByDelivery == _undefined ||
              getPartnerOfferByDelivery == null
          ? _instance.getPartnerOfferByDelivery
          : (getPartnerOfferByDelivery
                as Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery<TRes>
  get getPartnerOfferByDelivery {
    final local$getPartnerOfferByDelivery = _instance.getPartnerOfferByDelivery;
    return CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery(
      local$getPartnerOfferByDelivery,
      (e) => call(getPartnerOfferByDelivery: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetPartnerOfferByDelivery<TRes>
    implements CopyWith$Query$GetPartnerOfferByDelivery<TRes> {
  _CopyWithStubImpl$Query$GetPartnerOfferByDelivery(this._res);

  TRes _res;

  call({
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery?
    getPartnerOfferByDelivery,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery<TRes>
  get getPartnerOfferByDelivery =>
      CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery.stub(
        _res,
      );
}

const documentNodeQueryGetPartnerOfferByDelivery = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetPartnerOfferByDelivery'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'deliveryId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getPartnerOfferByDelivery'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'deliveryId'),
                value: VariableNode(name: NameNode(value: 'deliveryId')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'id'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'amount'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'createdAt'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'updatedAt'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'userStatus'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'partnerStatus'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'offeredAt'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'negotiations'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'amount'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'role'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'timestamp'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: 'partner'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'id'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'email'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'firstName'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'lastName'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: '__typename'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                    ],
                  ),
                ),
                FieldNode(
                  name: NameNode(value: '__typename'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
              ],
            ),
          ),
          FieldNode(
            name: NameNode(value: '__typename'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: null,
          ),
        ],
      ),
    ),
  ],
);
Query$GetPartnerOfferByDelivery _parserFn$Query$GetPartnerOfferByDelivery(
  Map<String, dynamic> data,
) => Query$GetPartnerOfferByDelivery.fromJson(data);
typedef OnQueryComplete$Query$GetPartnerOfferByDelivery =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Query$GetPartnerOfferByDelivery?,
    );

class Options$Query$GetPartnerOfferByDelivery
    extends graphql.QueryOptions<Query$GetPartnerOfferByDelivery> {
  Options$Query$GetPartnerOfferByDelivery({
    String? operationName,
    required Variables$Query$GetPartnerOfferByDelivery variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetPartnerOfferByDelivery? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetPartnerOfferByDelivery? onComplete,
    graphql.OnQueryError? onError,
  }) : onCompleteWithParsed = onComplete,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         pollInterval: pollInterval,
         context: context,
         onComplete: onComplete == null
             ? null
             : (data) => onComplete(
                 data,
                 data == null
                     ? null
                     : _parserFn$Query$GetPartnerOfferByDelivery(data),
               ),
         onError: onError,
         document: documentNodeQueryGetPartnerOfferByDelivery,
         parserFn: _parserFn$Query$GetPartnerOfferByDelivery,
       );

  final OnQueryComplete$Query$GetPartnerOfferByDelivery? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetPartnerOfferByDelivery
    extends graphql.WatchQueryOptions<Query$GetPartnerOfferByDelivery> {
  WatchOptions$Query$GetPartnerOfferByDelivery({
    String? operationName,
    required Variables$Query$GetPartnerOfferByDelivery variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetPartnerOfferByDelivery? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeQueryGetPartnerOfferByDelivery,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetPartnerOfferByDelivery,
       );
}

class FetchMoreOptions$Query$GetPartnerOfferByDelivery
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetPartnerOfferByDelivery({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetPartnerOfferByDelivery variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeQueryGetPartnerOfferByDelivery,
       );
}

extension ClientExtension$Query$GetPartnerOfferByDelivery
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetPartnerOfferByDelivery>>
  query$GetPartnerOfferByDelivery(
    Options$Query$GetPartnerOfferByDelivery options,
  ) async => await this.query(options);

  graphql.ObservableQuery<Query$GetPartnerOfferByDelivery>
  watchQuery$GetPartnerOfferByDelivery(
    WatchOptions$Query$GetPartnerOfferByDelivery options,
  ) => this.watchQuery(options);

  void writeQuery$GetPartnerOfferByDelivery({
    required Query$GetPartnerOfferByDelivery data,
    required Variables$Query$GetPartnerOfferByDelivery variables,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetPartnerOfferByDelivery,
      ),
      variables: variables.toJson(),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetPartnerOfferByDelivery? readQuery$GetPartnerOfferByDelivery({
    required Variables$Query$GetPartnerOfferByDelivery variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetPartnerOfferByDelivery,
        ),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null
        ? null
        : Query$GetPartnerOfferByDelivery.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetPartnerOfferByDelivery>
useQuery$GetPartnerOfferByDelivery(
  Options$Query$GetPartnerOfferByDelivery options,
) => graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetPartnerOfferByDelivery>
useWatchQuery$GetPartnerOfferByDelivery(
  WatchOptions$Query$GetPartnerOfferByDelivery options,
) => graphql_flutter.useWatchQuery(options);

class Query$GetPartnerOfferByDelivery$Widget
    extends graphql_flutter.Query<Query$GetPartnerOfferByDelivery> {
  Query$GetPartnerOfferByDelivery$Widget({
    widgets.Key? key,
    required Options$Query$GetPartnerOfferByDelivery options,
    required graphql_flutter.QueryBuilder<Query$GetPartnerOfferByDelivery>
    builder,
  }) : super(key: key, options: options, builder: builder);
}

class Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery {
  Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery({
    required this.id,
    required this.amount,
    required this.createdAt,
    required this.updatedAt,
    required this.userStatus,
    required this.partnerStatus,
    required this.offeredAt,
    required this.negotiations,
    required this.partner,
    this.$__typename = 'Offer',
  });

  factory Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$amount = json['amount'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$userStatus = json['userStatus'];
    final l$partnerStatus = json['partnerStatus'];
    final l$offeredAt = json['offeredAt'];
    final l$negotiations = json['negotiations'];
    final l$partner = json['partner'];
    final l$$__typename = json['__typename'];
    return Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery(
      id: (l$id as String),
      amount: (l$amount as String),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      userStatus: fromJson$Enum$OfferStatus((l$userStatus as String)),
      partnerStatus: fromJson$Enum$OfferStatus((l$partnerStatus as String)),
      offeredAt: (l$offeredAt as String),
      negotiations: (l$negotiations as List<dynamic>)
          .map(
            (e) =>
                Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      partner:
          Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner.fromJson(
            (l$partner as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String amount;

  final String createdAt;

  final String updatedAt;

  final Enum$OfferStatus userStatus;

  final Enum$OfferStatus partnerStatus;

  final String offeredAt;

  final List<
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations
  >
  negotiations;

  final Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner
  partner;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$userStatus = userStatus;
    _resultData['userStatus'] = toJson$Enum$OfferStatus(l$userStatus);
    final l$partnerStatus = partnerStatus;
    _resultData['partnerStatus'] = toJson$Enum$OfferStatus(l$partnerStatus);
    final l$offeredAt = offeredAt;
    _resultData['offeredAt'] = l$offeredAt;
    final l$negotiations = negotiations;
    _resultData['negotiations'] = l$negotiations
        .map((e) => e.toJson())
        .toList();
    final l$partner = partner;
    _resultData['partner'] = l$partner.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$amount = amount;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$userStatus = userStatus;
    final l$partnerStatus = partnerStatus;
    final l$offeredAt = offeredAt;
    final l$negotiations = negotiations;
    final l$partner = partner;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$amount,
      l$createdAt,
      l$updatedAt,
      l$userStatus,
      l$partnerStatus,
      l$offeredAt,
      Object.hashAll(l$negotiations.map((v) => v)),
      l$partner,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
      return false;
    }
    final l$userStatus = userStatus;
    final lOther$userStatus = other.userStatus;
    if (l$userStatus != lOther$userStatus) {
      return false;
    }
    final l$partnerStatus = partnerStatus;
    final lOther$partnerStatus = other.partnerStatus;
    if (l$partnerStatus != lOther$partnerStatus) {
      return false;
    }
    final l$offeredAt = offeredAt;
    final lOther$offeredAt = other.offeredAt;
    if (l$offeredAt != lOther$offeredAt) {
      return false;
    }
    final l$negotiations = negotiations;
    final lOther$negotiations = other.negotiations;
    if (l$negotiations.length != lOther$negotiations.length) {
      return false;
    }
    for (int i = 0; i < l$negotiations.length; i++) {
      final l$negotiations$entry = l$negotiations[i];
      final lOther$negotiations$entry = lOther$negotiations[i];
      if (l$negotiations$entry != lOther$negotiations$entry) {
        return false;
      }
    }
    final l$partner = partner;
    final lOther$partner = other.partner;
    if (l$partner != lOther$partner) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery
    on Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery {
  CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery<
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery
  >
  get copyWith =>
      CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery<
  TRes
> {
  factory CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery(
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery instance,
    TRes Function(Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery)
    then,
  ) = _CopyWithImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery;

  factory CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery;

  TRes call({
    String? id,
    String? amount,
    String? createdAt,
    String? updatedAt,
    Enum$OfferStatus? userStatus,
    Enum$OfferStatus? partnerStatus,
    String? offeredAt,
    List<
      Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations
    >?
    negotiations,
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner? partner,
    String? $__typename,
  });
  TRes negotiations(
    Iterable<
      Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations
    >
    Function(
      Iterable<
        CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations<
          Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations
        >
      >,
    )
    _fn,
  );
  CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner<
    TRes
  >
  get partner;
}

class _CopyWithImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery<
  TRes
>
    implements
        CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery<
          TRes
        > {
  _CopyWithImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery(
    this._instance,
    this._then,
  );

  final Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery _instance;

  final TRes Function(Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? amount = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? userStatus = _undefined,
    Object? partnerStatus = _undefined,
    Object? offeredAt = _undefined,
    Object? negotiations = _undefined,
    Object? partner = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      amount: amount == _undefined || amount == null
          ? _instance.amount
          : (amount as String),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      userStatus: userStatus == _undefined || userStatus == null
          ? _instance.userStatus
          : (userStatus as Enum$OfferStatus),
      partnerStatus: partnerStatus == _undefined || partnerStatus == null
          ? _instance.partnerStatus
          : (partnerStatus as Enum$OfferStatus),
      offeredAt: offeredAt == _undefined || offeredAt == null
          ? _instance.offeredAt
          : (offeredAt as String),
      negotiations: negotiations == _undefined || negotiations == null
          ? _instance.negotiations
          : (negotiations
                as List<
                  Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations
                >),
      partner: partner == _undefined || partner == null
          ? _instance.partner
          : (partner
                as Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes negotiations(
    Iterable<
      Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations
    >
    Function(
      Iterable<
        CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations<
          Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations
        >
      >,
    )
    _fn,
  ) => call(
    negotiations: _fn(
      _instance.negotiations.map(
        (e) =>
            CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );

  CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner<
    TRes
  >
  get partner {
    final local$partner = _instance.partner;
    return CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner(
      local$partner,
      (e) => call(partner: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery<
  TRes
>
    implements
        CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery<
          TRes
        > {
  _CopyWithStubImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery(
    this._res,
  );

  TRes _res;

  call({
    String? id,
    String? amount,
    String? createdAt,
    String? updatedAt,
    Enum$OfferStatus? userStatus,
    Enum$OfferStatus? partnerStatus,
    String? offeredAt,
    List<
      Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations
    >?
    negotiations,
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner? partner,
    String? $__typename,
  }) => _res;

  negotiations(_fn) => _res;

  CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner<
    TRes
  >
  get partner =>
      CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner.stub(
        _res,
      );
}

class Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations {
  Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations({
    required this.amount,
    required this.role,
    required this.timestamp,
    this.$__typename = 'Negotiation',
  });

  factory Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$amount = json['amount'];
    final l$role = json['role'];
    final l$timestamp = json['timestamp'];
    final l$$__typename = json['__typename'];
    return Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations(
      amount: (l$amount as String),
      role: fromJson$Enum$UserRoles((l$role as String)),
      timestamp: (l$timestamp as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final Enum$UserRoles role;

  final String timestamp;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$role = role;
    _resultData['role'] = toJson$Enum$UserRoles(l$role);
    final l$timestamp = timestamp;
    _resultData['timestamp'] = l$timestamp;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$role = role;
    final l$timestamp = timestamp;
    final l$$__typename = $__typename;
    return Object.hashAll([l$amount, l$role, l$timestamp, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$role = role;
    final lOther$role = other.role;
    if (l$role != lOther$role) {
      return false;
    }
    final l$timestamp = timestamp;
    final lOther$timestamp = other.timestamp;
    if (l$timestamp != lOther$timestamp) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations
    on Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations {
  CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations<
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations
  >
  get copyWith =>
      CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations<
  TRes
> {
  factory CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations(
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations
    instance,
    TRes Function(
      Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations,
    )
    then,
  ) = _CopyWithImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations;

  factory CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations;

  TRes call({
    String? amount,
    Enum$UserRoles? role,
    String? timestamp,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations<
  TRes
>
    implements
        CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations<
          TRes
        > {
  _CopyWithImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations(
    this._instance,
    this._then,
  );

  final Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations
  _instance;

  final TRes Function(
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? role = _undefined,
    Object? timestamp = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations(
      amount: amount == _undefined || amount == null
          ? _instance.amount
          : (amount as String),
      role: role == _undefined || role == null
          ? _instance.role
          : (role as Enum$UserRoles),
      timestamp: timestamp == _undefined || timestamp == null
          ? _instance.timestamp
          : (timestamp as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations<
  TRes
>
    implements
        CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations<
          TRes
        > {
  _CopyWithStubImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$negotiations(
    this._res,
  );

  TRes _res;

  call({
    String? amount,
    Enum$UserRoles? role,
    String? timestamp,
    String? $__typename,
  }) => _res;
}

class Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner {
  Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.$__typename = 'User',
  });

  factory Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$$__typename = json['__typename'];
    return Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner(
      id: (l$id as String),
      email: (l$email as String),
      firstName: (l$firstName as String),
      lastName: (l$lastName as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String email;

  final String firstName;

  final String lastName;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$firstName = firstName;
    _resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    _resultData['lastName'] = l$lastName;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$email = email;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$email,
      l$firstName,
      l$lastName,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (l$firstName != lOther$firstName) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (l$lastName != lOther$lastName) {
      return false;
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner
    on Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner {
  CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner<
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner
  >
  get copyWith =>
      CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner<
  TRes
> {
  factory CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner(
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner instance,
    TRes Function(
      Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner,
    )
    then,
  ) = _CopyWithImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner;

  factory CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner;

  TRes call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner<
  TRes
>
    implements
        CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner<
          TRes
        > {
  _CopyWithImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner(
    this._instance,
    this._then,
  );

  final Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner
  _instance;

  final TRes Function(
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      email: email == _undefined || email == null
          ? _instance.email
          : (email as String),
      firstName: firstName == _undefined || firstName == null
          ? _instance.firstName
          : (firstName as String),
      lastName: lastName == _undefined || lastName == null
          ? _instance.lastName
          : (lastName as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner<
  TRes
>
    implements
        CopyWith$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner<
          TRes
        > {
  _CopyWithStubImpl$Query$GetPartnerOfferByDelivery$getPartnerOfferByDelivery$partner(
    this._res,
  );

  TRes _res;

  call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? $__typename,
  }) => _res;
}
