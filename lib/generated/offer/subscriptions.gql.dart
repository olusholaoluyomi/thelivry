import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Subscription$OfferChange {
  Subscription$OfferChange({required this.offerChange});

  factory Subscription$OfferChange.fromJson(Map<String, dynamic> json) {
    final l$offerChange = json['offerChange'];
    return Subscription$OfferChange(
      offerChange: Subscription$OfferChange$offerChange.fromJson(
        (l$offerChange as Map<String, dynamic>),
      ),
    );
  }

  final Subscription$OfferChange$offerChange offerChange;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$offerChange = offerChange;
    _resultData['offerChange'] = l$offerChange.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$offerChange = offerChange;
    return Object.hashAll([l$offerChange]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$OfferChange ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$offerChange = offerChange;
    final lOther$offerChange = other.offerChange;
    if (l$offerChange != lOther$offerChange) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$OfferChange
    on Subscription$OfferChange {
  CopyWith$Subscription$OfferChange<Subscription$OfferChange> get copyWith =>
      CopyWith$Subscription$OfferChange(this, (i) => i);
}

abstract class CopyWith$Subscription$OfferChange<TRes> {
  factory CopyWith$Subscription$OfferChange(
    Subscription$OfferChange instance,
    TRes Function(Subscription$OfferChange) then,
  ) = _CopyWithImpl$Subscription$OfferChange;

  factory CopyWith$Subscription$OfferChange.stub(TRes res) =
      _CopyWithStubImpl$Subscription$OfferChange;

  TRes call({Subscription$OfferChange$offerChange? offerChange});
  CopyWith$Subscription$OfferChange$offerChange<TRes> get offerChange;
}

class _CopyWithImpl$Subscription$OfferChange<TRes>
    implements CopyWith$Subscription$OfferChange<TRes> {
  _CopyWithImpl$Subscription$OfferChange(this._instance, this._then);

  final Subscription$OfferChange _instance;

  final TRes Function(Subscription$OfferChange) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? offerChange = _undefined}) => _then(
    Subscription$OfferChange(
      offerChange: offerChange == _undefined || offerChange == null
          ? _instance.offerChange
          : (offerChange as Subscription$OfferChange$offerChange),
    ),
  );

  CopyWith$Subscription$OfferChange$offerChange<TRes> get offerChange {
    final local$offerChange = _instance.offerChange;
    return CopyWith$Subscription$OfferChange$offerChange(
      local$offerChange,
      (e) => call(offerChange: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$OfferChange<TRes>
    implements CopyWith$Subscription$OfferChange<TRes> {
  _CopyWithStubImpl$Subscription$OfferChange(this._res);

  TRes _res;

  call({Subscription$OfferChange$offerChange? offerChange}) => _res;

  CopyWith$Subscription$OfferChange$offerChange<TRes> get offerChange =>
      CopyWith$Subscription$OfferChange$offerChange.stub(_res);
}

const documentNodeSubscriptionOfferChange = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.subscription,
      name: NameNode(value: 'OfferChange'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'offerChange'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'action'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'offer'),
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
      ),
    ),
  ],
);
Subscription$OfferChange _parserFn$Subscription$OfferChange(
  Map<String, dynamic> data,
) => Subscription$OfferChange.fromJson(data);

class Options$Subscription$OfferChange
    extends graphql.SubscriptionOptions<Subscription$OfferChange> {
  Options$Subscription$OfferChange({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$OfferChange? typedOptimisticResult,
    graphql.Context? context,
  }) : super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeSubscriptionOfferChange,
         parserFn: _parserFn$Subscription$OfferChange,
       );
}

class WatchOptions$Subscription$OfferChange
    extends graphql.WatchQueryOptions<Subscription$OfferChange> {
  WatchOptions$Subscription$OfferChange({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$OfferChange? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeSubscriptionOfferChange,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Subscription$OfferChange,
       );
}

class FetchMoreOptions$Subscription$OfferChange
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Subscription$OfferChange({
    required graphql.UpdateQuery updateQuery,
  }) : super(
         updateQuery: updateQuery,
         document: documentNodeSubscriptionOfferChange,
       );
}

extension ClientExtension$Subscription$OfferChange on graphql.GraphQLClient {
  Stream<graphql.QueryResult<Subscription$OfferChange>> subscribe$OfferChange([
    Options$Subscription$OfferChange? options,
  ]) => this.subscribe(options ?? Options$Subscription$OfferChange());

  graphql.ObservableQuery<Subscription$OfferChange>
  watchSubscription$OfferChange([
    WatchOptions$Subscription$OfferChange? options,
  ]) => this.watchQuery(options ?? WatchOptions$Subscription$OfferChange());
}

graphql.QueryResult<Subscription$OfferChange> useSubscription$OfferChange(
  Options$Subscription$OfferChange options,
) => graphql_flutter.useSubscription(options);

class Subscription$OfferChange$Widget
    extends graphql_flutter.Subscription<Subscription$OfferChange> {
  Subscription$OfferChange$Widget({
    widgets.Key? key,
    Options$Subscription$OfferChange? options,
    required graphql_flutter.SubscriptionBuilder<Subscription$OfferChange>
    builder,
    graphql_flutter.OnSubscriptionResult<Subscription$OfferChange>?
    onSubscriptionResult,
  }) : super(
         key: key,
         options: options ?? Options$Subscription$OfferChange(),
         builder: builder,
         onSubscriptionResult: onSubscriptionResult,
       );
}

class Subscription$OfferChange$offerChange {
  Subscription$OfferChange$offerChange({
    required this.action,
    required this.offer,
    this.$__typename = 'OfferSubOutput',
  });

