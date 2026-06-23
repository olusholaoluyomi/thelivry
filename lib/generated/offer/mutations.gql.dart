import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$CreateOffer {
  factory Variables$Mutation$CreateOffer({
    required Input$CreateOfferInput createOfferInput,
  }) =>
      Variables$Mutation$CreateOffer._({r'createOfferInput': createOfferInput});

  Variables$Mutation$CreateOffer._(this._$data);

  factory Variables$Mutation$CreateOffer.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$createOfferInput = data['createOfferInput'];
    result$data['createOfferInput'] = Input$CreateOfferInput.fromJson(
      (l$createOfferInput as Map<String, dynamic>),
    );
    return Variables$Mutation$CreateOffer._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CreateOfferInput get createOfferInput =>
      (_$data['createOfferInput'] as Input$CreateOfferInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$createOfferInput = createOfferInput;
    result$data['createOfferInput'] = l$createOfferInput.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$CreateOffer<Variables$Mutation$CreateOffer>
  get copyWith => CopyWith$Variables$Mutation$CreateOffer(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$CreateOffer ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createOfferInput = createOfferInput;
    final lOther$createOfferInput = other.createOfferInput;
    if (l$createOfferInput != lOther$createOfferInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$createOfferInput = createOfferInput;
    return Object.hashAll([l$createOfferInput]);
  }
}

abstract class CopyWith$Variables$Mutation$CreateOffer<TRes> {
  factory CopyWith$Variables$Mutation$CreateOffer(
    Variables$Mutation$CreateOffer instance,
    TRes Function(Variables$Mutation$CreateOffer) then,
  ) = _CopyWithImpl$Variables$Mutation$CreateOffer;

  factory CopyWith$Variables$Mutation$CreateOffer.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CreateOffer;

  TRes call({Input$CreateOfferInput? createOfferInput});
}

class _CopyWithImpl$Variables$Mutation$CreateOffer<TRes>
    implements CopyWith$Variables$Mutation$CreateOffer<TRes> {
  _CopyWithImpl$Variables$Mutation$CreateOffer(this._instance, this._then);

  final Variables$Mutation$CreateOffer _instance;

  final TRes Function(Variables$Mutation$CreateOffer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? createOfferInput = _undefined}) => _then(
    Variables$Mutation$CreateOffer._({
      ..._instance._$data,
      if (createOfferInput != _undefined && createOfferInput != null)
        'createOfferInput': (createOfferInput as Input$CreateOfferInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$CreateOffer<TRes>
    implements CopyWith$Variables$Mutation$CreateOffer<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CreateOffer(this._res);

  TRes _res;

  call({Input$CreateOfferInput? createOfferInput}) => _res;
}

class Mutation$CreateOffer {
  Mutation$CreateOffer({
    required this.createOffer,
    this.$__typename = 'Mutation',
  });

  factory Mutation$CreateOffer.fromJson(Map<String, dynamic> json) {
    final l$createOffer = json['createOffer'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateOffer(
      createOffer: Mutation$CreateOffer$createOffer.fromJson(
        (l$createOffer as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$CreateOffer$createOffer createOffer;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createOffer = createOffer;
    _resultData['createOffer'] = l$createOffer.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createOffer = createOffer;
    final l$$__typename = $__typename;
    return Object.hashAll([l$createOffer, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreateOffer || runtimeType != other.runtimeType) {
      return false;
    }
    final l$createOffer = createOffer;
    final lOther$createOffer = other.createOffer;
    if (l$createOffer != lOther$createOffer) {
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

extension UtilityExtension$Mutation$CreateOffer on Mutation$CreateOffer {
  CopyWith$Mutation$CreateOffer<Mutation$CreateOffer> get copyWith =>
      CopyWith$Mutation$CreateOffer(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateOffer<TRes> {
  factory CopyWith$Mutation$CreateOffer(
    Mutation$CreateOffer instance,
    TRes Function(Mutation$CreateOffer) then,
  ) = _CopyWithImpl$Mutation$CreateOffer;

  factory CopyWith$Mutation$CreateOffer.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateOffer;

  TRes call({
    Mutation$CreateOffer$createOffer? createOffer,
    String? $__typename,
  });
  CopyWith$Mutation$CreateOffer$createOffer<TRes> get createOffer;
}

class _CopyWithImpl$Mutation$CreateOffer<TRes>
    implements CopyWith$Mutation$CreateOffer<TRes> {
  _CopyWithImpl$Mutation$CreateOffer(this._instance, this._then);

  final Mutation$CreateOffer _instance;

  final TRes Function(Mutation$CreateOffer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createOffer = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateOffer(
      createOffer: createOffer == _undefined || createOffer == null
          ? _instance.createOffer
          : (createOffer as Mutation$CreateOffer$createOffer),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreateOffer$createOffer<TRes> get createOffer {
    final local$createOffer = _instance.createOffer;
    return CopyWith$Mutation$CreateOffer$createOffer(
      local$createOffer,
      (e) => call(createOffer: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$CreateOffer<TRes>
    implements CopyWith$Mutation$CreateOffer<TRes> {
  _CopyWithStubImpl$Mutation$CreateOffer(this._res);

  TRes _res;

  call({Mutation$CreateOffer$createOffer? createOffer, String? $__typename}) =>
      _res;

  CopyWith$Mutation$CreateOffer$createOffer<TRes> get createOffer =>
      CopyWith$Mutation$CreateOffer$createOffer.stub(_res);
}

const documentNodeMutationCreateOffer = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'CreateOffer'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'createOfferInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'CreateOfferInput'),
            isNonNull: true,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'createOffer'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'createOfferInput'),
                value: VariableNode(name: NameNode(value: 'createOfferInput')),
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
Mutation$CreateOffer _parserFn$Mutation$CreateOffer(
  Map<String, dynamic> data,
) => Mutation$CreateOffer.fromJson(data);
typedef OnMutationCompleted$Mutation$CreateOffer =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$CreateOffer?);

class Options$Mutation$CreateOffer
    extends graphql.MutationOptions<Mutation$CreateOffer> {
  Options$Mutation$CreateOffer({
    String? operationName,
    required Variables$Mutation$CreateOffer variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateOffer? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateOffer? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateOffer>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null ? null : _parserFn$Mutation$CreateOffer(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateOffer,
         parserFn: _parserFn$Mutation$CreateOffer,
       );

  final OnMutationCompleted$Mutation$CreateOffer? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$CreateOffer
    extends graphql.WatchQueryOptions<Mutation$CreateOffer> {
  WatchOptions$Mutation$CreateOffer({
    String? operationName,
    required Variables$Mutation$CreateOffer variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateOffer? typedOptimisticResult,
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
         document: documentNodeMutationCreateOffer,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$CreateOffer,
       );
}

extension ClientExtension$Mutation$CreateOffer on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CreateOffer>> mutate$CreateOffer(
    Options$Mutation$CreateOffer options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$CreateOffer> watchMutation$CreateOffer(
    WatchOptions$Mutation$CreateOffer options,
  ) => this.watchMutation(options);
}

class Mutation$CreateOffer$HookResult {
  Mutation$CreateOffer$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$CreateOffer runMutation;

  final graphql.QueryResult<Mutation$CreateOffer> result;
}

Mutation$CreateOffer$HookResult useMutation$CreateOffer([
  WidgetOptions$Mutation$CreateOffer? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$CreateOffer(),
  );
  return Mutation$CreateOffer$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CreateOffer> useWatchMutation$CreateOffer(
  WatchOptions$Mutation$CreateOffer options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CreateOffer
    extends graphql.MutationOptions<Mutation$CreateOffer> {
  WidgetOptions$Mutation$CreateOffer({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateOffer? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateOffer? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateOffer>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null ? null : _parserFn$Mutation$CreateOffer(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateOffer,
         parserFn: _parserFn$Mutation$CreateOffer,
       );

  final OnMutationCompleted$Mutation$CreateOffer? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$CreateOffer =
    graphql.MultiSourceResult<Mutation$CreateOffer> Function(
      Variables$Mutation$CreateOffer, {
      Object? optimisticResult,
      Mutation$CreateOffer? typedOptimisticResult,
    });
typedef Builder$Mutation$CreateOffer =
    widgets.Widget Function(
      RunMutation$Mutation$CreateOffer,
      graphql.QueryResult<Mutation$CreateOffer>?,
    );

class Mutation$CreateOffer$Widget
    extends graphql_flutter.Mutation<Mutation$CreateOffer> {
  Mutation$CreateOffer$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CreateOffer? options,
    required Builder$Mutation$CreateOffer builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$CreateOffer(),
         builder: (run, result) => builder(
           (variables, {optimisticResult, typedOptimisticResult}) => run(
             variables.toJson(),
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}

class Mutation$CreateOffer$createOffer {
  Mutation$CreateOffer$createOffer({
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

  factory Mutation$CreateOffer$createOffer.fromJson(Map<String, dynamic> json) {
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
    return Mutation$CreateOffer$createOffer(
      id: (l$id as String),
      amount: (l$amount as String),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      userStatus: fromJson$Enum$OfferStatus((l$userStatus as String)),
      partnerStatus: fromJson$Enum$OfferStatus((l$partnerStatus as String)),
      offeredAt: (l$offeredAt as String),
      negotiations: (l$negotiations as List<dynamic>)
          .map(
            (e) => Mutation$CreateOffer$createOffer$negotiations.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      partner: Mutation$CreateOffer$createOffer$partner.fromJson(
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

  final List<Mutation$CreateOffer$createOffer$negotiations> negotiations;

  final Mutation$CreateOffer$createOffer$partner partner;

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
    if (other is! Mutation$CreateOffer$createOffer ||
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

extension UtilityExtension$Mutation$CreateOffer$createOffer
    on Mutation$CreateOffer$createOffer {
  CopyWith$Mutation$CreateOffer$createOffer<Mutation$CreateOffer$createOffer>
  get copyWith => CopyWith$Mutation$CreateOffer$createOffer(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateOffer$createOffer<TRes> {
  factory CopyWith$Mutation$CreateOffer$createOffer(
    Mutation$CreateOffer$createOffer instance,
    TRes Function(Mutation$CreateOffer$createOffer) then,
  ) = _CopyWithImpl$Mutation$CreateOffer$createOffer;

  factory CopyWith$Mutation$CreateOffer$createOffer.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateOffer$createOffer;

  TRes call({
    String? id,
    String? amount,
    String? createdAt,
    String? updatedAt,
    Enum$OfferStatus? userStatus,
    Enum$OfferStatus? partnerStatus,
    String? offeredAt,
    List<Mutation$CreateOffer$createOffer$negotiations>? negotiations,
    Mutation$CreateOffer$createOffer$partner? partner,
    String? $__typename,
  });
  TRes negotiations(
    Iterable<Mutation$CreateOffer$createOffer$negotiations> Function(
      Iterable<
        CopyWith$Mutation$CreateOffer$createOffer$negotiations<
          Mutation$CreateOffer$createOffer$negotiations
        >
      >,
    )
    _fn,
  );
  CopyWith$Mutation$CreateOffer$createOffer$partner<TRes> get partner;
}

class _CopyWithImpl$Mutation$CreateOffer$createOffer<TRes>
    implements CopyWith$Mutation$CreateOffer$createOffer<TRes> {
  _CopyWithImpl$Mutation$CreateOffer$createOffer(this._instance, this._then);

  final Mutation$CreateOffer$createOffer _instance;

  final TRes Function(Mutation$CreateOffer$createOffer) _then;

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
    Mutation$CreateOffer$createOffer(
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
                as List<Mutation$CreateOffer$createOffer$negotiations>),
      partner: partner == _undefined || partner == null
          ? _instance.partner
          : (partner as Mutation$CreateOffer$createOffer$partner),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes negotiations(
    Iterable<Mutation$CreateOffer$createOffer$negotiations> Function(
      Iterable<
        CopyWith$Mutation$CreateOffer$createOffer$negotiations<
          Mutation$CreateOffer$createOffer$negotiations
        >
      >,
    )
    _fn,
  ) => call(
    negotiations: _fn(
      _instance.negotiations.map(
        (e) =>
            CopyWith$Mutation$CreateOffer$createOffer$negotiations(e, (i) => i),
      ),
    ).toList(),
  );

  CopyWith$Mutation$CreateOffer$createOffer$partner<TRes> get partner {
    final local$partner = _instance.partner;
    return CopyWith$Mutation$CreateOffer$createOffer$partner(
      local$partner,
      (e) => call(partner: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$CreateOffer$createOffer<TRes>
    implements CopyWith$Mutation$CreateOffer$createOffer<TRes> {
  _CopyWithStubImpl$Mutation$CreateOffer$createOffer(this._res);

  TRes _res;

  call({
    String? id,
    String? amount,
    String? createdAt,
    String? updatedAt,
    Enum$OfferStatus? userStatus,
    Enum$OfferStatus? partnerStatus,
    String? offeredAt,
    List<Mutation$CreateOffer$createOffer$negotiations>? negotiations,
    Mutation$CreateOffer$createOffer$partner? partner,
    String? $__typename,
  }) => _res;

  negotiations(_fn) => _res;

  CopyWith$Mutation$CreateOffer$createOffer$partner<TRes> get partner =>
      CopyWith$Mutation$CreateOffer$createOffer$partner.stub(_res);
}

class Mutation$CreateOffer$createOffer$negotiations {
  Mutation$CreateOffer$createOffer$negotiations({
    required this.amount,
    required this.role,
    required this.timestamp,
    this.$__typename = 'Negotiation',
  });

  factory Mutation$CreateOffer$createOffer$negotiations.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$amount = json['amount'];
    final l$role = json['role'];
    final l$timestamp = json['timestamp'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateOffer$createOffer$negotiations(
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
    if (other is! Mutation$CreateOffer$createOffer$negotiations ||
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

extension UtilityExtension$Mutation$CreateOffer$createOffer$negotiations
    on Mutation$CreateOffer$createOffer$negotiations {
  CopyWith$Mutation$CreateOffer$createOffer$negotiations<
    Mutation$CreateOffer$createOffer$negotiations
  >
  get copyWith =>
      CopyWith$Mutation$CreateOffer$createOffer$negotiations(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateOffer$createOffer$negotiations<TRes> {
  factory CopyWith$Mutation$CreateOffer$createOffer$negotiations(
    Mutation$CreateOffer$createOffer$negotiations instance,
    TRes Function(Mutation$CreateOffer$createOffer$negotiations) then,
  ) = _CopyWithImpl$Mutation$CreateOffer$createOffer$negotiations;

  factory CopyWith$Mutation$CreateOffer$createOffer$negotiations.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$CreateOffer$createOffer$negotiations;

  TRes call({
    String? amount,
    Enum$UserRoles? role,
    String? timestamp,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$CreateOffer$createOffer$negotiations<TRes>
    implements CopyWith$Mutation$CreateOffer$createOffer$negotiations<TRes> {
  _CopyWithImpl$Mutation$CreateOffer$createOffer$negotiations(
    this._instance,
    this._then,
  );

  final Mutation$CreateOffer$createOffer$negotiations _instance;

  final TRes Function(Mutation$CreateOffer$createOffer$negotiations) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? role = _undefined,
    Object? timestamp = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateOffer$createOffer$negotiations(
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

class _CopyWithStubImpl$Mutation$CreateOffer$createOffer$negotiations<TRes>
    implements CopyWith$Mutation$CreateOffer$createOffer$negotiations<TRes> {
  _CopyWithStubImpl$Mutation$CreateOffer$createOffer$negotiations(this._res);

  TRes _res;

  call({
    String? amount,
    Enum$UserRoles? role,
    String? timestamp,
    String? $__typename,
  }) => _res;
}

class Mutation$CreateOffer$createOffer$partner {
  Mutation$CreateOffer$createOffer$partner({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.$__typename = 'User',
  });

  factory Mutation$CreateOffer$createOffer$partner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateOffer$createOffer$partner(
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
    if (other is! Mutation$CreateOffer$createOffer$partner ||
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

extension UtilityExtension$Mutation$CreateOffer$createOffer$partner
    on Mutation$CreateOffer$createOffer$partner {
  CopyWith$Mutation$CreateOffer$createOffer$partner<
    Mutation$CreateOffer$createOffer$partner
  >
  get copyWith =>
      CopyWith$Mutation$CreateOffer$createOffer$partner(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateOffer$createOffer$partner<TRes> {
  factory CopyWith$Mutation$CreateOffer$createOffer$partner(
    Mutation$CreateOffer$createOffer$partner instance,
    TRes Function(Mutation$CreateOffer$createOffer$partner) then,
  ) = _CopyWithImpl$Mutation$CreateOffer$createOffer$partner;

  factory CopyWith$Mutation$CreateOffer$createOffer$partner.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateOffer$createOffer$partner;

  TRes call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$CreateOffer$createOffer$partner<TRes>
    implements CopyWith$Mutation$CreateOffer$createOffer$partner<TRes> {
  _CopyWithImpl$Mutation$CreateOffer$createOffer$partner(
    this._instance,
    this._then,
  );

  final Mutation$CreateOffer$createOffer$partner _instance;

  final TRes Function(Mutation$CreateOffer$createOffer$partner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateOffer$createOffer$partner(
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

class _CopyWithStubImpl$Mutation$CreateOffer$createOffer$partner<TRes>
    implements CopyWith$Mutation$CreateOffer$createOffer$partner<TRes> {
  _CopyWithStubImpl$Mutation$CreateOffer$createOffer$partner(this._res);

  TRes _res;

  call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? $__typename,
  }) => _res;
}

class Variables$Mutation$AcceptOfferPartner {
  factory Variables$Mutation$AcceptOfferPartner({
    required String acceptOfferPartnerId,
  }) => Variables$Mutation$AcceptOfferPartner._({
    r'acceptOfferPartnerId': acceptOfferPartnerId,
  });

  Variables$Mutation$AcceptOfferPartner._(this._$data);

  factory Variables$Mutation$AcceptOfferPartner.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$acceptOfferPartnerId = data['acceptOfferPartnerId'];
    result$data['acceptOfferPartnerId'] = (l$acceptOfferPartnerId as String);
    return Variables$Mutation$AcceptOfferPartner._(result$data);
  }

  Map<String, dynamic> _$data;

  String get acceptOfferPartnerId => (_$data['acceptOfferPartnerId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$acceptOfferPartnerId = acceptOfferPartnerId;
    result$data['acceptOfferPartnerId'] = l$acceptOfferPartnerId;
    return result$data;
  }

  CopyWith$Variables$Mutation$AcceptOfferPartner<
    Variables$Mutation$AcceptOfferPartner
  >
  get copyWith =>
      CopyWith$Variables$Mutation$AcceptOfferPartner(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$AcceptOfferPartner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$acceptOfferPartnerId = acceptOfferPartnerId;
    final lOther$acceptOfferPartnerId = other.acceptOfferPartnerId;
    if (l$acceptOfferPartnerId != lOther$acceptOfferPartnerId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$acceptOfferPartnerId = acceptOfferPartnerId;
    return Object.hashAll([l$acceptOfferPartnerId]);
  }
}

abstract class CopyWith$Variables$Mutation$AcceptOfferPartner<TRes> {
  factory CopyWith$Variables$Mutation$AcceptOfferPartner(
    Variables$Mutation$AcceptOfferPartner instance,
    TRes Function(Variables$Mutation$AcceptOfferPartner) then,
  ) = _CopyWithImpl$Variables$Mutation$AcceptOfferPartner;

  factory CopyWith$Variables$Mutation$AcceptOfferPartner.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$AcceptOfferPartner;

  TRes call({String? acceptOfferPartnerId});
}

class _CopyWithImpl$Variables$Mutation$AcceptOfferPartner<TRes>
    implements CopyWith$Variables$Mutation$AcceptOfferPartner<TRes> {
  _CopyWithImpl$Variables$Mutation$AcceptOfferPartner(
    this._instance,
    this._then,
  );

  final Variables$Mutation$AcceptOfferPartner _instance;

  final TRes Function(Variables$Mutation$AcceptOfferPartner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? acceptOfferPartnerId = _undefined}) => _then(
    Variables$Mutation$AcceptOfferPartner._({
      ..._instance._$data,
      if (acceptOfferPartnerId != _undefined && acceptOfferPartnerId != null)
        'acceptOfferPartnerId': (acceptOfferPartnerId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$AcceptOfferPartner<TRes>
    implements CopyWith$Variables$Mutation$AcceptOfferPartner<TRes> {
  _CopyWithStubImpl$Variables$Mutation$AcceptOfferPartner(this._res);

  TRes _res;

  call({String? acceptOfferPartnerId}) => _res;
}

class Mutation$AcceptOfferPartner {
  Mutation$AcceptOfferPartner({
    required this.acceptOfferPartner,
    this.$__typename = 'Mutation',
  });

  factory Mutation$AcceptOfferPartner.fromJson(Map<String, dynamic> json) {
    final l$acceptOfferPartner = json['acceptOfferPartner'];
    final l$$__typename = json['__typename'];
    return Mutation$AcceptOfferPartner(
      acceptOfferPartner:
          Mutation$AcceptOfferPartner$acceptOfferPartner.fromJson(
            (l$acceptOfferPartner as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$AcceptOfferPartner$acceptOfferPartner acceptOfferPartner;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$acceptOfferPartner = acceptOfferPartner;
    _resultData['acceptOfferPartner'] = l$acceptOfferPartner.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$acceptOfferPartner = acceptOfferPartner;
    final l$$__typename = $__typename;
    return Object.hashAll([l$acceptOfferPartner, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$AcceptOfferPartner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$acceptOfferPartner = acceptOfferPartner;
    final lOther$acceptOfferPartner = other.acceptOfferPartner;
    if (l$acceptOfferPartner != lOther$acceptOfferPartner) {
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

extension UtilityExtension$Mutation$AcceptOfferPartner
    on Mutation$AcceptOfferPartner {
  CopyWith$Mutation$AcceptOfferPartner<Mutation$AcceptOfferPartner>
  get copyWith => CopyWith$Mutation$AcceptOfferPartner(this, (i) => i);
}

abstract class CopyWith$Mutation$AcceptOfferPartner<TRes> {
  factory CopyWith$Mutation$AcceptOfferPartner(
    Mutation$AcceptOfferPartner instance,
    TRes Function(Mutation$AcceptOfferPartner) then,
  ) = _CopyWithImpl$Mutation$AcceptOfferPartner;

  factory CopyWith$Mutation$AcceptOfferPartner.stub(TRes res) =
      _CopyWithStubImpl$Mutation$AcceptOfferPartner;

  TRes call({
    Mutation$AcceptOfferPartner$acceptOfferPartner? acceptOfferPartner,
    String? $__typename,
  });
  CopyWith$Mutation$AcceptOfferPartner$acceptOfferPartner<TRes>
  get acceptOfferPartner;
}

class _CopyWithImpl$Mutation$AcceptOfferPartner<TRes>
    implements CopyWith$Mutation$AcceptOfferPartner<TRes> {
  _CopyWithImpl$Mutation$AcceptOfferPartner(this._instance, this._then);

  final Mutation$AcceptOfferPartner _instance;

  final TRes Function(Mutation$AcceptOfferPartner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? acceptOfferPartner = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$AcceptOfferPartner(
      acceptOfferPartner:
          acceptOfferPartner == _undefined || acceptOfferPartner == null
          ? _instance.acceptOfferPartner
          : (acceptOfferPartner
                as Mutation$AcceptOfferPartner$acceptOfferPartner),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$AcceptOfferPartner$acceptOfferPartner<TRes>
  get acceptOfferPartner {
    final local$acceptOfferPartner = _instance.acceptOfferPartner;
    return CopyWith$Mutation$AcceptOfferPartner$acceptOfferPartner(
      local$acceptOfferPartner,
      (e) => call(acceptOfferPartner: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$AcceptOfferPartner<TRes>
    implements CopyWith$Mutation$AcceptOfferPartner<TRes> {
  _CopyWithStubImpl$Mutation$AcceptOfferPartner(this._res);

  TRes _res;

  call({
    Mutation$AcceptOfferPartner$acceptOfferPartner? acceptOfferPartner,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$AcceptOfferPartner$acceptOfferPartner<TRes>
  get acceptOfferPartner =>
      CopyWith$Mutation$AcceptOfferPartner$acceptOfferPartner.stub(_res);
}

const documentNodeMutationAcceptOfferPartner = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'AcceptOfferPartner'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'acceptOfferPartnerId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'acceptOfferPartner'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'id'),
                value: VariableNode(
                  name: NameNode(value: 'acceptOfferPartnerId'),
                ),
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
Mutation$AcceptOfferPartner _parserFn$Mutation$AcceptOfferPartner(
  Map<String, dynamic> data,
) => Mutation$AcceptOfferPartner.fromJson(data);
typedef OnMutationCompleted$Mutation$AcceptOfferPartner =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$AcceptOfferPartner?,
    );

class Options$Mutation$AcceptOfferPartner
    extends graphql.MutationOptions<Mutation$AcceptOfferPartner> {
  Options$Mutation$AcceptOfferPartner({
    String? operationName,
    required Variables$Mutation$AcceptOfferPartner variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$AcceptOfferPartner? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$AcceptOfferPartner? onCompleted,
    graphql.OnMutationUpdate<Mutation$AcceptOfferPartner>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null
                     ? null
                     : _parserFn$Mutation$AcceptOfferPartner(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationAcceptOfferPartner,
         parserFn: _parserFn$Mutation$AcceptOfferPartner,
       );

  final OnMutationCompleted$Mutation$AcceptOfferPartner? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$AcceptOfferPartner
    extends graphql.WatchQueryOptions<Mutation$AcceptOfferPartner> {
  WatchOptions$Mutation$AcceptOfferPartner({
    String? operationName,
    required Variables$Mutation$AcceptOfferPartner variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$AcceptOfferPartner? typedOptimisticResult,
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
         document: documentNodeMutationAcceptOfferPartner,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$AcceptOfferPartner,
       );
}

extension ClientExtension$Mutation$AcceptOfferPartner on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$AcceptOfferPartner>>
  mutate$AcceptOfferPartner(
    Options$Mutation$AcceptOfferPartner options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$AcceptOfferPartner>
  watchMutation$AcceptOfferPartner(
    WatchOptions$Mutation$AcceptOfferPartner options,
  ) => this.watchMutation(options);
}

class Mutation$AcceptOfferPartner$HookResult {
  Mutation$AcceptOfferPartner$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$AcceptOfferPartner runMutation;

  final graphql.QueryResult<Mutation$AcceptOfferPartner> result;
}

Mutation$AcceptOfferPartner$HookResult useMutation$AcceptOfferPartner([
  WidgetOptions$Mutation$AcceptOfferPartner? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$AcceptOfferPartner(),
  );
  return Mutation$AcceptOfferPartner$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$AcceptOfferPartner>
useWatchMutation$AcceptOfferPartner(
  WatchOptions$Mutation$AcceptOfferPartner options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$AcceptOfferPartner
    extends graphql.MutationOptions<Mutation$AcceptOfferPartner> {
  WidgetOptions$Mutation$AcceptOfferPartner({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$AcceptOfferPartner? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$AcceptOfferPartner? onCompleted,
    graphql.OnMutationUpdate<Mutation$AcceptOfferPartner>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null
                     ? null
                     : _parserFn$Mutation$AcceptOfferPartner(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationAcceptOfferPartner,
         parserFn: _parserFn$Mutation$AcceptOfferPartner,
       );

  final OnMutationCompleted$Mutation$AcceptOfferPartner? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$AcceptOfferPartner =
    graphql.MultiSourceResult<Mutation$AcceptOfferPartner> Function(
      Variables$Mutation$AcceptOfferPartner, {
      Object? optimisticResult,
      Mutation$AcceptOfferPartner? typedOptimisticResult,
    });
typedef Builder$Mutation$AcceptOfferPartner =
    widgets.Widget Function(
      RunMutation$Mutation$AcceptOfferPartner,
      graphql.QueryResult<Mutation$AcceptOfferPartner>?,
    );

class Mutation$AcceptOfferPartner$Widget
    extends graphql_flutter.Mutation<Mutation$AcceptOfferPartner> {
  Mutation$AcceptOfferPartner$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$AcceptOfferPartner? options,
    required Builder$Mutation$AcceptOfferPartner builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$AcceptOfferPartner(),
         builder: (run, result) => builder(
           (variables, {optimisticResult, typedOptimisticResult}) => run(
             variables.toJson(),
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}

class Mutation$AcceptOfferPartner$acceptOfferPartner {
  Mutation$AcceptOfferPartner$acceptOfferPartner({
    required this.id,
    this.$__typename = 'Offer',
  });

  factory Mutation$AcceptOfferPartner$acceptOfferPartner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$AcceptOfferPartner$acceptOfferPartner(
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$AcceptOfferPartner$acceptOfferPartner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension$Mutation$AcceptOfferPartner$acceptOfferPartner
    on Mutation$AcceptOfferPartner$acceptOfferPartner {
  CopyWith$Mutation$AcceptOfferPartner$acceptOfferPartner<
    Mutation$AcceptOfferPartner$acceptOfferPartner
  >
  get copyWith =>
      CopyWith$Mutation$AcceptOfferPartner$acceptOfferPartner(this, (i) => i);
}

abstract class CopyWith$Mutation$AcceptOfferPartner$acceptOfferPartner<TRes> {
  factory CopyWith$Mutation$AcceptOfferPartner$acceptOfferPartner(
    Mutation$AcceptOfferPartner$acceptOfferPartner instance,
    TRes Function(Mutation$AcceptOfferPartner$acceptOfferPartner) then,
  ) = _CopyWithImpl$Mutation$AcceptOfferPartner$acceptOfferPartner;

  factory CopyWith$Mutation$AcceptOfferPartner$acceptOfferPartner.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$AcceptOfferPartner$acceptOfferPartner;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$AcceptOfferPartner$acceptOfferPartner<TRes>
    implements CopyWith$Mutation$AcceptOfferPartner$acceptOfferPartner<TRes> {
  _CopyWithImpl$Mutation$AcceptOfferPartner$acceptOfferPartner(
    this._instance,
    this._then,
  );

  final Mutation$AcceptOfferPartner$acceptOfferPartner _instance;

  final TRes Function(Mutation$AcceptOfferPartner$acceptOfferPartner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$AcceptOfferPartner$acceptOfferPartner(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$AcceptOfferPartner$acceptOfferPartner<TRes>
    implements CopyWith$Mutation$AcceptOfferPartner$acceptOfferPartner<TRes> {
  _CopyWithStubImpl$Mutation$AcceptOfferPartner$acceptOfferPartner(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$AcceptOfferUser {
  factory Variables$Mutation$AcceptOfferUser({
    required String acceptOfferUserId,
  }) => Variables$Mutation$AcceptOfferUser._({
    r'acceptOfferUserId': acceptOfferUserId,
  });

  Variables$Mutation$AcceptOfferUser._(this._$data);

  factory Variables$Mutation$AcceptOfferUser.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$acceptOfferUserId = data['acceptOfferUserId'];
    result$data['acceptOfferUserId'] = (l$acceptOfferUserId as String);
    return Variables$Mutation$AcceptOfferUser._(result$data);
  }

  Map<String, dynamic> _$data;

  String get acceptOfferUserId => (_$data['acceptOfferUserId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$acceptOfferUserId = acceptOfferUserId;
    result$data['acceptOfferUserId'] = l$acceptOfferUserId;
    return result$data;
  }

  CopyWith$Variables$Mutation$AcceptOfferUser<
    Variables$Mutation$AcceptOfferUser
  >
  get copyWith => CopyWith$Variables$Mutation$AcceptOfferUser(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$AcceptOfferUser ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$acceptOfferUserId = acceptOfferUserId;
    final lOther$acceptOfferUserId = other.acceptOfferUserId;
    if (l$acceptOfferUserId != lOther$acceptOfferUserId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$acceptOfferUserId = acceptOfferUserId;
    return Object.hashAll([l$acceptOfferUserId]);
  }
}

abstract class CopyWith$Variables$Mutation$AcceptOfferUser<TRes> {
  factory CopyWith$Variables$Mutation$AcceptOfferUser(
    Variables$Mutation$AcceptOfferUser instance,
    TRes Function(Variables$Mutation$AcceptOfferUser) then,
  ) = _CopyWithImpl$Variables$Mutation$AcceptOfferUser;

  factory CopyWith$Variables$Mutation$AcceptOfferUser.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$AcceptOfferUser;

  TRes call({String? acceptOfferUserId});
}

class _CopyWithImpl$Variables$Mutation$AcceptOfferUser<TRes>
    implements CopyWith$Variables$Mutation$AcceptOfferUser<TRes> {
  _CopyWithImpl$Variables$Mutation$AcceptOfferUser(this._instance, this._then);

  final Variables$Mutation$AcceptOfferUser _instance;

  final TRes Function(Variables$Mutation$AcceptOfferUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? acceptOfferUserId = _undefined}) => _then(
    Variables$Mutation$AcceptOfferUser._({
      ..._instance._$data,
      if (acceptOfferUserId != _undefined && acceptOfferUserId != null)
        'acceptOfferUserId': (acceptOfferUserId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$AcceptOfferUser<TRes>
    implements CopyWith$Variables$Mutation$AcceptOfferUser<TRes> {
  _CopyWithStubImpl$Variables$Mutation$AcceptOfferUser(this._res);

  TRes _res;

  call({String? acceptOfferUserId}) => _res;
}

class Mutation$AcceptOfferUser {
  Mutation$AcceptOfferUser({
    required this.acceptOfferUser,
    this.$__typename = 'Mutation',
  });

  factory Mutation$AcceptOfferUser.fromJson(Map<String, dynamic> json) {
    final l$acceptOfferUser = json['acceptOfferUser'];
    final l$$__typename = json['__typename'];
    return Mutation$AcceptOfferUser(
      acceptOfferUser: Mutation$AcceptOfferUser$acceptOfferUser.fromJson(
        (l$acceptOfferUser as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$AcceptOfferUser$acceptOfferUser acceptOfferUser;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$acceptOfferUser = acceptOfferUser;
    _resultData['acceptOfferUser'] = l$acceptOfferUser.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$acceptOfferUser = acceptOfferUser;
    final l$$__typename = $__typename;
    return Object.hashAll([l$acceptOfferUser, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$AcceptOfferUser ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$acceptOfferUser = acceptOfferUser;
    final lOther$acceptOfferUser = other.acceptOfferUser;
    if (l$acceptOfferUser != lOther$acceptOfferUser) {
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

extension UtilityExtension$Mutation$AcceptOfferUser
    on Mutation$AcceptOfferUser {
  CopyWith$Mutation$AcceptOfferUser<Mutation$AcceptOfferUser> get copyWith =>
      CopyWith$Mutation$AcceptOfferUser(this, (i) => i);
}

abstract class CopyWith$Mutation$AcceptOfferUser<TRes> {
  factory CopyWith$Mutation$AcceptOfferUser(
    Mutation$AcceptOfferUser instance,
    TRes Function(Mutation$AcceptOfferUser) then,
  ) = _CopyWithImpl$Mutation$AcceptOfferUser;

  factory CopyWith$Mutation$AcceptOfferUser.stub(TRes res) =
      _CopyWithStubImpl$Mutation$AcceptOfferUser;

  TRes call({
    Mutation$AcceptOfferUser$acceptOfferUser? acceptOfferUser,
    String? $__typename,
  });
  CopyWith$Mutation$AcceptOfferUser$acceptOfferUser<TRes> get acceptOfferUser;
}

class _CopyWithImpl$Mutation$AcceptOfferUser<TRes>
    implements CopyWith$Mutation$AcceptOfferUser<TRes> {
  _CopyWithImpl$Mutation$AcceptOfferUser(this._instance, this._then);

  final Mutation$AcceptOfferUser _instance;

  final TRes Function(Mutation$AcceptOfferUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? acceptOfferUser = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$AcceptOfferUser(
      acceptOfferUser: acceptOfferUser == _undefined || acceptOfferUser == null
          ? _instance.acceptOfferUser
          : (acceptOfferUser as Mutation$AcceptOfferUser$acceptOfferUser),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$AcceptOfferUser$acceptOfferUser<TRes> get acceptOfferUser {
    final local$acceptOfferUser = _instance.acceptOfferUser;
    return CopyWith$Mutation$AcceptOfferUser$acceptOfferUser(
      local$acceptOfferUser,
      (e) => call(acceptOfferUser: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$AcceptOfferUser<TRes>
    implements CopyWith$Mutation$AcceptOfferUser<TRes> {
  _CopyWithStubImpl$Mutation$AcceptOfferUser(this._res);

  TRes _res;

  call({
    Mutation$AcceptOfferUser$acceptOfferUser? acceptOfferUser,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$AcceptOfferUser$acceptOfferUser<TRes> get acceptOfferUser =>
      CopyWith$Mutation$AcceptOfferUser$acceptOfferUser.stub(_res);
}

const documentNodeMutationAcceptOfferUser = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'AcceptOfferUser'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'acceptOfferUserId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'acceptOfferUser'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'id'),
                value: VariableNode(name: NameNode(value: 'acceptOfferUserId')),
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
Mutation$AcceptOfferUser _parserFn$Mutation$AcceptOfferUser(
  Map<String, dynamic> data,
) => Mutation$AcceptOfferUser.fromJson(data);
typedef OnMutationCompleted$Mutation$AcceptOfferUser =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$AcceptOfferUser?);

class Options$Mutation$AcceptOfferUser
    extends graphql.MutationOptions<Mutation$AcceptOfferUser> {
  Options$Mutation$AcceptOfferUser({
    String? operationName,
    required Variables$Mutation$AcceptOfferUser variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$AcceptOfferUser? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$AcceptOfferUser? onCompleted,
    graphql.OnMutationUpdate<Mutation$AcceptOfferUser>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null ? null : _parserFn$Mutation$AcceptOfferUser(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationAcceptOfferUser,
         parserFn: _parserFn$Mutation$AcceptOfferUser,
       );

  final OnMutationCompleted$Mutation$AcceptOfferUser? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$AcceptOfferUser
    extends graphql.WatchQueryOptions<Mutation$AcceptOfferUser> {
  WatchOptions$Mutation$AcceptOfferUser({
    String? operationName,
    required Variables$Mutation$AcceptOfferUser variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$AcceptOfferUser? typedOptimisticResult,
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
         document: documentNodeMutationAcceptOfferUser,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$AcceptOfferUser,
       );
}

extension ClientExtension$Mutation$AcceptOfferUser on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$AcceptOfferUser>> mutate$AcceptOfferUser(
    Options$Mutation$AcceptOfferUser options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$AcceptOfferUser>
  watchMutation$AcceptOfferUser(
    WatchOptions$Mutation$AcceptOfferUser options,
  ) => this.watchMutation(options);
}

class Mutation$AcceptOfferUser$HookResult {
  Mutation$AcceptOfferUser$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$AcceptOfferUser runMutation;

  final graphql.QueryResult<Mutation$AcceptOfferUser> result;
}

Mutation$AcceptOfferUser$HookResult useMutation$AcceptOfferUser([
  WidgetOptions$Mutation$AcceptOfferUser? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$AcceptOfferUser(),
  );
  return Mutation$AcceptOfferUser$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$AcceptOfferUser>
useWatchMutation$AcceptOfferUser(
  WatchOptions$Mutation$AcceptOfferUser options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$AcceptOfferUser
    extends graphql.MutationOptions<Mutation$AcceptOfferUser> {
  WidgetOptions$Mutation$AcceptOfferUser({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$AcceptOfferUser? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$AcceptOfferUser? onCompleted,
    graphql.OnMutationUpdate<Mutation$AcceptOfferUser>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null ? null : _parserFn$Mutation$AcceptOfferUser(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationAcceptOfferUser,
         parserFn: _parserFn$Mutation$AcceptOfferUser,
       );

  final OnMutationCompleted$Mutation$AcceptOfferUser? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$AcceptOfferUser =
    graphql.MultiSourceResult<Mutation$AcceptOfferUser> Function(
      Variables$Mutation$AcceptOfferUser, {
      Object? optimisticResult,
      Mutation$AcceptOfferUser? typedOptimisticResult,
    });
typedef Builder$Mutation$AcceptOfferUser =
    widgets.Widget Function(
      RunMutation$Mutation$AcceptOfferUser,
      graphql.QueryResult<Mutation$AcceptOfferUser>?,
    );

class Mutation$AcceptOfferUser$Widget
    extends graphql_flutter.Mutation<Mutation$AcceptOfferUser> {
  Mutation$AcceptOfferUser$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$AcceptOfferUser? options,
    required Builder$Mutation$AcceptOfferUser builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$AcceptOfferUser(),
         builder: (run, result) => builder(
           (variables, {optimisticResult, typedOptimisticResult}) => run(
             variables.toJson(),
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}

class Mutation$AcceptOfferUser$acceptOfferUser {
  Mutation$AcceptOfferUser$acceptOfferUser({
    required this.id,
    this.$__typename = 'Offer',
  });

  factory Mutation$AcceptOfferUser$acceptOfferUser.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$AcceptOfferUser$acceptOfferUser(
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$AcceptOfferUser$acceptOfferUser ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension$Mutation$AcceptOfferUser$acceptOfferUser
    on Mutation$AcceptOfferUser$acceptOfferUser {
  CopyWith$Mutation$AcceptOfferUser$acceptOfferUser<
    Mutation$AcceptOfferUser$acceptOfferUser
  >
  get copyWith =>
      CopyWith$Mutation$AcceptOfferUser$acceptOfferUser(this, (i) => i);
}

abstract class CopyWith$Mutation$AcceptOfferUser$acceptOfferUser<TRes> {
  factory CopyWith$Mutation$AcceptOfferUser$acceptOfferUser(
    Mutation$AcceptOfferUser$acceptOfferUser instance,
    TRes Function(Mutation$AcceptOfferUser$acceptOfferUser) then,
  ) = _CopyWithImpl$Mutation$AcceptOfferUser$acceptOfferUser;

  factory CopyWith$Mutation$AcceptOfferUser$acceptOfferUser.stub(TRes res) =
      _CopyWithStubImpl$Mutation$AcceptOfferUser$acceptOfferUser;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$AcceptOfferUser$acceptOfferUser<TRes>
    implements CopyWith$Mutation$AcceptOfferUser$acceptOfferUser<TRes> {
  _CopyWithImpl$Mutation$AcceptOfferUser$acceptOfferUser(
    this._instance,
    this._then,
  );

  final Mutation$AcceptOfferUser$acceptOfferUser _instance;

  final TRes Function(Mutation$AcceptOfferUser$acceptOfferUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$AcceptOfferUser$acceptOfferUser(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$AcceptOfferUser$acceptOfferUser<TRes>
    implements CopyWith$Mutation$AcceptOfferUser$acceptOfferUser<TRes> {
  _CopyWithStubImpl$Mutation$AcceptOfferUser$acceptOfferUser(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$RejectOfferPartner {
  factory Variables$Mutation$RejectOfferPartner({
    required String rejectOfferPartnerId,
  }) => Variables$Mutation$RejectOfferPartner._({
    r'rejectOfferPartnerId': rejectOfferPartnerId,
  });

  Variables$Mutation$RejectOfferPartner._(this._$data);

  factory Variables$Mutation$RejectOfferPartner.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$rejectOfferPartnerId = data['rejectOfferPartnerId'];
    result$data['rejectOfferPartnerId'] = (l$rejectOfferPartnerId as String);
    return Variables$Mutation$RejectOfferPartner._(result$data);
  }

  Map<String, dynamic> _$data;

  String get rejectOfferPartnerId => (_$data['rejectOfferPartnerId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$rejectOfferPartnerId = rejectOfferPartnerId;
    result$data['rejectOfferPartnerId'] = l$rejectOfferPartnerId;
    return result$data;
  }

  CopyWith$Variables$Mutation$RejectOfferPartner<
    Variables$Mutation$RejectOfferPartner
  >
  get copyWith =>
      CopyWith$Variables$Mutation$RejectOfferPartner(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$RejectOfferPartner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$rejectOfferPartnerId = rejectOfferPartnerId;
    final lOther$rejectOfferPartnerId = other.rejectOfferPartnerId;
    if (l$rejectOfferPartnerId != lOther$rejectOfferPartnerId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$rejectOfferPartnerId = rejectOfferPartnerId;
    return Object.hashAll([l$rejectOfferPartnerId]);
  }
}

abstract class CopyWith$Variables$Mutation$RejectOfferPartner<TRes> {
  factory CopyWith$Variables$Mutation$RejectOfferPartner(
    Variables$Mutation$RejectOfferPartner instance,
    TRes Function(Variables$Mutation$RejectOfferPartner) then,
  ) = _CopyWithImpl$Variables$Mutation$RejectOfferPartner;

  factory CopyWith$Variables$Mutation$RejectOfferPartner.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$RejectOfferPartner;

  TRes call({String? rejectOfferPartnerId});
}

class _CopyWithImpl$Variables$Mutation$RejectOfferPartner<TRes>
    implements CopyWith$Variables$Mutation$RejectOfferPartner<TRes> {
  _CopyWithImpl$Variables$Mutation$RejectOfferPartner(
    this._instance,
    this._then,
  );

  final Variables$Mutation$RejectOfferPartner _instance;

  final TRes Function(Variables$Mutation$RejectOfferPartner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? rejectOfferPartnerId = _undefined}) => _then(
    Variables$Mutation$RejectOfferPartner._({
      ..._instance._$data,
      if (rejectOfferPartnerId != _undefined && rejectOfferPartnerId != null)
        'rejectOfferPartnerId': (rejectOfferPartnerId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$RejectOfferPartner<TRes>
    implements CopyWith$Variables$Mutation$RejectOfferPartner<TRes> {
  _CopyWithStubImpl$Variables$Mutation$RejectOfferPartner(this._res);

  TRes _res;

  call({String? rejectOfferPartnerId}) => _res;
}

class Mutation$RejectOfferPartner {
  Mutation$RejectOfferPartner({
    required this.rejectOfferPartner,
    this.$__typename = 'Mutation',
  });

  factory Mutation$RejectOfferPartner.fromJson(Map<String, dynamic> json) {
    final l$rejectOfferPartner = json['rejectOfferPartner'];
    final l$$__typename = json['__typename'];
    return Mutation$RejectOfferPartner(
      rejectOfferPartner:
          Mutation$RejectOfferPartner$rejectOfferPartner.fromJson(
            (l$rejectOfferPartner as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$RejectOfferPartner$rejectOfferPartner rejectOfferPartner;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$rejectOfferPartner = rejectOfferPartner;
    _resultData['rejectOfferPartner'] = l$rejectOfferPartner.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$rejectOfferPartner = rejectOfferPartner;
    final l$$__typename = $__typename;
    return Object.hashAll([l$rejectOfferPartner, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RejectOfferPartner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$rejectOfferPartner = rejectOfferPartner;
    final lOther$rejectOfferPartner = other.rejectOfferPartner;
    if (l$rejectOfferPartner != lOther$rejectOfferPartner) {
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

extension UtilityExtension$Mutation$RejectOfferPartner
    on Mutation$RejectOfferPartner {
  CopyWith$Mutation$RejectOfferPartner<Mutation$RejectOfferPartner>
  get copyWith => CopyWith$Mutation$RejectOfferPartner(this, (i) => i);
}

abstract class CopyWith$Mutation$RejectOfferPartner<TRes> {
  factory CopyWith$Mutation$RejectOfferPartner(
    Mutation$RejectOfferPartner instance,
    TRes Function(Mutation$RejectOfferPartner) then,
  ) = _CopyWithImpl$Mutation$RejectOfferPartner;

  factory CopyWith$Mutation$RejectOfferPartner.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RejectOfferPartner;

  TRes call({
    Mutation$RejectOfferPartner$rejectOfferPartner? rejectOfferPartner,
    String? $__typename,
  });
  CopyWith$Mutation$RejectOfferPartner$rejectOfferPartner<TRes>
  get rejectOfferPartner;
}

class _CopyWithImpl$Mutation$RejectOfferPartner<TRes>
    implements CopyWith$Mutation$RejectOfferPartner<TRes> {
  _CopyWithImpl$Mutation$RejectOfferPartner(this._instance, this._then);

  final Mutation$RejectOfferPartner _instance;

  final TRes Function(Mutation$RejectOfferPartner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? rejectOfferPartner = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RejectOfferPartner(
      rejectOfferPartner:
          rejectOfferPartner == _undefined || rejectOfferPartner == null
          ? _instance.rejectOfferPartner
          : (rejectOfferPartner
                as Mutation$RejectOfferPartner$rejectOfferPartner),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$RejectOfferPartner$rejectOfferPartner<TRes>
  get rejectOfferPartner {
    final local$rejectOfferPartner = _instance.rejectOfferPartner;
    return CopyWith$Mutation$RejectOfferPartner$rejectOfferPartner(
      local$rejectOfferPartner,
      (e) => call(rejectOfferPartner: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$RejectOfferPartner<TRes>
    implements CopyWith$Mutation$RejectOfferPartner<TRes> {
  _CopyWithStubImpl$Mutation$RejectOfferPartner(this._res);

  TRes _res;

  call({
    Mutation$RejectOfferPartner$rejectOfferPartner? rejectOfferPartner,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$RejectOfferPartner$rejectOfferPartner<TRes>
  get rejectOfferPartner =>
      CopyWith$Mutation$RejectOfferPartner$rejectOfferPartner.stub(_res);
}

const documentNodeMutationRejectOfferPartner = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'RejectOfferPartner'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'rejectOfferPartnerId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'rejectOfferPartner'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'id'),
                value: VariableNode(
                  name: NameNode(value: 'rejectOfferPartnerId'),
                ),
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
Mutation$RejectOfferPartner _parserFn$Mutation$RejectOfferPartner(
  Map<String, dynamic> data,
) => Mutation$RejectOfferPartner.fromJson(data);
typedef OnMutationCompleted$Mutation$RejectOfferPartner =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$RejectOfferPartner?,
    );

class Options$Mutation$RejectOfferPartner
    extends graphql.MutationOptions<Mutation$RejectOfferPartner> {
  Options$Mutation$RejectOfferPartner({
    String? operationName,
    required Variables$Mutation$RejectOfferPartner variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RejectOfferPartner? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$RejectOfferPartner? onCompleted,
    graphql.OnMutationUpdate<Mutation$RejectOfferPartner>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null
                     ? null
                     : _parserFn$Mutation$RejectOfferPartner(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationRejectOfferPartner,
         parserFn: _parserFn$Mutation$RejectOfferPartner,
       );

  final OnMutationCompleted$Mutation$RejectOfferPartner? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$RejectOfferPartner
    extends graphql.WatchQueryOptions<Mutation$RejectOfferPartner> {
  WatchOptions$Mutation$RejectOfferPartner({
    String? operationName,
    required Variables$Mutation$RejectOfferPartner variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RejectOfferPartner? typedOptimisticResult,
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
         document: documentNodeMutationRejectOfferPartner,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$RejectOfferPartner,
       );
}

extension ClientExtension$Mutation$RejectOfferPartner on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$RejectOfferPartner>>
  mutate$RejectOfferPartner(
    Options$Mutation$RejectOfferPartner options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$RejectOfferPartner>
  watchMutation$RejectOfferPartner(
    WatchOptions$Mutation$RejectOfferPartner options,
  ) => this.watchMutation(options);
}

class Mutation$RejectOfferPartner$HookResult {
  Mutation$RejectOfferPartner$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$RejectOfferPartner runMutation;

  final graphql.QueryResult<Mutation$RejectOfferPartner> result;
}

Mutation$RejectOfferPartner$HookResult useMutation$RejectOfferPartner([
  WidgetOptions$Mutation$RejectOfferPartner? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$RejectOfferPartner(),
  );
  return Mutation$RejectOfferPartner$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$RejectOfferPartner>
useWatchMutation$RejectOfferPartner(
  WatchOptions$Mutation$RejectOfferPartner options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$RejectOfferPartner
    extends graphql.MutationOptions<Mutation$RejectOfferPartner> {
  WidgetOptions$Mutation$RejectOfferPartner({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RejectOfferPartner? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$RejectOfferPartner? onCompleted,
    graphql.OnMutationUpdate<Mutation$RejectOfferPartner>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null
                     ? null
                     : _parserFn$Mutation$RejectOfferPartner(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationRejectOfferPartner,
         parserFn: _parserFn$Mutation$RejectOfferPartner,
       );

  final OnMutationCompleted$Mutation$RejectOfferPartner? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$RejectOfferPartner =
    graphql.MultiSourceResult<Mutation$RejectOfferPartner> Function(
      Variables$Mutation$RejectOfferPartner, {
      Object? optimisticResult,
      Mutation$RejectOfferPartner? typedOptimisticResult,
    });
typedef Builder$Mutation$RejectOfferPartner =
    widgets.Widget Function(
      RunMutation$Mutation$RejectOfferPartner,
      graphql.QueryResult<Mutation$RejectOfferPartner>?,
    );

class Mutation$RejectOfferPartner$Widget
    extends graphql_flutter.Mutation<Mutation$RejectOfferPartner> {
  Mutation$RejectOfferPartner$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$RejectOfferPartner? options,
    required Builder$Mutation$RejectOfferPartner builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$RejectOfferPartner(),
         builder: (run, result) => builder(
           (variables, {optimisticResult, typedOptimisticResult}) => run(
             variables.toJson(),
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}

class Mutation$RejectOfferPartner$rejectOfferPartner {
  Mutation$RejectOfferPartner$rejectOfferPartner({
    required this.id,
    this.$__typename = 'Offer',
  });

  factory Mutation$RejectOfferPartner$rejectOfferPartner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$RejectOfferPartner$rejectOfferPartner(
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RejectOfferPartner$rejectOfferPartner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension$Mutation$RejectOfferPartner$rejectOfferPartner
    on Mutation$RejectOfferPartner$rejectOfferPartner {
  CopyWith$Mutation$RejectOfferPartner$rejectOfferPartner<
    Mutation$RejectOfferPartner$rejectOfferPartner
  >
  get copyWith =>
      CopyWith$Mutation$RejectOfferPartner$rejectOfferPartner(this, (i) => i);
}

abstract class CopyWith$Mutation$RejectOfferPartner$rejectOfferPartner<TRes> {
  factory CopyWith$Mutation$RejectOfferPartner$rejectOfferPartner(
    Mutation$RejectOfferPartner$rejectOfferPartner instance,
    TRes Function(Mutation$RejectOfferPartner$rejectOfferPartner) then,
  ) = _CopyWithImpl$Mutation$RejectOfferPartner$rejectOfferPartner;

  factory CopyWith$Mutation$RejectOfferPartner$rejectOfferPartner.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$RejectOfferPartner$rejectOfferPartner;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$RejectOfferPartner$rejectOfferPartner<TRes>
    implements CopyWith$Mutation$RejectOfferPartner$rejectOfferPartner<TRes> {
  _CopyWithImpl$Mutation$RejectOfferPartner$rejectOfferPartner(
    this._instance,
    this._then,
  );

  final Mutation$RejectOfferPartner$rejectOfferPartner _instance;

  final TRes Function(Mutation$RejectOfferPartner$rejectOfferPartner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$RejectOfferPartner$rejectOfferPartner(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$RejectOfferPartner$rejectOfferPartner<TRes>
    implements CopyWith$Mutation$RejectOfferPartner$rejectOfferPartner<TRes> {
  _CopyWithStubImpl$Mutation$RejectOfferPartner$rejectOfferPartner(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$RejectOfferUser {
  factory Variables$Mutation$RejectOfferUser({
    required String rejectOfferUserId,
  }) => Variables$Mutation$RejectOfferUser._({
    r'rejectOfferUserId': rejectOfferUserId,
  });

  Variables$Mutation$RejectOfferUser._(this._$data);

  factory Variables$Mutation$RejectOfferUser.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$rejectOfferUserId = data['rejectOfferUserId'];
    result$data['rejectOfferUserId'] = (l$rejectOfferUserId as String);
    return Variables$Mutation$RejectOfferUser._(result$data);
  }

  Map<String, dynamic> _$data;

  String get rejectOfferUserId => (_$data['rejectOfferUserId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$rejectOfferUserId = rejectOfferUserId;
    result$data['rejectOfferUserId'] = l$rejectOfferUserId;
    return result$data;
  }

  CopyWith$Variables$Mutation$RejectOfferUser<
    Variables$Mutation$RejectOfferUser
  >
  get copyWith => CopyWith$Variables$Mutation$RejectOfferUser(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$RejectOfferUser ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$rejectOfferUserId = rejectOfferUserId;
    final lOther$rejectOfferUserId = other.rejectOfferUserId;
    if (l$rejectOfferUserId != lOther$rejectOfferUserId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$rejectOfferUserId = rejectOfferUserId;
    return Object.hashAll([l$rejectOfferUserId]);
  }
}

abstract class CopyWith$Variables$Mutation$RejectOfferUser<TRes> {
  factory CopyWith$Variables$Mutation$RejectOfferUser(
    Variables$Mutation$RejectOfferUser instance,
    TRes Function(Variables$Mutation$RejectOfferUser) then,
  ) = _CopyWithImpl$Variables$Mutation$RejectOfferUser;

  factory CopyWith$Variables$Mutation$RejectOfferUser.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$RejectOfferUser;

  TRes call({String? rejectOfferUserId});
}

class _CopyWithImpl$Variables$Mutation$RejectOfferUser<TRes>
    implements CopyWith$Variables$Mutation$RejectOfferUser<TRes> {
  _CopyWithImpl$Variables$Mutation$RejectOfferUser(this._instance, this._then);

  final Variables$Mutation$RejectOfferUser _instance;

  final TRes Function(Variables$Mutation$RejectOfferUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? rejectOfferUserId = _undefined}) => _then(
    Variables$Mutation$RejectOfferUser._({
      ..._instance._$data,
      if (rejectOfferUserId != _undefined && rejectOfferUserId != null)
        'rejectOfferUserId': (rejectOfferUserId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$RejectOfferUser<TRes>
    implements CopyWith$Variables$Mutation$RejectOfferUser<TRes> {
  _CopyWithStubImpl$Variables$Mutation$RejectOfferUser(this._res);

  TRes _res;

  call({String? rejectOfferUserId}) => _res;
}

class Mutation$RejectOfferUser {
  Mutation$RejectOfferUser({
    required this.rejectOfferUser,
    this.$__typename = 'Mutation',
  });

  factory Mutation$RejectOfferUser.fromJson(Map<String, dynamic> json) {
    final l$rejectOfferUser = json['rejectOfferUser'];
    final l$$__typename = json['__typename'];
    return Mutation$RejectOfferUser(
      rejectOfferUser: Mutation$RejectOfferUser$rejectOfferUser.fromJson(
        (l$rejectOfferUser as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$RejectOfferUser$rejectOfferUser rejectOfferUser;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$rejectOfferUser = rejectOfferUser;
    _resultData['rejectOfferUser'] = l$rejectOfferUser.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$rejectOfferUser = rejectOfferUser;
    final l$$__typename = $__typename;
    return Object.hashAll([l$rejectOfferUser, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RejectOfferUser ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$rejectOfferUser = rejectOfferUser;
    final lOther$rejectOfferUser = other.rejectOfferUser;
    if (l$rejectOfferUser != lOther$rejectOfferUser) {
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

extension UtilityExtension$Mutation$RejectOfferUser
    on Mutation$RejectOfferUser {
  CopyWith$Mutation$RejectOfferUser<Mutation$RejectOfferUser> get copyWith =>
      CopyWith$Mutation$RejectOfferUser(this, (i) => i);
}

abstract class CopyWith$Mutation$RejectOfferUser<TRes> {
  factory CopyWith$Mutation$RejectOfferUser(
    Mutation$RejectOfferUser instance,
    TRes Function(Mutation$RejectOfferUser) then,
  ) = _CopyWithImpl$Mutation$RejectOfferUser;

  factory CopyWith$Mutation$RejectOfferUser.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RejectOfferUser;

  TRes call({
    Mutation$RejectOfferUser$rejectOfferUser? rejectOfferUser,
    String? $__typename,
  });
  CopyWith$Mutation$RejectOfferUser$rejectOfferUser<TRes> get rejectOfferUser;
}

class _CopyWithImpl$Mutation$RejectOfferUser<TRes>
    implements CopyWith$Mutation$RejectOfferUser<TRes> {
  _CopyWithImpl$Mutation$RejectOfferUser(this._instance, this._then);

  final Mutation$RejectOfferUser _instance;

  final TRes Function(Mutation$RejectOfferUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? rejectOfferUser = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RejectOfferUser(
      rejectOfferUser: rejectOfferUser == _undefined || rejectOfferUser == null
          ? _instance.rejectOfferUser
          : (rejectOfferUser as Mutation$RejectOfferUser$rejectOfferUser),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$RejectOfferUser$rejectOfferUser<TRes> get rejectOfferUser {
    final local$rejectOfferUser = _instance.rejectOfferUser;
    return CopyWith$Mutation$RejectOfferUser$rejectOfferUser(
      local$rejectOfferUser,
      (e) => call(rejectOfferUser: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$RejectOfferUser<TRes>
    implements CopyWith$Mutation$RejectOfferUser<TRes> {
  _CopyWithStubImpl$Mutation$RejectOfferUser(this._res);

  TRes _res;

  call({
    Mutation$RejectOfferUser$rejectOfferUser? rejectOfferUser,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$RejectOfferUser$rejectOfferUser<TRes> get rejectOfferUser =>
      CopyWith$Mutation$RejectOfferUser$rejectOfferUser.stub(_res);
}

const documentNodeMutationRejectOfferUser = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'RejectOfferUser'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'rejectOfferUserId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'rejectOfferUser'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'id'),
                value: VariableNode(name: NameNode(value: 'rejectOfferUserId')),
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
Mutation$RejectOfferUser _parserFn$Mutation$RejectOfferUser(
  Map<String, dynamic> data,
) => Mutation$RejectOfferUser.fromJson(data);
typedef OnMutationCompleted$Mutation$RejectOfferUser =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$RejectOfferUser?);

class Options$Mutation$RejectOfferUser
    extends graphql.MutationOptions<Mutation$RejectOfferUser> {
  Options$Mutation$RejectOfferUser({
    String? operationName,
    required Variables$Mutation$RejectOfferUser variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RejectOfferUser? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$RejectOfferUser? onCompleted,
    graphql.OnMutationUpdate<Mutation$RejectOfferUser>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null ? null : _parserFn$Mutation$RejectOfferUser(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationRejectOfferUser,
         parserFn: _parserFn$Mutation$RejectOfferUser,
       );

  final OnMutationCompleted$Mutation$RejectOfferUser? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$RejectOfferUser
    extends graphql.WatchQueryOptions<Mutation$RejectOfferUser> {
  WatchOptions$Mutation$RejectOfferUser({
    String? operationName,
    required Variables$Mutation$RejectOfferUser variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RejectOfferUser? typedOptimisticResult,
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
         document: documentNodeMutationRejectOfferUser,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$RejectOfferUser,
       );
}

extension ClientExtension$Mutation$RejectOfferUser on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$RejectOfferUser>> mutate$RejectOfferUser(
    Options$Mutation$RejectOfferUser options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$RejectOfferUser>
  watchMutation$RejectOfferUser(
    WatchOptions$Mutation$RejectOfferUser options,
  ) => this.watchMutation(options);
}

class Mutation$RejectOfferUser$HookResult {
  Mutation$RejectOfferUser$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$RejectOfferUser runMutation;

  final graphql.QueryResult<Mutation$RejectOfferUser> result;
}

Mutation$RejectOfferUser$HookResult useMutation$RejectOfferUser([
  WidgetOptions$Mutation$RejectOfferUser? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$RejectOfferUser(),
  );
  return Mutation$RejectOfferUser$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$RejectOfferUser>
useWatchMutation$RejectOfferUser(
  WatchOptions$Mutation$RejectOfferUser options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$RejectOfferUser
    extends graphql.MutationOptions<Mutation$RejectOfferUser> {
  WidgetOptions$Mutation$RejectOfferUser({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RejectOfferUser? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$RejectOfferUser? onCompleted,
    graphql.OnMutationUpdate<Mutation$RejectOfferUser>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null ? null : _parserFn$Mutation$RejectOfferUser(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationRejectOfferUser,
         parserFn: _parserFn$Mutation$RejectOfferUser,
       );

  final OnMutationCompleted$Mutation$RejectOfferUser? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$RejectOfferUser =
    graphql.MultiSourceResult<Mutation$RejectOfferUser> Function(
      Variables$Mutation$RejectOfferUser, {
      Object? optimisticResult,
      Mutation$RejectOfferUser? typedOptimisticResult,
    });
typedef Builder$Mutation$RejectOfferUser =
    widgets.Widget Function(
      RunMutation$Mutation$RejectOfferUser,
      graphql.QueryResult<Mutation$RejectOfferUser>?,
    );

class Mutation$RejectOfferUser$Widget
    extends graphql_flutter.Mutation<Mutation$RejectOfferUser> {
  Mutation$RejectOfferUser$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$RejectOfferUser? options,
    required Builder$Mutation$RejectOfferUser builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$RejectOfferUser(),
         builder: (run, result) => builder(
           (variables, {optimisticResult, typedOptimisticResult}) => run(
             variables.toJson(),
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}

class Mutation$RejectOfferUser$rejectOfferUser {
  Mutation$RejectOfferUser$rejectOfferUser({
    required this.id,
    this.$__typename = 'Offer',
  });

  factory Mutation$RejectOfferUser$rejectOfferUser.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$RejectOfferUser$rejectOfferUser(
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RejectOfferUser$rejectOfferUser ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension$Mutation$RejectOfferUser$rejectOfferUser
    on Mutation$RejectOfferUser$rejectOfferUser {
  CopyWith$Mutation$RejectOfferUser$rejectOfferUser<
    Mutation$RejectOfferUser$rejectOfferUser
  >
  get copyWith =>
      CopyWith$Mutation$RejectOfferUser$rejectOfferUser(this, (i) => i);
}

abstract class CopyWith$Mutation$RejectOfferUser$rejectOfferUser<TRes> {
  factory CopyWith$Mutation$RejectOfferUser$rejectOfferUser(
    Mutation$RejectOfferUser$rejectOfferUser instance,
    TRes Function(Mutation$RejectOfferUser$rejectOfferUser) then,
  ) = _CopyWithImpl$Mutation$RejectOfferUser$rejectOfferUser;

  factory CopyWith$Mutation$RejectOfferUser$rejectOfferUser.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RejectOfferUser$rejectOfferUser;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$RejectOfferUser$rejectOfferUser<TRes>
    implements CopyWith$Mutation$RejectOfferUser$rejectOfferUser<TRes> {
  _CopyWithImpl$Mutation$RejectOfferUser$rejectOfferUser(
    this._instance,
    this._then,
  );

  final Mutation$RejectOfferUser$rejectOfferUser _instance;

  final TRes Function(Mutation$RejectOfferUser$rejectOfferUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$RejectOfferUser$rejectOfferUser(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$RejectOfferUser$rejectOfferUser<TRes>
    implements CopyWith$Mutation$RejectOfferUser$rejectOfferUser<TRes> {
  _CopyWithStubImpl$Mutation$RejectOfferUser$rejectOfferUser(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$UpdateOfferPricePartner {
  factory Variables$Mutation$UpdateOfferPricePartner({
    required String updateOfferPricePartnerId,
    required String price,
  }) => Variables$Mutation$UpdateOfferPricePartner._({
    r'updateOfferPricePartnerId': updateOfferPricePartnerId,
    r'price': price,
  });

  Variables$Mutation$UpdateOfferPricePartner._(this._$data);

  factory Variables$Mutation$UpdateOfferPricePartner.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$updateOfferPricePartnerId = data['updateOfferPricePartnerId'];
    result$data['updateOfferPricePartnerId'] =
        (l$updateOfferPricePartnerId as String);
    final l$price = data['price'];
    result$data['price'] = (l$price as String);
    return Variables$Mutation$UpdateOfferPricePartner._(result$data);
  }

  Map<String, dynamic> _$data;

  String get updateOfferPricePartnerId =>
      (_$data['updateOfferPricePartnerId'] as String);

  String get price => (_$data['price'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$updateOfferPricePartnerId = updateOfferPricePartnerId;
    result$data['updateOfferPricePartnerId'] = l$updateOfferPricePartnerId;
    final l$price = price;
    result$data['price'] = l$price;
    return result$data;
  }

  CopyWith$Variables$Mutation$UpdateOfferPricePartner<
    Variables$Mutation$UpdateOfferPricePartner
  >
  get copyWith =>
      CopyWith$Variables$Mutation$UpdateOfferPricePartner(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UpdateOfferPricePartner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateOfferPricePartnerId = updateOfferPricePartnerId;
    final lOther$updateOfferPricePartnerId = other.updateOfferPricePartnerId;
    if (l$updateOfferPricePartnerId != lOther$updateOfferPricePartnerId) {
      return false;
    }
    final l$price = price;
    final lOther$price = other.price;
    if (l$price != lOther$price) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$updateOfferPricePartnerId = updateOfferPricePartnerId;
    final l$price = price;
    return Object.hashAll([l$updateOfferPricePartnerId, l$price]);
  }
}

abstract class CopyWith$Variables$Mutation$UpdateOfferPricePartner<TRes> {
  factory CopyWith$Variables$Mutation$UpdateOfferPricePartner(
    Variables$Mutation$UpdateOfferPricePartner instance,
    TRes Function(Variables$Mutation$UpdateOfferPricePartner) then,
  ) = _CopyWithImpl$Variables$Mutation$UpdateOfferPricePartner;

  factory CopyWith$Variables$Mutation$UpdateOfferPricePartner.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UpdateOfferPricePartner;

  TRes call({String? updateOfferPricePartnerId, String? price});
}

class _CopyWithImpl$Variables$Mutation$UpdateOfferPricePartner<TRes>
    implements CopyWith$Variables$Mutation$UpdateOfferPricePartner<TRes> {
  _CopyWithImpl$Variables$Mutation$UpdateOfferPricePartner(
    this._instance,
    this._then,
  );

  final Variables$Mutation$UpdateOfferPricePartner _instance;

  final TRes Function(Variables$Mutation$UpdateOfferPricePartner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateOfferPricePartnerId = _undefined,
    Object? price = _undefined,
  }) => _then(
    Variables$Mutation$UpdateOfferPricePartner._({
      ..._instance._$data,
      if (updateOfferPricePartnerId != _undefined &&
          updateOfferPricePartnerId != null)
        'updateOfferPricePartnerId': (updateOfferPricePartnerId as String),
      if (price != _undefined && price != null) 'price': (price as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UpdateOfferPricePartner<TRes>
    implements CopyWith$Variables$Mutation$UpdateOfferPricePartner<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UpdateOfferPricePartner(this._res);

  TRes _res;

  call({String? updateOfferPricePartnerId, String? price}) => _res;
}

class Mutation$UpdateOfferPricePartner {
  Mutation$UpdateOfferPricePartner({
    required this.updateOfferPricePartner,
    this.$__typename = 'Mutation',
  });

  factory Mutation$UpdateOfferPricePartner.fromJson(Map<String, dynamic> json) {
    final l$updateOfferPricePartner = json['updateOfferPricePartner'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateOfferPricePartner(
      updateOfferPricePartner:
          Mutation$UpdateOfferPricePartner$updateOfferPricePartner.fromJson(
            (l$updateOfferPricePartner as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$UpdateOfferPricePartner$updateOfferPricePartner
  updateOfferPricePartner;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$updateOfferPricePartner = updateOfferPricePartner;
    _resultData['updateOfferPricePartner'] = l$updateOfferPricePartner.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$updateOfferPricePartner = updateOfferPricePartner;
    final l$$__typename = $__typename;
    return Object.hashAll([l$updateOfferPricePartner, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateOfferPricePartner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateOfferPricePartner = updateOfferPricePartner;
    final lOther$updateOfferPricePartner = other.updateOfferPricePartner;
    if (l$updateOfferPricePartner != lOther$updateOfferPricePartner) {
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

extension UtilityExtension$Mutation$UpdateOfferPricePartner
    on Mutation$UpdateOfferPricePartner {
  CopyWith$Mutation$UpdateOfferPricePartner<Mutation$UpdateOfferPricePartner>
  get copyWith => CopyWith$Mutation$UpdateOfferPricePartner(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateOfferPricePartner<TRes> {
  factory CopyWith$Mutation$UpdateOfferPricePartner(
    Mutation$UpdateOfferPricePartner instance,
    TRes Function(Mutation$UpdateOfferPricePartner) then,
  ) = _CopyWithImpl$Mutation$UpdateOfferPricePartner;

  factory CopyWith$Mutation$UpdateOfferPricePartner.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateOfferPricePartner;

  TRes call({
    Mutation$UpdateOfferPricePartner$updateOfferPricePartner?
    updateOfferPricePartner,
    String? $__typename,
  });
  CopyWith$Mutation$UpdateOfferPricePartner$updateOfferPricePartner<TRes>
  get updateOfferPricePartner;
}

class _CopyWithImpl$Mutation$UpdateOfferPricePartner<TRes>
    implements CopyWith$Mutation$UpdateOfferPricePartner<TRes> {
  _CopyWithImpl$Mutation$UpdateOfferPricePartner(this._instance, this._then);

  final Mutation$UpdateOfferPricePartner _instance;

  final TRes Function(Mutation$UpdateOfferPricePartner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateOfferPricePartner = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateOfferPricePartner(
      updateOfferPricePartner:
          updateOfferPricePartner == _undefined ||
              updateOfferPricePartner == null
          ? _instance.updateOfferPricePartner
          : (updateOfferPricePartner
                as Mutation$UpdateOfferPricePartner$updateOfferPricePartner),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdateOfferPricePartner$updateOfferPricePartner<TRes>
  get updateOfferPricePartner {
    final local$updateOfferPricePartner = _instance.updateOfferPricePartner;
    return CopyWith$Mutation$UpdateOfferPricePartner$updateOfferPricePartner(
      local$updateOfferPricePartner,
      (e) => call(updateOfferPricePartner: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$UpdateOfferPricePartner<TRes>
    implements CopyWith$Mutation$UpdateOfferPricePartner<TRes> {
  _CopyWithStubImpl$Mutation$UpdateOfferPricePartner(this._res);

  TRes _res;

  call({
    Mutation$UpdateOfferPricePartner$updateOfferPricePartner?
    updateOfferPricePartner,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UpdateOfferPricePartner$updateOfferPricePartner<TRes>
  get updateOfferPricePartner =>
      CopyWith$Mutation$UpdateOfferPricePartner$updateOfferPricePartner.stub(
        _res,
      );
}

const documentNodeMutationUpdateOfferPricePartner = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UpdateOfferPricePartner'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(
            name: NameNode(value: 'updateOfferPricePartnerId'),
          ),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'price')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'updateOfferPricePartner'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'id'),
                value: VariableNode(
                  name: NameNode(value: 'updateOfferPricePartnerId'),
                ),
              ),
              ArgumentNode(
                name: NameNode(value: 'price'),
                value: VariableNode(name: NameNode(value: 'price')),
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
Mutation$UpdateOfferPricePartner _parserFn$Mutation$UpdateOfferPricePartner(
  Map<String, dynamic> data,
) => Mutation$UpdateOfferPricePartner.fromJson(data);
typedef OnMutationCompleted$Mutation$UpdateOfferPricePartner =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$UpdateOfferPricePartner?,
    );

class Options$Mutation$UpdateOfferPricePartner
    extends graphql.MutationOptions<Mutation$UpdateOfferPricePartner> {
  Options$Mutation$UpdateOfferPricePartner({
    String? operationName,
    required Variables$Mutation$UpdateOfferPricePartner variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateOfferPricePartner? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateOfferPricePartner? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateOfferPricePartner>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null
                     ? null
                     : _parserFn$Mutation$UpdateOfferPricePartner(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateOfferPricePartner,
         parserFn: _parserFn$Mutation$UpdateOfferPricePartner,
       );

  final OnMutationCompleted$Mutation$UpdateOfferPricePartner?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$UpdateOfferPricePartner
    extends graphql.WatchQueryOptions<Mutation$UpdateOfferPricePartner> {
  WatchOptions$Mutation$UpdateOfferPricePartner({
    String? operationName,
    required Variables$Mutation$UpdateOfferPricePartner variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateOfferPricePartner? typedOptimisticResult,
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
         document: documentNodeMutationUpdateOfferPricePartner,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$UpdateOfferPricePartner,
       );
}

extension ClientExtension$Mutation$UpdateOfferPricePartner
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$UpdateOfferPricePartner>>
  mutate$UpdateOfferPricePartner(
    Options$Mutation$UpdateOfferPricePartner options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$UpdateOfferPricePartner>
  watchMutation$UpdateOfferPricePartner(
    WatchOptions$Mutation$UpdateOfferPricePartner options,
  ) => this.watchMutation(options);
}

class Mutation$UpdateOfferPricePartner$HookResult {
  Mutation$UpdateOfferPricePartner$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$UpdateOfferPricePartner runMutation;

  final graphql.QueryResult<Mutation$UpdateOfferPricePartner> result;
}

Mutation$UpdateOfferPricePartner$HookResult
useMutation$UpdateOfferPricePartner([
  WidgetOptions$Mutation$UpdateOfferPricePartner? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$UpdateOfferPricePartner(),
  );
  return Mutation$UpdateOfferPricePartner$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$UpdateOfferPricePartner>
useWatchMutation$UpdateOfferPricePartner(
  WatchOptions$Mutation$UpdateOfferPricePartner options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$UpdateOfferPricePartner
    extends graphql.MutationOptions<Mutation$UpdateOfferPricePartner> {
  WidgetOptions$Mutation$UpdateOfferPricePartner({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateOfferPricePartner? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateOfferPricePartner? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateOfferPricePartner>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null
                     ? null
                     : _parserFn$Mutation$UpdateOfferPricePartner(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateOfferPricePartner,
         parserFn: _parserFn$Mutation$UpdateOfferPricePartner,
       );

  final OnMutationCompleted$Mutation$UpdateOfferPricePartner?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$UpdateOfferPricePartner =
    graphql.MultiSourceResult<Mutation$UpdateOfferPricePartner> Function(
      Variables$Mutation$UpdateOfferPricePartner, {
      Object? optimisticResult,
      Mutation$UpdateOfferPricePartner? typedOptimisticResult,
    });
typedef Builder$Mutation$UpdateOfferPricePartner =
    widgets.Widget Function(
      RunMutation$Mutation$UpdateOfferPricePartner,
      graphql.QueryResult<Mutation$UpdateOfferPricePartner>?,
    );

class Mutation$UpdateOfferPricePartner$Widget
    extends graphql_flutter.Mutation<Mutation$UpdateOfferPricePartner> {
  Mutation$UpdateOfferPricePartner$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$UpdateOfferPricePartner? options,
    required Builder$Mutation$UpdateOfferPricePartner builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$UpdateOfferPricePartner(),
         builder: (run, result) => builder(
           (variables, {optimisticResult, typedOptimisticResult}) => run(
             variables.toJson(),
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}

class Mutation$UpdateOfferPricePartner$updateOfferPricePartner {
  Mutation$UpdateOfferPricePartner$updateOfferPricePartner({
    required this.id,
    this.$__typename = 'Offer',
  });

  factory Mutation$UpdateOfferPricePartner$updateOfferPricePartner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateOfferPricePartner$updateOfferPricePartner(
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateOfferPricePartner$updateOfferPricePartner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension$Mutation$UpdateOfferPricePartner$updateOfferPricePartner
    on Mutation$UpdateOfferPricePartner$updateOfferPricePartner {
  CopyWith$Mutation$UpdateOfferPricePartner$updateOfferPricePartner<
    Mutation$UpdateOfferPricePartner$updateOfferPricePartner
  >
  get copyWith =>
      CopyWith$Mutation$UpdateOfferPricePartner$updateOfferPricePartner(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$UpdateOfferPricePartner$updateOfferPricePartner<
  TRes
> {
  factory CopyWith$Mutation$UpdateOfferPricePartner$updateOfferPricePartner(
    Mutation$UpdateOfferPricePartner$updateOfferPricePartner instance,
    TRes Function(Mutation$UpdateOfferPricePartner$updateOfferPricePartner)
    then,
  ) = _CopyWithImpl$Mutation$UpdateOfferPricePartner$updateOfferPricePartner;

  factory CopyWith$Mutation$UpdateOfferPricePartner$updateOfferPricePartner.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$UpdateOfferPricePartner$updateOfferPricePartner;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$UpdateOfferPricePartner$updateOfferPricePartner<
  TRes
>
    implements
        CopyWith$Mutation$UpdateOfferPricePartner$updateOfferPricePartner<
          TRes
        > {
  _CopyWithImpl$Mutation$UpdateOfferPricePartner$updateOfferPricePartner(
    this._instance,
    this._then,
  );

  final Mutation$UpdateOfferPricePartner$updateOfferPricePartner _instance;

  final TRes Function(Mutation$UpdateOfferPricePartner$updateOfferPricePartner)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$UpdateOfferPricePartner$updateOfferPricePartner(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$UpdateOfferPricePartner$updateOfferPricePartner<
  TRes
>
    implements
        CopyWith$Mutation$UpdateOfferPricePartner$updateOfferPricePartner<
          TRes
        > {
  _CopyWithStubImpl$Mutation$UpdateOfferPricePartner$updateOfferPricePartner(
    this._res,
  );

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$UpdateOfferPriceUser {
  factory Variables$Mutation$UpdateOfferPriceUser({
    required String updateOfferPriceUserId,
    required String price,
  }) => Variables$Mutation$UpdateOfferPriceUser._({
    r'updateOfferPriceUserId': updateOfferPriceUserId,
    r'price': price,
  });

  Variables$Mutation$UpdateOfferPriceUser._(this._$data);

  factory Variables$Mutation$UpdateOfferPriceUser.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$updateOfferPriceUserId = data['updateOfferPriceUserId'];
    result$data['updateOfferPriceUserId'] =
        (l$updateOfferPriceUserId as String);
    final l$price = data['price'];
    result$data['price'] = (l$price as String);
    return Variables$Mutation$UpdateOfferPriceUser._(result$data);
  }

  Map<String, dynamic> _$data;

  String get updateOfferPriceUserId =>
      (_$data['updateOfferPriceUserId'] as String);

  String get price => (_$data['price'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$updateOfferPriceUserId = updateOfferPriceUserId;
    result$data['updateOfferPriceUserId'] = l$updateOfferPriceUserId;
    final l$price = price;
    result$data['price'] = l$price;
    return result$data;
  }

  CopyWith$Variables$Mutation$UpdateOfferPriceUser<
    Variables$Mutation$UpdateOfferPriceUser
  >
  get copyWith =>
      CopyWith$Variables$Mutation$UpdateOfferPriceUser(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UpdateOfferPriceUser ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateOfferPriceUserId = updateOfferPriceUserId;
    final lOther$updateOfferPriceUserId = other.updateOfferPriceUserId;
    if (l$updateOfferPriceUserId != lOther$updateOfferPriceUserId) {
      return false;
    }
    final l$price = price;
    final lOther$price = other.price;
    if (l$price != lOther$price) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$updateOfferPriceUserId = updateOfferPriceUserId;
    final l$price = price;
    return Object.hashAll([l$updateOfferPriceUserId, l$price]);
  }
}

abstract class CopyWith$Variables$Mutation$UpdateOfferPriceUser<TRes> {
  factory CopyWith$Variables$Mutation$UpdateOfferPriceUser(
    Variables$Mutation$UpdateOfferPriceUser instance,
    TRes Function(Variables$Mutation$UpdateOfferPriceUser) then,
  ) = _CopyWithImpl$Variables$Mutation$UpdateOfferPriceUser;

  factory CopyWith$Variables$Mutation$UpdateOfferPriceUser.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UpdateOfferPriceUser;

  TRes call({String? updateOfferPriceUserId, String? price});
}

class _CopyWithImpl$Variables$Mutation$UpdateOfferPriceUser<TRes>
    implements CopyWith$Variables$Mutation$UpdateOfferPriceUser<TRes> {
  _CopyWithImpl$Variables$Mutation$UpdateOfferPriceUser(
    this._instance,
    this._then,
  );

  final Variables$Mutation$UpdateOfferPriceUser _instance;

  final TRes Function(Variables$Mutation$UpdateOfferPriceUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateOfferPriceUserId = _undefined,
    Object? price = _undefined,
  }) => _then(
    Variables$Mutation$UpdateOfferPriceUser._({
      ..._instance._$data,
      if (updateOfferPriceUserId != _undefined &&
          updateOfferPriceUserId != null)
        'updateOfferPriceUserId': (updateOfferPriceUserId as String),
      if (price != _undefined && price != null) 'price': (price as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UpdateOfferPriceUser<TRes>
    implements CopyWith$Variables$Mutation$UpdateOfferPriceUser<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UpdateOfferPriceUser(this._res);

  TRes _res;

  call({String? updateOfferPriceUserId, String? price}) => _res;
}

class Mutation$UpdateOfferPriceUser {
  Mutation$UpdateOfferPriceUser({
    required this.updateOfferPriceUser,
    this.$__typename = 'Mutation',
  });

  factory Mutation$UpdateOfferPriceUser.fromJson(Map<String, dynamic> json) {
    final l$updateOfferPriceUser = json['updateOfferPriceUser'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateOfferPriceUser(
      updateOfferPriceUser:
          Mutation$UpdateOfferPriceUser$updateOfferPriceUser.fromJson(
            (l$updateOfferPriceUser as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$UpdateOfferPriceUser$updateOfferPriceUser updateOfferPriceUser;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$updateOfferPriceUser = updateOfferPriceUser;
    _resultData['updateOfferPriceUser'] = l$updateOfferPriceUser.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$updateOfferPriceUser = updateOfferPriceUser;
    final l$$__typename = $__typename;
    return Object.hashAll([l$updateOfferPriceUser, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateOfferPriceUser ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateOfferPriceUser = updateOfferPriceUser;
    final lOther$updateOfferPriceUser = other.updateOfferPriceUser;
    if (l$updateOfferPriceUser != lOther$updateOfferPriceUser) {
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

extension UtilityExtension$Mutation$UpdateOfferPriceUser
    on Mutation$UpdateOfferPriceUser {
  CopyWith$Mutation$UpdateOfferPriceUser<Mutation$UpdateOfferPriceUser>
  get copyWith => CopyWith$Mutation$UpdateOfferPriceUser(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateOfferPriceUser<TRes> {
  factory CopyWith$Mutation$UpdateOfferPriceUser(
    Mutation$UpdateOfferPriceUser instance,
    TRes Function(Mutation$UpdateOfferPriceUser) then,
  ) = _CopyWithImpl$Mutation$UpdateOfferPriceUser;

  factory CopyWith$Mutation$UpdateOfferPriceUser.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateOfferPriceUser;

  TRes call({
    Mutation$UpdateOfferPriceUser$updateOfferPriceUser? updateOfferPriceUser,
    String? $__typename,
  });
  CopyWith$Mutation$UpdateOfferPriceUser$updateOfferPriceUser<TRes>
  get updateOfferPriceUser;
}

class _CopyWithImpl$Mutation$UpdateOfferPriceUser<TRes>
    implements CopyWith$Mutation$UpdateOfferPriceUser<TRes> {
  _CopyWithImpl$Mutation$UpdateOfferPriceUser(this._instance, this._then);

  final Mutation$UpdateOfferPriceUser _instance;

  final TRes Function(Mutation$UpdateOfferPriceUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateOfferPriceUser = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateOfferPriceUser(
      updateOfferPriceUser:
          updateOfferPriceUser == _undefined || updateOfferPriceUser == null
          ? _instance.updateOfferPriceUser
          : (updateOfferPriceUser
                as Mutation$UpdateOfferPriceUser$updateOfferPriceUser),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdateOfferPriceUser$updateOfferPriceUser<TRes>
  get updateOfferPriceUser {
    final local$updateOfferPriceUser = _instance.updateOfferPriceUser;
    return CopyWith$Mutation$UpdateOfferPriceUser$updateOfferPriceUser(
      local$updateOfferPriceUser,
      (e) => call(updateOfferPriceUser: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$UpdateOfferPriceUser<TRes>
    implements CopyWith$Mutation$UpdateOfferPriceUser<TRes> {
  _CopyWithStubImpl$Mutation$UpdateOfferPriceUser(this._res);

  TRes _res;

  call({
    Mutation$UpdateOfferPriceUser$updateOfferPriceUser? updateOfferPriceUser,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UpdateOfferPriceUser$updateOfferPriceUser<TRes>
  get updateOfferPriceUser =>
      CopyWith$Mutation$UpdateOfferPriceUser$updateOfferPriceUser.stub(_res);
}

const documentNodeMutationUpdateOfferPriceUser = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UpdateOfferPriceUser'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(
            name: NameNode(value: 'updateOfferPriceUserId'),
          ),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'price')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'updateOfferPriceUser'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'id'),
                value: VariableNode(
                  name: NameNode(value: 'updateOfferPriceUserId'),
                ),
              ),
              ArgumentNode(
                name: NameNode(value: 'price'),
                value: VariableNode(name: NameNode(value: 'price')),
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
Mutation$UpdateOfferPriceUser _parserFn$Mutation$UpdateOfferPriceUser(
  Map<String, dynamic> data,
) => Mutation$UpdateOfferPriceUser.fromJson(data);
typedef OnMutationCompleted$Mutation$UpdateOfferPriceUser =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$UpdateOfferPriceUser?,
    );

class Options$Mutation$UpdateOfferPriceUser
    extends graphql.MutationOptions<Mutation$UpdateOfferPriceUser> {
  Options$Mutation$UpdateOfferPriceUser({
    String? operationName,
    required Variables$Mutation$UpdateOfferPriceUser variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateOfferPriceUser? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateOfferPriceUser? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateOfferPriceUser>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null
                     ? null
                     : _parserFn$Mutation$UpdateOfferPriceUser(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateOfferPriceUser,
         parserFn: _parserFn$Mutation$UpdateOfferPriceUser,
       );

  final OnMutationCompleted$Mutation$UpdateOfferPriceUser?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$UpdateOfferPriceUser
    extends graphql.WatchQueryOptions<Mutation$UpdateOfferPriceUser> {
  WatchOptions$Mutation$UpdateOfferPriceUser({
    String? operationName,
    required Variables$Mutation$UpdateOfferPriceUser variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateOfferPriceUser? typedOptimisticResult,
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
         document: documentNodeMutationUpdateOfferPriceUser,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$UpdateOfferPriceUser,
       );
}

extension ClientExtension$Mutation$UpdateOfferPriceUser
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$UpdateOfferPriceUser>>
  mutate$UpdateOfferPriceUser(
    Options$Mutation$UpdateOfferPriceUser options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$UpdateOfferPriceUser>
  watchMutation$UpdateOfferPriceUser(
    WatchOptions$Mutation$UpdateOfferPriceUser options,
  ) => this.watchMutation(options);
}

class Mutation$UpdateOfferPriceUser$HookResult {
  Mutation$UpdateOfferPriceUser$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$UpdateOfferPriceUser runMutation;

  final graphql.QueryResult<Mutation$UpdateOfferPriceUser> result;
}

Mutation$UpdateOfferPriceUser$HookResult useMutation$UpdateOfferPriceUser([
  WidgetOptions$Mutation$UpdateOfferPriceUser? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$UpdateOfferPriceUser(),
  );
  return Mutation$UpdateOfferPriceUser$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$UpdateOfferPriceUser>
useWatchMutation$UpdateOfferPriceUser(
  WatchOptions$Mutation$UpdateOfferPriceUser options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$UpdateOfferPriceUser
    extends graphql.MutationOptions<Mutation$UpdateOfferPriceUser> {
  WidgetOptions$Mutation$UpdateOfferPriceUser({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateOfferPriceUser? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateOfferPriceUser? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateOfferPriceUser>? update,
    graphql.OnError? onError,
  }) : onCompletedWithParsed = onCompleted,
       super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         onCompleted: onCompleted == null
             ? null
             : (data) => onCompleted(
                 data,
                 data == null
                     ? null
                     : _parserFn$Mutation$UpdateOfferPriceUser(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateOfferPriceUser,
         parserFn: _parserFn$Mutation$UpdateOfferPriceUser,
       );

  final OnMutationCompleted$Mutation$UpdateOfferPriceUser?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$UpdateOfferPriceUser =
    graphql.MultiSourceResult<Mutation$UpdateOfferPriceUser> Function(
      Variables$Mutation$UpdateOfferPriceUser, {
      Object? optimisticResult,
      Mutation$UpdateOfferPriceUser? typedOptimisticResult,
    });
typedef Builder$Mutation$UpdateOfferPriceUser =
    widgets.Widget Function(
      RunMutation$Mutation$UpdateOfferPriceUser,
      graphql.QueryResult<Mutation$UpdateOfferPriceUser>?,
    );

class Mutation$UpdateOfferPriceUser$Widget
    extends graphql_flutter.Mutation<Mutation$UpdateOfferPriceUser> {
  Mutation$UpdateOfferPriceUser$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$UpdateOfferPriceUser? options,
    required Builder$Mutation$UpdateOfferPriceUser builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$UpdateOfferPriceUser(),
         builder: (run, result) => builder(
           (variables, {optimisticResult, typedOptimisticResult}) => run(
             variables.toJson(),
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}

class Mutation$UpdateOfferPriceUser$updateOfferPriceUser {
  Mutation$UpdateOfferPriceUser$updateOfferPriceUser({
    required this.id,
    this.$__typename = 'Offer',
  });

  factory Mutation$UpdateOfferPriceUser$updateOfferPriceUser.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateOfferPriceUser$updateOfferPriceUser(
      id: (l$id as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateOfferPriceUser$updateOfferPriceUser ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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

extension UtilityExtension$Mutation$UpdateOfferPriceUser$updateOfferPriceUser
    on Mutation$UpdateOfferPriceUser$updateOfferPriceUser {
  CopyWith$Mutation$UpdateOfferPriceUser$updateOfferPriceUser<
    Mutation$UpdateOfferPriceUser$updateOfferPriceUser
  >
  get copyWith => CopyWith$Mutation$UpdateOfferPriceUser$updateOfferPriceUser(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Mutation$UpdateOfferPriceUser$updateOfferPriceUser<
  TRes
> {
  factory CopyWith$Mutation$UpdateOfferPriceUser$updateOfferPriceUser(
    Mutation$UpdateOfferPriceUser$updateOfferPriceUser instance,
    TRes Function(Mutation$UpdateOfferPriceUser$updateOfferPriceUser) then,
  ) = _CopyWithImpl$Mutation$UpdateOfferPriceUser$updateOfferPriceUser;

  factory CopyWith$Mutation$UpdateOfferPriceUser$updateOfferPriceUser.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$UpdateOfferPriceUser$updateOfferPriceUser;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$UpdateOfferPriceUser$updateOfferPriceUser<TRes>
    implements
        CopyWith$Mutation$UpdateOfferPriceUser$updateOfferPriceUser<TRes> {
  _CopyWithImpl$Mutation$UpdateOfferPriceUser$updateOfferPriceUser(
    this._instance,
    this._then,
  );

  final Mutation$UpdateOfferPriceUser$updateOfferPriceUser _instance;

  final TRes Function(Mutation$UpdateOfferPriceUser$updateOfferPriceUser) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$UpdateOfferPriceUser$updateOfferPriceUser(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$UpdateOfferPriceUser$updateOfferPriceUser<TRes>
    implements
        CopyWith$Mutation$UpdateOfferPriceUser$updateOfferPriceUser<TRes> {
  _CopyWithStubImpl$Mutation$UpdateOfferPriceUser$updateOfferPriceUser(
    this._res,
  );

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}