  factory Subscription$OfferChange$offerChange.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$action = json['action'];
    final l$offer = json['offer'];
    final l$$__typename = json['__typename'];
    return Subscription$OfferChange$offerChange(
      action: fromJson$Enum$OfferActions((l$action as String)),
      offer: Subscription$OfferChange$offerChange$offer.fromJson(
        (l$offer as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Enum$OfferActions action;

  final Subscription$OfferChange$offerChange$offer offer;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$action = action;
    _resultData['action'] = toJson$Enum$OfferActions(l$action);
    final l$offer = offer;
    _resultData['offer'] = l$offer.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$action = action;
    final l$offer = offer;
    final l$$__typename = $__typename;
    return Object.hashAll([l$action, l$offer, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$OfferChange$offerChange ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$action = action;
    final lOther$action = other.action;
    if (l$action != lOther$action) {
      return false;
    }
    final l$offer = offer;
    final lOther$offer = other.offer;
    if (l$offer != lOther$offer) {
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

extension UtilityExtension$Subscription$OfferChange$offerChange
    on Subscription$OfferChange$offerChange {
  CopyWith$Subscription$OfferChange$offerChange<
    Subscription$OfferChange$offerChange
  >
  get copyWith => CopyWith$Subscription$OfferChange$offerChange(this, (i) => i);
}

abstract class CopyWith$Subscription$OfferChange$offerChange<TRes> {
  factory CopyWith$Subscription$OfferChange$offerChange(
    Subscription$OfferChange$offerChange instance,
    TRes Function(Subscription$OfferChange$offerChange) then,
  ) = _CopyWithImpl$Subscription$OfferChange$offerChange;

  factory CopyWith$Subscription$OfferChange$offerChange.stub(TRes res) =
      _CopyWithStubImpl$Subscription$OfferChange$offerChange;

  TRes call({
    Enum$OfferActions? action,
    Subscription$OfferChange$offerChange$offer? offer,
    String? $__typename,
  });
  CopyWith$Subscription$OfferChange$offerChange$offer<TRes> get offer;
}

class _CopyWithImpl$Subscription$OfferChange$offerChange<TRes>
    implements CopyWith$Subscription$OfferChange$offerChange<TRes> {
  _CopyWithImpl$Subscription$OfferChange$offerChange(
    this._instance,
    this._then,
  );

  final Subscription$OfferChange$offerChange _instance;

  final TRes Function(Subscription$OfferChange$offerChange) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? action = _undefined,
    Object? offer = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$OfferChange$offerChange(
      action: action == _undefined || action == null
          ? _instance.action
          : (action as Enum$OfferActions),
      offer: offer == _undefined || offer == null
          ? _instance.offer
          : (offer as Subscription$OfferChange$offerChange$offer),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Subscription$OfferChange$offerChange$offer<TRes> get offer {
    final local$offer = _instance.offer;
    return CopyWith$Subscription$OfferChange$offerChange$offer(
      local$offer,
      (e) => call(offer: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$OfferChange$offerChange<TRes>
    implements CopyWith$Subscription$OfferChange$offerChange<TRes> {
  _CopyWithStubImpl$Subscription$OfferChange$offerChange(this._res);

  TRes _res;

  call({
    Enum$OfferActions? action,
    Subscription$OfferChange$offerChange$offer? offer,
    String? $__typename,
  }) => _res;

  CopyWith$Subscription$OfferChange$offerChange$offer<TRes> get offer =>
      CopyWith$Subscription$OfferChange$offerChange$offer.stub(_res);
}

class Subscription$OfferChange$offerChange$offer {
  Subscription$OfferChange$offerChange$offer({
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

  factory Subscription$OfferChange$offerChange$offer.fromJson(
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
    return Subscription$OfferChange$offerChange$offer(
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
                Subscription$OfferChange$offerChange$offer$negotiations.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      partner: Subscription$OfferChange$offerChange$offer$partner.fromJson(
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

  final List<Subscription$OfferChange$offerChange$offer$negotiations>
  negotiations;

  final Subscription$OfferChange$offerChange$offer$partner partner;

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
    if (other is! Subscription$OfferChange$offerChange$offer ||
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

extension UtilityExtension$Subscription$OfferChange$offerChange$offer
    on Subscription$OfferChange$offerChange$offer {
  CopyWith$Subscription$OfferChange$offerChange$offer<
    Subscription$OfferChange$offerChange$offer
  >
  get copyWith =>
      CopyWith$Subscription$OfferChange$offerChange$offer(this, (i) => i);
}

abstract class CopyWith$Subscription$OfferChange$offerChange$offer<TRes> {
  factory CopyWith$Subscription$OfferChange$offerChange$offer(
    Subscription$OfferChange$offerChange$offer instance,
    TRes Function(Subscription$OfferChange$offerChange$offer) then,
  ) = _CopyWithImpl$Subscription$OfferChange$offerChange$offer;

  factory CopyWith$Subscription$OfferChange$offerChange$offer.stub(TRes res) =
      _CopyWithStubImpl$Subscription$OfferChange$offerChange$offer;

  TRes call({
    String? id,
    String? amount,
    String? createdAt,
    String? updatedAt,
    Enum$OfferStatus? userStatus,
    Enum$OfferStatus? partnerStatus,
    String? offeredAt,
    List<Subscription$OfferChange$offerChange$offer$negotiations>? negotiations,
    Subscription$OfferChange$offerChange$offer$partner? partner,
    String? $__typename,
  });
  TRes negotiations(
    Iterable<Subscription$OfferChange$offerChange$offer$negotiations> Function(
      Iterable<
        CopyWith$Subscription$OfferChange$offerChange$offer$negotiations<
          Subscription$OfferChange$offerChange$offer$negotiations
        >
      >,
    )
    _fn,
  );
  CopyWith$Subscription$OfferChange$offerChange$offer$partner<TRes> get partner;
}

class _CopyWithImpl$Subscription$OfferChange$offerChange$offer<TRes>
    implements CopyWith$Subscription$OfferChange$offerChange$offer<TRes> {
  _CopyWithImpl$Subscription$OfferChange$offerChange$offer(
    this._instance,
    this._then,
  );

  final Subscription$OfferChange$offerChange$offer _instance;

  final TRes Function(Subscription$OfferChange$offerChange$offer) _then;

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
    Subscription$OfferChange$offerChange$offer(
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
                  Subscription$OfferChange$offerChange$offer$negotiations
                >),
      partner: partner == _undefined || partner == null
          ? _instance.partner
          : (partner as Subscription$OfferChange$offerChange$offer$partner),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes negotiations(
    Iterable<Subscription$OfferChange$offerChange$offer$negotiations> Function(
      Iterable<
        CopyWith$Subscription$OfferChange$offerChange$offer$negotiations<
          Subscription$OfferChange$offerChange$offer$negotiations
        >
      >,
    )
    _fn,
  ) => call(
    negotiations: _fn(
      _instance.negotiations.map(
        (e) => CopyWith$Subscription$OfferChange$offerChange$offer$negotiations(
          e,
          (i) => i,
        ),
      ),
    ).toList(),
  );

  CopyWith$Subscription$OfferChange$offerChange$offer$partner<TRes>
  get partner {
    final local$partner = _instance.partner;
    return CopyWith$Subscription$OfferChange$offerChange$offer$partner(
      local$partner,
      (e) => call(partner: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$OfferChange$offerChange$offer<TRes>
    implements CopyWith$Subscription$OfferChange$offerChange$offer<TRes> {
  _CopyWithStubImpl$Subscription$OfferChange$offerChange$offer(this._res);

  TRes _res;

  call({
    String? id,
    String? amount,
    String? createdAt,
    String? updatedAt,
    Enum$OfferStatus? userStatus,
    Enum$OfferStatus? partnerStatus,
    String? offeredAt,
    List<Subscription$OfferChange$offerChange$offer$negotiations>? negotiations,
    Subscription$OfferChange$offerChange$offer$partner? partner,
    String? $__typename,
  }) => _res;

  negotiations(_fn) => _res;

  CopyWith$Subscription$OfferChange$offerChange$offer$partner<TRes>
  get partner =>
      CopyWith$Subscription$OfferChange$offerChange$offer$partner.stub(_res);
}

class Subscription$OfferChange$offerChange$offer$negotiations {
  Subscription$OfferChange$offerChange$offer$negotiations({
    required this.amount,
    required this.role,
    required this.timestamp,
    this.$__typename = 'Negotiation',
  });

  factory Subscription$OfferChange$offerChange$offer$negotiations.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$amount = json['amount'];
    final l$role = json['role'];
    final l$timestamp = json['timestamp'];
    final l$$__typename = json['__typename'];
    return Subscription$OfferChange$offerChange$offer$negotiations(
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
    if (other is! Subscription$OfferChange$offerChange$offer$negotiations ||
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

extension UtilityExtension$Subscription$OfferChange$offerChange$offer$negotiations
    on Subscription$OfferChange$offerChange$offer$negotiations {
  CopyWith$Subscription$OfferChange$offerChange$offer$negotiations<
    Subscription$OfferChange$offerChange$offer$negotiations
  >
  get copyWith =>
      CopyWith$Subscription$OfferChange$offerChange$offer$negotiations(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$OfferChange$offerChange$offer$negotiations<
  TRes
> {
  factory CopyWith$Subscription$OfferChange$offerChange$offer$negotiations(
    Subscription$OfferChange$offerChange$offer$negotiations instance,
    TRes Function(Subscription$OfferChange$offerChange$offer$negotiations) then,
  ) = _CopyWithImpl$Subscription$OfferChange$offerChange$offer$negotiations;

  factory CopyWith$Subscription$OfferChange$offerChange$offer$negotiations.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$OfferChange$offerChange$offer$negotiations;

  TRes call({
    String? amount,
    Enum$UserRoles? role,
    String? timestamp,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$OfferChange$offerChange$offer$negotiations<
  TRes
>
    implements
        CopyWith$Subscription$OfferChange$offerChange$offer$negotiations<TRes> {
  _CopyWithImpl$Subscription$OfferChange$offerChange$offer$negotiations(
    this._instance,
    this._then,
  );

  final Subscription$OfferChange$offerChange$offer$negotiations _instance;

  final TRes Function(Subscription$OfferChange$offerChange$offer$negotiations)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? role = _undefined,
    Object? timestamp = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$OfferChange$offerChange$offer$negotiations(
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

class _CopyWithStubImpl$Subscription$OfferChange$offerChange$offer$negotiations<
  TRes
>
    implements
        CopyWith$Subscription$OfferChange$offerChange$offer$negotiations<TRes> {
  _CopyWithStubImpl$Subscription$OfferChange$offerChange$offer$negotiations(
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

class Subscription$OfferChange$offerChange$offer$partner {
  Subscription$OfferChange$offerChange$offer$partner({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.$__typename = 'User',
  });

  factory Subscription$OfferChange$offerChange$offer$partner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$$__typename = json['__typename'];
    return Subscription$OfferChange$offerChange$offer$partner(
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
    if (other is! Subscription$OfferChange$offerChange$offer$partner ||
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

extension UtilityExtension$Subscription$OfferChange$offerChange$offer$partner
    on Subscription$OfferChange$offerChange$offer$partner {
  CopyWith$Subscription$OfferChange$offerChange$offer$partner<
    Subscription$OfferChange$offerChange$offer$partner
  >
  get copyWith => CopyWith$Subscription$OfferChange$offerChange$offer$partner(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Subscription$OfferChange$offerChange$offer$partner<
  TRes
> {
  factory CopyWith$Subscription$OfferChange$offerChange$offer$partner(
    Subscription$OfferChange$offerChange$offer$partner instance,
    TRes Function(Subscription$OfferChange$offerChange$offer$partner) then,
  ) = _CopyWithImpl$Subscription$OfferChange$offerChange$offer$partner;

  factory CopyWith$Subscription$OfferChange$offerChange$offer$partner.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$OfferChange$offerChange$offer$partner;

  TRes call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$OfferChange$offerChange$offer$partner<TRes>
    implements
        CopyWith$Subscription$OfferChange$offerChange$offer$partner<TRes> {
  _CopyWithImpl$Subscription$OfferChange$offerChange$offer$partner(
    this._instance,
    this._then,
  );

  final Subscription$OfferChange$offerChange$offer$partner _instance;

  final TRes Function(Subscription$OfferChange$offerChange$offer$partner) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$OfferChange$offerChange$offer$partner(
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

class _CopyWithStubImpl$Subscription$OfferChange$offerChange$offer$partner<TRes>
    implements
        CopyWith$Subscription$OfferChange$offerChange$offer$partner<TRes> {
  _CopyWithStubImpl$Subscription$OfferChange$offerChange$offer$partner(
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

class Variables$Subscription$OfferChangeByDelivery {
  factory Variables$Subscription$OfferChangeByDelivery({
    required String deliveryId,
  }) => Variables$Subscription$OfferChangeByDelivery._({
    r'deliveryId': deliveryId,
  });

  Variables$Subscription$OfferChangeByDelivery._(this._$data);

  factory Variables$Subscription$OfferChangeByDelivery.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$deliveryId = data['deliveryId'];
    result$data['deliveryId'] = (l$deliveryId as String);
    return Variables$Subscription$OfferChangeByDelivery._(result$data);
  }

  Map<String, dynamic> _$data;

  String get deliveryId => (_$data['deliveryId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$deliveryId = deliveryId;
    result$data['deliveryId'] = l$deliveryId;
    return result$data;
  }

  CopyWith$Variables$Subscription$OfferChangeByDelivery<
    Variables$Subscription$OfferChangeByDelivery
  >
  get copyWith =>
      CopyWith$Variables$Subscription$OfferChangeByDelivery(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Subscription$OfferChangeByDelivery ||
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

abstract class CopyWith$Variables$Subscription$OfferChangeByDelivery<TRes> {
  factory CopyWith$Variables$Subscription$OfferChangeByDelivery(
    Variables$Subscription$OfferChangeByDelivery instance,
    TRes Function(Variables$Subscription$OfferChangeByDelivery) then,
  ) = _CopyWithImpl$Variables$Subscription$OfferChangeByDelivery;

  factory CopyWith$Variables$Subscription$OfferChangeByDelivery.stub(TRes res) =
      _CopyWithStubImpl$Variables$Subscription$OfferChangeByDelivery;

  TRes call({String? deliveryId});
}

class _CopyWithImpl$Variables$Subscription$OfferChangeByDelivery<TRes>
    implements CopyWith$Variables$Subscription$OfferChangeByDelivery<TRes> {
  _CopyWithImpl$Variables$Subscription$OfferChangeByDelivery(
    this._instance,
    this._then,
  );

  final Variables$Subscription$OfferChangeByDelivery _instance;

  final TRes Function(Variables$Subscription$OfferChangeByDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? deliveryId = _undefined}) => _then(
    Variables$Subscription$OfferChangeByDelivery._({
      ..._instance._$data,
      if (deliveryId != _undefined && deliveryId != null)
        'deliveryId': (deliveryId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Subscription$OfferChangeByDelivery<TRes>
    implements CopyWith$Variables$Subscription$OfferChangeByDelivery<TRes> {
  _CopyWithStubImpl$Variables$Subscription$OfferChangeByDelivery(this._res);

  TRes _res;

  call({String? deliveryId}) => _res;
}

class Subscription$OfferChangeByDelivery {
  Subscription$OfferChangeByDelivery({required this.offerChangeByDelivery});

  factory Subscription$OfferChangeByDelivery.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$offerChangeByDelivery = json['offerChangeByDelivery'];
    return Subscription$OfferChangeByDelivery(
      offerChangeByDelivery:
          Subscription$OfferChangeByDelivery$offerChangeByDelivery.fromJson(
            (l$offerChangeByDelivery as Map<String, dynamic>),
          ),
    );
  }

  final Subscription$OfferChangeByDelivery$offerChangeByDelivery
  offerChangeByDelivery;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$offerChangeByDelivery = offerChangeByDelivery;
    _resultData['offerChangeByDelivery'] = l$offerChangeByDelivery.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$offerChangeByDelivery = offerChangeByDelivery;
    return Object.hashAll([l$offerChangeByDelivery]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$OfferChangeByDelivery ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$offerChangeByDelivery = offerChangeByDelivery;
    final lOther$offerChangeByDelivery = other.offerChangeByDelivery;
    if (l$offerChangeByDelivery != lOther$offerChangeByDelivery) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$OfferChangeByDelivery
    on Subscription$OfferChangeByDelivery {
  CopyWith$Subscription$OfferChangeByDelivery<
    Subscription$OfferChangeByDelivery
  >
  get copyWith => CopyWith$Subscription$OfferChangeByDelivery(this, (i) => i);
}

abstract class CopyWith$Subscription$OfferChangeByDelivery<TRes> {
  factory CopyWith$Subscription$OfferChangeByDelivery(
    Subscription$OfferChangeByDelivery instance,
    TRes Function(Subscription$OfferChangeByDelivery) then,
  ) = _CopyWithImpl$Subscription$OfferChangeByDelivery;

  factory CopyWith$Subscription$OfferChangeByDelivery.stub(TRes res) =
      _CopyWithStubImpl$Subscription$OfferChangeByDelivery;

  TRes call({
    Subscription$OfferChangeByDelivery$offerChangeByDelivery?
    offerChangeByDelivery,
  });
  CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery<TRes>
  get offerChangeByDelivery;
}

class _CopyWithImpl$Subscription$OfferChangeByDelivery<TRes>
    implements CopyWith$Subscription$OfferChangeByDelivery<TRes> {
  _CopyWithImpl$Subscription$OfferChangeByDelivery(this._instance, this._then);

  final Subscription$OfferChangeByDelivery _instance;

  final TRes Function(Subscription$OfferChangeByDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? offerChangeByDelivery = _undefined}) => _then(
    Subscription$OfferChangeByDelivery(
      offerChangeByDelivery:
          offerChangeByDelivery == _undefined || offerChangeByDelivery == null
          ? _instance.offerChangeByDelivery
          : (offerChangeByDelivery
                as Subscription$OfferChangeByDelivery$offerChangeByDelivery),
    ),
  );

  CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery<TRes>
  get offerChangeByDelivery {
    final local$offerChangeByDelivery = _instance.offerChangeByDelivery;
    return CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery(
      local$offerChangeByDelivery,
      (e) => call(offerChangeByDelivery: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$OfferChangeByDelivery<TRes>
    implements CopyWith$Subscription$OfferChangeByDelivery<TRes> {
  _CopyWithStubImpl$Subscription$OfferChangeByDelivery(this._res);

  TRes _res;

  call({
    Subscription$OfferChangeByDelivery$offerChangeByDelivery?
    offerChangeByDelivery,
  }) => _res;

  CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery<TRes>
  get offerChangeByDelivery =>
      CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery.stub(
        _res,
      );
}

const documentNodeSubscriptionOfferChangeByDelivery = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.subscription,
      name: NameNode(value: 'OfferChangeByDelivery'),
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
            name: NameNode(value: 'offerChangeByDelivery'),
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
                  name: NameNode(value: 'action'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'offer'),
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
      ),
    ),
  ],
);
Subscription$OfferChangeByDelivery _parserFn$Subscription$OfferChangeByDelivery(
  Map<String, dynamic> data,
) => Subscription$OfferChangeByDelivery.fromJson(data);

class Options$Subscription$OfferChangeByDelivery
    extends graphql.SubscriptionOptions<Subscription$OfferChangeByDelivery> {
  Options$Subscription$OfferChangeByDelivery({
    String? operationName,
    required Variables$Subscription$OfferChangeByDelivery variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$OfferChangeByDelivery? typedOptimisticResult,
    graphql.Context? context,
  }) : super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeSubscriptionOfferChangeByDelivery,
         parserFn: _parserFn$Subscription$OfferChangeByDelivery,
       );
}

class WatchOptions$Subscription$OfferChangeByDelivery
    extends graphql.WatchQueryOptions<Subscription$OfferChangeByDelivery> {
  WatchOptions$Subscription$OfferChangeByDelivery({
    String? operationName,
    required Variables$Subscription$OfferChangeByDelivery variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$OfferChangeByDelivery? typedOptimisticResult,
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
         document: documentNodeSubscriptionOfferChangeByDelivery,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Subscription$OfferChangeByDelivery,
       );
}

class FetchMoreOptions$Subscription$OfferChangeByDelivery
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Subscription$OfferChangeByDelivery({
    required graphql.UpdateQuery updateQuery,
    required Variables$Subscription$OfferChangeByDelivery variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeSubscriptionOfferChangeByDelivery,
       );
}

extension ClientExtension$Subscription$OfferChangeByDelivery
    on graphql.GraphQLClient {
  Stream<graphql.QueryResult<Subscription$OfferChangeByDelivery>>
  subscribe$OfferChangeByDelivery(
    Options$Subscription$OfferChangeByDelivery options,
  ) => this.subscribe(options);

  graphql.ObservableQuery<Subscription$OfferChangeByDelivery>
  watchSubscription$OfferChangeByDelivery(
    WatchOptions$Subscription$OfferChangeByDelivery options,
  ) => this.watchQuery(options);
}

graphql.QueryResult<Subscription$OfferChangeByDelivery>
useSubscription$OfferChangeByDelivery(
  Options$Subscription$OfferChangeByDelivery options,
) => graphql_flutter.useSubscription(options);

class Subscription$OfferChangeByDelivery$Widget
    extends graphql_flutter.Subscription<Subscription$OfferChangeByDelivery> {
  Subscription$OfferChangeByDelivery$Widget({
    widgets.Key? key,
    required Options$Subscription$OfferChangeByDelivery options,
    required graphql_flutter.SubscriptionBuilder<
      Subscription$OfferChangeByDelivery
    >
    builder,
    graphql_flutter.OnSubscriptionResult<Subscription$OfferChangeByDelivery>?
    onSubscriptionResult,
  }) : super(
         key: key,
         options: options,
         builder: builder,
         onSubscriptionResult: onSubscriptionResult,
       );
}

class Subscription$OfferChangeByDelivery$offerChangeByDelivery {
  Subscription$OfferChangeByDelivery$offerChangeByDelivery({
    required this.action,
    required this.offer,
    this.$__typename = 'OfferSubOutput',
  });

  factory Subscription$OfferChangeByDelivery$offerChangeByDelivery.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$action = json['action'];
    final l$offer = json['offer'];
    final l$$__typename = json['__typename'];
    return Subscription$OfferChangeByDelivery$offerChangeByDelivery(
      action: fromJson$Enum$OfferActions((l$action as String)),
      offer:
          Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer.fromJson(
            (l$offer as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Enum$OfferActions action;

  final Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer offer;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$action = action;
    _resultData['action'] = toJson$Enum$OfferActions(l$action);
    final l$offer = offer;
    _resultData['offer'] = l$offer.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$action = action;
    final l$offer = offer;
    final l$$__typename = $__typename;
    return Object.hashAll([l$action, l$offer, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$OfferChangeByDelivery$offerChangeByDelivery ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$action = action;
    final lOther$action = other.action;
    if (l$action != lOther$action) {
      return false;
    }
    final l$offer = offer;
    final lOther$offer = other.offer;
    if (l$offer != lOther$offer) {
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

extension UtilityExtension$Subscription$OfferChangeByDelivery$offerChangeByDelivery
    on Subscription$OfferChangeByDelivery$offerChangeByDelivery {
  CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery<
    Subscription$OfferChangeByDelivery$offerChangeByDelivery
  >
  get copyWith =>
      CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery<
  TRes
> {
  factory CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery(
    Subscription$OfferChangeByDelivery$offerChangeByDelivery instance,
    TRes Function(Subscription$OfferChangeByDelivery$offerChangeByDelivery)
    then,
  ) = _CopyWithImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery;

  factory CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery;

  TRes call({
    Enum$OfferActions? action,
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer? offer,
    String? $__typename,
  });
  CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer<TRes>
  get offer;
}

class _CopyWithImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery<
  TRes
>
    implements
        CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery<
          TRes
        > {
  _CopyWithImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery(
    this._instance,
    this._then,
  );

  final Subscription$OfferChangeByDelivery$offerChangeByDelivery _instance;

  final TRes Function(Subscription$OfferChangeByDelivery$offerChangeByDelivery)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? action = _undefined,
    Object? offer = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$OfferChangeByDelivery$offerChangeByDelivery(
      action: action == _undefined || action == null
          ? _instance.action
          : (action as Enum$OfferActions),
      offer: offer == _undefined || offer == null
          ? _instance.offer
          : (offer
                as Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer<TRes>
  get offer {
    final local$offer = _instance.offer;
    return CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer(
      local$offer,
      (e) => call(offer: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery<
  TRes
>
    implements
        CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery<
          TRes
        > {
  _CopyWithStubImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery(
    this._res,
  );

  TRes _res;

  call({
    Enum$OfferActions? action,
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer? offer,
    String? $__typename,
  }) => _res;

  CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer<TRes>
  get offer =>
      CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer.stub(
        _res,
      );
}

class Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer {
  Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer({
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

  factory Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer.fromJson(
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
    return Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer(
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
                Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      partner:
          Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner.fromJson(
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
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations
  >
  negotiations;

  final Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner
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
    if (other
            is! Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer ||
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

extension UtilityExtension$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer
    on Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer {
  CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer<
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer
  >
  get copyWith =>
      CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer<
  TRes
> {
  factory CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer(
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer instance,
    TRes Function(
      Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer,
    )
    then,
  ) = _CopyWithImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer;

  factory CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer;

  TRes call({
    String? id,
    String? amount,
    String? createdAt,
    String? updatedAt,
    Enum$OfferStatus? userStatus,
    Enum$OfferStatus? partnerStatus,
    String? offeredAt,
    List<
      Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations
    >?
    negotiations,
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner?
    partner,
    String? $__typename,
  });
  TRes negotiations(
    Iterable<
      Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations
    >
    Function(
      Iterable<
        CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations<
          Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations
        >
      >,
    )
    _fn,
  );
  CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner<
    TRes
  >
  get partner;
}

class _CopyWithImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer<
  TRes
>
    implements
        CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer<
          TRes
        > {
  _CopyWithImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer(
    this._instance,
    this._then,
  );

  final Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer
  _instance;

  final TRes Function(
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer,
  )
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
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer(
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
                  Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations
                >),
      partner: partner == _undefined || partner == null
          ? _instance.partner
          : (partner
                as Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes negotiations(
    Iterable<
      Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations
    >
    Function(
      Iterable<
        CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations<
          Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations
        >
      >,
    )
    _fn,
  ) => call(
    negotiations: _fn(
      _instance.negotiations.map(
        (e) =>
            CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );

  CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner<
    TRes
  >
  get partner {
    final local$partner = _instance.partner;
    return CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner(
      local$partner,
      (e) => call(partner: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer<
  TRes
>
    implements
        CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer<
          TRes
        > {
  _CopyWithStubImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer(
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
      Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations
    >?
    negotiations,
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner?
    partner,
    String? $__typename,
  }) => _res;

  negotiations(_fn) => _res;

  CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner<
    TRes
  >
  get partner =>
      CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner.stub(
        _res,
      );
}

class Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations {
  Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations({
    required this.amount,
    required this.role,
    required this.timestamp,
    this.$__typename = 'Negotiation',
  });

  factory Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$amount = json['amount'];
    final l$role = json['role'];
    final l$timestamp = json['timestamp'];
    final l$$__typename = json['__typename'];
    return Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations(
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
            is! Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations ||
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

extension UtilityExtension$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations
    on Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations {
  CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations<
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations
  >
  get copyWith =>
      CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations<
  TRes
> {
  factory CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations(
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations
    instance,
    TRes Function(
      Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations,
    )
    then,
  ) = _CopyWithImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations;

  factory CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations;

  TRes call({
    String? amount,
    Enum$UserRoles? role,
    String? timestamp,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations<
  TRes
>
    implements
        CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations<
          TRes
        > {
  _CopyWithImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations(
    this._instance,
    this._then,
  );

  final Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations
  _instance;

  final TRes Function(
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? role = _undefined,
    Object? timestamp = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations(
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

class _CopyWithStubImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations<
  TRes
>
    implements
        CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations<
          TRes
        > {
  _CopyWithStubImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$negotiations(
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

class Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner {
  Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.$__typename = 'User',
  });

  factory Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$$__typename = json['__typename'];
    return Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner(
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
            is! Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner ||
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

extension UtilityExtension$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner
    on Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner {
  CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner<
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner
  >
  get copyWith =>
      CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner<
  TRes
> {
  factory CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner(
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner
    instance,
    TRes Function(
      Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner,
    )
    then,
  ) = _CopyWithImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner;

  factory CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner;

  TRes call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner<
  TRes
>
    implements
        CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner<
          TRes
        > {
  _CopyWithImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner(
    this._instance,
    this._then,
  );

  final Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner
  _instance;

  final TRes Function(
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner,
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
    Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner(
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

class _CopyWithStubImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner<
  TRes
>
    implements
        CopyWith$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner<
          TRes
        > {
  _CopyWithStubImpl$Subscription$OfferChangeByDelivery$offerChangeByDelivery$offer$partner(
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

class Variables$Subscription$OfferChangeById {
  factory Variables$Subscription$OfferChangeById({required String offerId}) =>
      Variables$Subscription$OfferChangeById._({r'offerId': offerId});

  Variables$Subscription$OfferChangeById._(this._$data);

  factory Variables$Subscription$OfferChangeById.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$offerId = data['offerId'];
    result$data['offerId'] = (l$offerId as String);
    return Variables$Subscription$OfferChangeById._(result$data);
  }

  Map<String, dynamic> _$data;

  String get offerId => (_$data['offerId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$offerId = offerId;
    result$data['offerId'] = l$offerId;
    return result$data;
  }

  CopyWith$Variables$Subscription$OfferChangeById<
    Variables$Subscription$OfferChangeById
  >
  get copyWith =>
      CopyWith$Variables$Subscription$OfferChangeById(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Subscription$OfferChangeById ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$offerId = offerId;
    final lOther$offerId = other.offerId;
    if (l$offerId != lOther$offerId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$offerId = offerId;
    return Object.hashAll([l$offerId]);
  }
}

abstract class CopyWith$Variables$Subscription$OfferChangeById<TRes> {
  factory CopyWith$Variables$Subscription$OfferChangeById(
    Variables$Subscription$OfferChangeById instance,
    TRes Function(Variables$Subscription$OfferChangeById) then,
  ) = _CopyWithImpl$Variables$Subscription$OfferChangeById;

  factory CopyWith$Variables$Subscription$OfferChangeById.stub(TRes res) =
      _CopyWithStubImpl$Variables$Subscription$OfferChangeById;

  TRes call({String? offerId});
}

class _CopyWithImpl$Variables$Subscription$OfferChangeById<TRes>
    implements CopyWith$Variables$Subscription$OfferChangeById<TRes> {
  _CopyWithImpl$Variables$Subscription$OfferChangeById(
    this._instance,
    this._then,
  );

  final Variables$Subscription$OfferChangeById _instance;

  final TRes Function(Variables$Subscription$OfferChangeById) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? offerId = _undefined}) => _then(
    Variables$Subscription$OfferChangeById._({
      ..._instance._$data,
      if (offerId != _undefined && offerId != null)
        'offerId': (offerId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Subscription$OfferChangeById<TRes>
    implements CopyWith$Variables$Subscription$OfferChangeById<TRes> {
  _CopyWithStubImpl$Variables$Subscription$OfferChangeById(this._res);

  TRes _res;

  call({String? offerId}) => _res;
}

class Subscription$OfferChangeById {
  Subscription$OfferChangeById({required this.offerChangeById});

  factory Subscription$OfferChangeById.fromJson(Map<String, dynamic> json) {
    final l$offerChangeById = json['offerChangeById'];
    return Subscription$OfferChangeById(
      offerChangeById: Subscription$OfferChangeById$offerChangeById.fromJson(
        (l$offerChangeById as Map<String, dynamic>),
      ),
    );
  }

  final Subscription$OfferChangeById$offerChangeById offerChangeById;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$offerChangeById = offerChangeById;
    _resultData['offerChangeById'] = l$offerChangeById.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$offerChangeById = offerChangeById;
    return Object.hashAll([l$offerChangeById]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$OfferChangeById ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$offerChangeById = offerChangeById;
    final lOther$offerChangeById = other.offerChangeById;
    if (l$offerChangeById != lOther$offerChangeById) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$OfferChangeById
    on Subscription$OfferChangeById {
  CopyWith$Subscription$OfferChangeById<Subscription$OfferChangeById>
  get copyWith => CopyWith$Subscription$OfferChangeById(this, (i) => i);
}

abstract class CopyWith$Subscription$OfferChangeById<TRes> {
  factory CopyWith$Subscription$OfferChangeById(
    Subscription$OfferChangeById instance,
    TRes Function(Subscription$OfferChangeById) then,
  ) = _CopyWithImpl$Subscription$OfferChangeById;

  factory CopyWith$Subscription$OfferChangeById.stub(TRes res) =
      _CopyWithStubImpl$Subscription$OfferChangeById;

  TRes call({Subscription$OfferChangeById$offerChangeById? offerChangeById});
  CopyWith$Subscription$OfferChangeById$offerChangeById<TRes>
  get offerChangeById;
}

class _CopyWithImpl$Subscription$OfferChangeById<TRes>
    implements CopyWith$Subscription$OfferChangeById<TRes> {
  _CopyWithImpl$Subscription$OfferChangeById(this._instance, this._then);

  final Subscription$OfferChangeById _instance;

  final TRes Function(Subscription$OfferChangeById) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? offerChangeById = _undefined}) => _then(
    Subscription$OfferChangeById(
      offerChangeById: offerChangeById == _undefined || offerChangeById == null
          ? _instance.offerChangeById
          : (offerChangeById as Subscription$OfferChangeById$offerChangeById),
    ),
  );

  CopyWith$Subscription$OfferChangeById$offerChangeById<TRes>
  get offerChangeById {
    final local$offerChangeById = _instance.offerChangeById;
    return CopyWith$Subscription$OfferChangeById$offerChangeById(
      local$offerChangeById,
      (e) => call(offerChangeById: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$OfferChangeById<TRes>
    implements CopyWith$Subscription$OfferChangeById<TRes> {
  _CopyWithStubImpl$Subscription$OfferChangeById(this._res);

  TRes _res;

  call({Subscription$OfferChangeById$offerChangeById? offerChangeById}) => _res;

  CopyWith$Subscription$OfferChangeById$offerChangeById<TRes>
  get offerChangeById =>
      CopyWith$Subscription$OfferChangeById$offerChangeById.stub(_res);
}

const documentNodeSubscriptionOfferChangeById = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.subscription,
      name: NameNode(value: 'OfferChangeById'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'offerId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'offerChangeById'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'offerId'),
                value: VariableNode(name: NameNode(value: 'offerId')),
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
        ],
      ),
    ),
  ],
);
Subscription$OfferChangeById _parserFn$Subscription$OfferChangeById(
  Map<String, dynamic> data,
) => Subscription$OfferChangeById.fromJson(data);

class Options$Subscription$OfferChangeById
    extends graphql.SubscriptionOptions<Subscription$OfferChangeById> {
  Options$Subscription$OfferChangeById({
    String? operationName,
    required Variables$Subscription$OfferChangeById variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$OfferChangeById? typedOptimisticResult,
    graphql.Context? context,
  }) : super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeSubscriptionOfferChangeById,
         parserFn: _parserFn$Subscription$OfferChangeById,
       );
}

class WatchOptions$Subscription$OfferChangeById
    extends graphql.WatchQueryOptions<Subscription$OfferChangeById> {
  WatchOptions$Subscription$OfferChangeById({
    String? operationName,
    required Variables$Subscription$OfferChangeById variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$OfferChangeById? typedOptimisticResult,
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
         document: documentNodeSubscriptionOfferChangeById,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Subscription$OfferChangeById,
       );
}

class FetchMoreOptions$Subscription$OfferChangeById
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Subscription$OfferChangeById({
    required graphql.UpdateQuery updateQuery,
    required Variables$Subscription$OfferChangeById variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeSubscriptionOfferChangeById,
       );
}

extension ClientExtension$Subscription$OfferChangeById
    on graphql.GraphQLClient {
  Stream<graphql.QueryResult<Subscription$OfferChangeById>>
  subscribe$OfferChangeById(Options$Subscription$OfferChangeById options) =>
      this.subscribe(options);

  graphql.ObservableQuery<Subscription$OfferChangeById>
  watchSubscription$OfferChangeById(
    WatchOptions$Subscription$OfferChangeById options,
  ) => this.watchQuery(options);
}

graphql.QueryResult<Subscription$OfferChangeById>
useSubscription$OfferChangeById(Options$Subscription$OfferChangeById options) =>
    graphql_flutter.useSubscription(options);

class Subscription$OfferChangeById$Widget
    extends graphql_flutter.Subscription<Subscription$OfferChangeById> {
  Subscription$OfferChangeById$Widget({
    widgets.Key? key,
    required Options$Subscription$OfferChangeById options,
    required graphql_flutter.SubscriptionBuilder<Subscription$OfferChangeById>
    builder,
    graphql_flutter.OnSubscriptionResult<Subscription$OfferChangeById>?
    onSubscriptionResult,
  }) : super(
         key: key,
         options: options,
         builder: builder,
         onSubscriptionResult: onSubscriptionResult,
       );
}

class Subscription$OfferChangeById$offerChangeById {
  Subscription$OfferChangeById$offerChangeById({
    required this.id,
    required this.amount,
    required this.createdAt,
    required this.updatedAt,
    required this.userStatus,
    required this.partnerStatus,
    required this.negotiations,
    required this.partner,
    this.$__typename = 'Offer',
  });

  factory Subscription$OfferChangeById$offerChangeById.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$amount = json['amount'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$userStatus = json['userStatus'];
    final l$partnerStatus = json['partnerStatus'];
    final l$negotiations = json['negotiations'];
    final l$partner = json['partner'];
    final l$$__typename = json['__typename'];
    return Subscription$OfferChangeById$offerChangeById(
      id: (l$id as String),
      amount: (l$amount as String),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      userStatus: fromJson$Enum$OfferStatus((l$userStatus as String)),
      partnerStatus: fromJson$Enum$OfferStatus((l$partnerStatus as String)),
      negotiations: (l$negotiations as List<dynamic>)
          .map(
            (e) =>
                Subscription$OfferChangeById$offerChangeById$negotiations.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      partner: Subscription$OfferChangeById$offerChangeById$partner.fromJson(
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

  final List<Subscription$OfferChangeById$offerChangeById$negotiations>
  negotiations;

  final Subscription$OfferChangeById$offerChangeById$partner partner;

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
    if (other is! Subscription$OfferChangeById$offerChangeById ||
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

extension UtilityExtension$Subscription$OfferChangeById$offerChangeById
    on Subscription$OfferChangeById$offerChangeById {
  CopyWith$Subscription$OfferChangeById$offerChangeById<
    Subscription$OfferChangeById$offerChangeById
  >
  get copyWith =>
      CopyWith$Subscription$OfferChangeById$offerChangeById(this, (i) => i);
}

abstract class CopyWith$Subscription$OfferChangeById$offerChangeById<TRes> {
  factory CopyWith$Subscription$OfferChangeById$offerChangeById(
    Subscription$OfferChangeById$offerChangeById instance,
    TRes Function(Subscription$OfferChangeById$offerChangeById) then,
  ) = _CopyWithImpl$Subscription$OfferChangeById$offerChangeById;

  factory CopyWith$Subscription$OfferChangeById$offerChangeById.stub(TRes res) =
      _CopyWithStubImpl$Subscription$OfferChangeById$offerChangeById;

  TRes call({
    String? id,
    String? amount,
    String? createdAt,
    String? updatedAt,
    Enum$OfferStatus? userStatus,
    Enum$OfferStatus? partnerStatus,
    List<Subscription$OfferChangeById$offerChangeById$negotiations>?
    negotiations,
    Subscription$OfferChangeById$offerChangeById$partner? partner,
    String? $__typename,
  });
  TRes negotiations(
    Iterable<Subscription$OfferChangeById$offerChangeById$negotiations>
    Function(
      Iterable<
        CopyWith$Subscription$OfferChangeById$offerChangeById$negotiations<
          Subscription$OfferChangeById$offerChangeById$negotiations
        >
      >,
    )
    _fn,
  );
  CopyWith$Subscription$OfferChangeById$offerChangeById$partner<TRes>
  get partner;
}

class _CopyWithImpl$Subscription$OfferChangeById$offerChangeById<TRes>
    implements CopyWith$Subscription$OfferChangeById$offerChangeById<TRes> {
  _CopyWithImpl$Subscription$OfferChangeById$offerChangeById(
    this._instance,
    this._then,
  );

  final Subscription$OfferChangeById$offerChangeById _instance;

  final TRes Function(Subscription$OfferChangeById$offerChangeById) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? amount = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? userStatus = _undefined,
    Object? partnerStatus = _undefined,
    Object? negotiations = _undefined,
    Object? partner = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$OfferChangeById$offerChangeById(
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
      negotiations: negotiations == _undefined || negotiations == null
          ? _instance.negotiations
          : (negotiations
                as List<
                  Subscription$OfferChangeById$offerChangeById$negotiations
                >),
      partner: partner == _undefined || partner == null
          ? _instance.partner
          : (partner as Subscription$OfferChangeById$offerChangeById$partner),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes negotiations(
    Iterable<Subscription$OfferChangeById$offerChangeById$negotiations>
    Function(
      Iterable<
        CopyWith$Subscription$OfferChangeById$offerChangeById$negotiations<
          Subscription$OfferChangeById$offerChangeById$negotiations
        >
      >,
    )
    _fn,
  ) => call(
    negotiations: _fn(
      _instance.negotiations.map(
        (e) =>
            CopyWith$Subscription$OfferChangeById$offerChangeById$negotiations(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );

  CopyWith$Subscription$OfferChangeById$offerChangeById$partner<TRes>
  get partner {
    final local$partner = _instance.partner;
    return CopyWith$Subscription$OfferChangeById$offerChangeById$partner(
      local$partner,
      (e) => call(partner: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$OfferChangeById$offerChangeById<TRes>
    implements CopyWith$Subscription$OfferChangeById$offerChangeById<TRes> {
  _CopyWithStubImpl$Subscription$OfferChangeById$offerChangeById(this._res);

  TRes _res;

  call({
    String? id,
    String? amount,
    String? createdAt,
    String? updatedAt,
    Enum$OfferStatus? userStatus,
    Enum$OfferStatus? partnerStatus,
    List<Subscription$OfferChangeById$offerChangeById$negotiations>?
    negotiations,
    Subscription$OfferChangeById$offerChangeById$partner? partner,
    String? $__typename,
  }) => _res;

  negotiations(_fn) => _res;

  CopyWith$Subscription$OfferChangeById$offerChangeById$partner<TRes>
  get partner =>
      CopyWith$Subscription$OfferChangeById$offerChangeById$partner.stub(_res);
}

class Subscription$OfferChangeById$offerChangeById$negotiations {
  Subscription$OfferChangeById$offerChangeById$negotiations({
    required this.amount,
    required this.role,
    required this.timestamp,
    this.$__typename = 'Negotiation',
  });

  factory Subscription$OfferChangeById$offerChangeById$negotiations.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$amount = json['amount'];
    final l$role = json['role'];
    final l$timestamp = json['timestamp'];
    final l$$__typename = json['__typename'];
    return Subscription$OfferChangeById$offerChangeById$negotiations(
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
    if (other is! Subscription$OfferChangeById$offerChangeById$negotiations ||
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

extension UtilityExtension$Subscription$OfferChangeById$offerChangeById$negotiations
    on Subscription$OfferChangeById$offerChangeById$negotiations {
  CopyWith$Subscription$OfferChangeById$offerChangeById$negotiations<
    Subscription$OfferChangeById$offerChangeById$negotiations
  >
  get copyWith =>
      CopyWith$Subscription$OfferChangeById$offerChangeById$negotiations(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$OfferChangeById$offerChangeById$negotiations<
  TRes
> {
  factory CopyWith$Subscription$OfferChangeById$offerChangeById$negotiations(
    Subscription$OfferChangeById$offerChangeById$negotiations instance,
    TRes Function(Subscription$OfferChangeById$offerChangeById$negotiations)
    then,
  ) = _CopyWithImpl$Subscription$OfferChangeById$offerChangeById$negotiations;

  factory CopyWith$Subscription$OfferChangeById$offerChangeById$negotiations.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$OfferChangeById$offerChangeById$negotiations;

  TRes call({
    String? amount,
    Enum$UserRoles? role,
    String? timestamp,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$OfferChangeById$offerChangeById$negotiations<
  TRes
>
    implements
        CopyWith$Subscription$OfferChangeById$offerChangeById$negotiations<
          TRes
        > {
  _CopyWithImpl$Subscription$OfferChangeById$offerChangeById$negotiations(
    this._instance,
    this._then,
  );

  final Subscription$OfferChangeById$offerChangeById$negotiations _instance;

  final TRes Function(Subscription$OfferChangeById$offerChangeById$negotiations)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? role = _undefined,
    Object? timestamp = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$OfferChangeById$offerChangeById$negotiations(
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

class _CopyWithStubImpl$Subscription$OfferChangeById$offerChangeById$negotiations<
  TRes
>
    implements
        CopyWith$Subscription$OfferChangeById$offerChangeById$negotiations<
          TRes
        > {
  _CopyWithStubImpl$Subscription$OfferChangeById$offerChangeById$negotiations(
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

class Subscription$OfferChangeById$offerChangeById$partner {
  Subscription$OfferChangeById$offerChangeById$partner({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.$__typename = 'User',
  });

  factory Subscription$OfferChangeById$offerChangeById$partner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$$__typename = json['__typename'];
    return Subscription$OfferChangeById$offerChangeById$partner(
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
    if (other is! Subscription$OfferChangeById$offerChangeById$partner ||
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

extension UtilityExtension$Subscription$OfferChangeById$offerChangeById$partner
    on Subscription$OfferChangeById$offerChangeById$partner {
  CopyWith$Subscription$OfferChangeById$offerChangeById$partner<
    Subscription$OfferChangeById$offerChangeById$partner
  >
  get copyWith => CopyWith$Subscription$OfferChangeById$offerChangeById$partner(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Subscription$OfferChangeById$offerChangeById$partner<
  TRes
> {
  factory CopyWith$Subscription$OfferChangeById$offerChangeById$partner(
    Subscription$OfferChangeById$offerChangeById$partner instance,
    TRes Function(Subscription$OfferChangeById$offerChangeById$partner) then,
  ) = _CopyWithImpl$Subscription$OfferChangeById$offerChangeById$partner;

  factory CopyWith$Subscription$OfferChangeById$offerChangeById$partner.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$OfferChangeById$offerChangeById$partner;

  TRes call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$OfferChangeById$offerChangeById$partner<TRes>
    implements
        CopyWith$Subscription$OfferChangeById$offerChangeById$partner<TRes> {
  _CopyWithImpl$Subscription$OfferChangeById$offerChangeById$partner(
    this._instance,
    this._then,
  );

  final Subscription$OfferChangeById$offerChangeById$partner _instance;

  final TRes Function(Subscription$OfferChangeById$offerChangeById$partner)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$OfferChangeById$offerChangeById$partner(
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

class _CopyWithStubImpl$Subscription$OfferChangeById$offerChangeById$partner<
  TRes
>
    implements
        CopyWith$Subscription$OfferChangeById$offerChangeById$partner<TRes> {
  _CopyWithStubImpl$Subscription$OfferChangeById$offerChangeById$partner(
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
