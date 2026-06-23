import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Subscription$DeliveryChange {
  Subscription$DeliveryChange({required this.deliveryChange});

  factory Subscription$DeliveryChange.fromJson(Map<String, dynamic> json) {
    final l$deliveryChange = json['deliveryChange'];
    return Subscription$DeliveryChange(
      deliveryChange: Subscription$DeliveryChange$deliveryChange.fromJson(
        (l$deliveryChange as Map<String, dynamic>),
      ),
    );
  }

  final Subscription$DeliveryChange$deliveryChange deliveryChange;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$deliveryChange = deliveryChange;
    _resultData['deliveryChange'] = l$deliveryChange.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$deliveryChange = deliveryChange;
    return Object.hashAll([l$deliveryChange]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChange ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$deliveryChange = deliveryChange;
    final lOther$deliveryChange = other.deliveryChange;
    if (l$deliveryChange != lOther$deliveryChange) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$DeliveryChange
    on Subscription$DeliveryChange {
  CopyWith$Subscription$DeliveryChange<Subscription$DeliveryChange>
  get copyWith => CopyWith$Subscription$DeliveryChange(this, (i) => i);
}

abstract class CopyWith$Subscription$DeliveryChange<TRes> {
  factory CopyWith$Subscription$DeliveryChange(
    Subscription$DeliveryChange instance,
    TRes Function(Subscription$DeliveryChange) then,
  ) = _CopyWithImpl$Subscription$DeliveryChange;

  factory CopyWith$Subscription$DeliveryChange.stub(TRes res) =
      _CopyWithStubImpl$Subscription$DeliveryChange;

  TRes call({Subscription$DeliveryChange$deliveryChange? deliveryChange});
  CopyWith$Subscription$DeliveryChange$deliveryChange<TRes> get deliveryChange;
}

class _CopyWithImpl$Subscription$DeliveryChange<TRes>
    implements CopyWith$Subscription$DeliveryChange<TRes> {
  _CopyWithImpl$Subscription$DeliveryChange(this._instance, this._then);

  final Subscription$DeliveryChange _instance;

  final TRes Function(Subscription$DeliveryChange) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? deliveryChange = _undefined}) => _then(
    Subscription$DeliveryChange(
      deliveryChange: deliveryChange == _undefined || deliveryChange == null
          ? _instance.deliveryChange
          : (deliveryChange as Subscription$DeliveryChange$deliveryChange),
    ),
  );

  CopyWith$Subscription$DeliveryChange$deliveryChange<TRes> get deliveryChange {
    final local$deliveryChange = _instance.deliveryChange;
    return CopyWith$Subscription$DeliveryChange$deliveryChange(
      local$deliveryChange,
      (e) => call(deliveryChange: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$DeliveryChange<TRes>
    implements CopyWith$Subscription$DeliveryChange<TRes> {
  _CopyWithStubImpl$Subscription$DeliveryChange(this._res);

  TRes _res;

  call({Subscription$DeliveryChange$deliveryChange? deliveryChange}) => _res;

  CopyWith$Subscription$DeliveryChange$deliveryChange<TRes>
  get deliveryChange =>
      CopyWith$Subscription$DeliveryChange$deliveryChange.stub(_res);
}

const documentNodeSubscriptionDeliveryChange = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.subscription,
      name: NameNode(value: 'DeliveryChange'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'deliveryChange'),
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
                  name: NameNode(value: 'delivery'),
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
                        name: NameNode(value: 'type'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'status'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'deliveryId'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'estimatedTime'),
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
                        name: NameNode(value: 'pickUp'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'address'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'coordinates'),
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
                        name: NameNode(value: 'dropOff'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'address'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'coordinates'),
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
                        name: NameNode(value: 'recipient'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'name'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'phoneNumber'),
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
                        name: NameNode(value: 'packages'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'name'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'quantity'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'recieptUrl'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'instruction'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'estimatedWeight'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'dimension'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'condition'),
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
                        name: NameNode(value: 'stops'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'instruction'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'items'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'name'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'quantity'),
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
                              name: NameNode(value: 'location'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'address'),
                                    alias: null,
                                    arguments: [],
                                    directives: [],
                                    selectionSet: null,
                                  ),
                                  FieldNode(
                                    name: NameNode(value: 'coordinates'),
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
                        name: NameNode(value: 'user'),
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
                              name: NameNode(value: 'email'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'phoneNumber'),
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
Subscription$DeliveryChange _parserFn$Subscription$DeliveryChange(
  Map<String, dynamic> data,
) => Subscription$DeliveryChange.fromJson(data);

class Options$Subscription$DeliveryChange
    extends graphql.SubscriptionOptions<Subscription$DeliveryChange> {
  Options$Subscription$DeliveryChange({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$DeliveryChange? typedOptimisticResult,
    graphql.Context? context,
  }) : super(
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeSubscriptionDeliveryChange,
         parserFn: _parserFn$Subscription$DeliveryChange,
       );
}

class WatchOptions$Subscription$DeliveryChange
    extends graphql.WatchQueryOptions<Subscription$DeliveryChange> {
  WatchOptions$Subscription$DeliveryChange({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$DeliveryChange? typedOptimisticResult,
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
         document: documentNodeSubscriptionDeliveryChange,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Subscription$DeliveryChange,
       );
}

class FetchMoreOptions$Subscription$DeliveryChange
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Subscription$DeliveryChange({
    required graphql.UpdateQuery updateQuery,
  }) : super(
         updateQuery: updateQuery,
         document: documentNodeSubscriptionDeliveryChange,
       );
}

extension ClientExtension$Subscription$DeliveryChange on graphql.GraphQLClient {
  Stream<graphql.QueryResult<Subscription$DeliveryChange>>
  subscribe$DeliveryChange([Options$Subscription$DeliveryChange? options]) =>
      this.subscribe(options ?? Options$Subscription$DeliveryChange());

  graphql.ObservableQuery<Subscription$DeliveryChange>
  watchSubscription$DeliveryChange([
    WatchOptions$Subscription$DeliveryChange? options,
  ]) => this.watchQuery(options ?? WatchOptions$Subscription$DeliveryChange());
}

graphql.QueryResult<Subscription$DeliveryChange> useSubscription$DeliveryChange(
  Options$Subscription$DeliveryChange options,
) => graphql_flutter.useSubscription(options);

class Subscription$DeliveryChange$Widget
    extends graphql_flutter.Subscription<Subscription$DeliveryChange> {
  Subscription$DeliveryChange$Widget({
    widgets.Key? key,
    Options$Subscription$DeliveryChange? options,
    required graphql_flutter.SubscriptionBuilder<Subscription$DeliveryChange>
    builder,
    graphql_flutter.OnSubscriptionResult<Subscription$DeliveryChange>?
    onSubscriptionResult,
  }) : super(
         key: key,
         options: options ?? Options$Subscription$DeliveryChange(),
         builder: builder,
         onSubscriptionResult: onSubscriptionResult,
       );
}

class Subscription$DeliveryChange$deliveryChange {
  Subscription$DeliveryChange$deliveryChange({
    required this.action,
    required this.delivery,
    this.$__typename = 'DeliverySubOutput',
  });

  factory Subscription$DeliveryChange$deliveryChange.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$action = json['action'];
    final l$delivery = json['delivery'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChange$deliveryChange(
      action: fromJson$Enum$DeliveryActions((l$action as String)),
      delivery: Subscription$DeliveryChange$deliveryChange$delivery.fromJson(
        (l$delivery as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Enum$DeliveryActions action;

  final Subscription$DeliveryChange$deliveryChange$delivery delivery;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$action = action;
    _resultData['action'] = toJson$Enum$DeliveryActions(l$action);
    final l$delivery = delivery;
    _resultData['delivery'] = l$delivery.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$action = action;
    final l$delivery = delivery;
    final l$$__typename = $__typename;
    return Object.hashAll([l$action, l$delivery, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChange$deliveryChange ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$action = action;
    final lOther$action = other.action;
    if (l$action != lOther$action) {
      return false;
    }
    final l$delivery = delivery;
    final lOther$delivery = other.delivery;
    if (l$delivery != lOther$delivery) {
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

extension UtilityExtension$Subscription$DeliveryChange$deliveryChange
    on Subscription$DeliveryChange$deliveryChange {
  CopyWith$Subscription$DeliveryChange$deliveryChange<
    Subscription$DeliveryChange$deliveryChange
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChange$deliveryChange(this, (i) => i);
}

abstract class CopyWith$Subscription$DeliveryChange$deliveryChange<TRes> {
  factory CopyWith$Subscription$DeliveryChange$deliveryChange(
    Subscription$DeliveryChange$deliveryChange instance,
    TRes Function(Subscription$DeliveryChange$deliveryChange) then,
  ) = _CopyWithImpl$Subscription$DeliveryChange$deliveryChange;

  factory CopyWith$Subscription$DeliveryChange$deliveryChange.stub(TRes res) =
      _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange;

  TRes call({
    Enum$DeliveryActions? action,
    Subscription$DeliveryChange$deliveryChange$delivery? delivery,
    String? $__typename,
  });
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery<TRes>
  get delivery;
}

class _CopyWithImpl$Subscription$DeliveryChange$deliveryChange<TRes>
    implements CopyWith$Subscription$DeliveryChange$deliveryChange<TRes> {
  _CopyWithImpl$Subscription$DeliveryChange$deliveryChange(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChange$deliveryChange _instance;

  final TRes Function(Subscription$DeliveryChange$deliveryChange) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? action = _undefined,
    Object? delivery = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChange$deliveryChange(
      action: action == _undefined || action == null
          ? _instance.action
          : (action as Enum$DeliveryActions),
      delivery: delivery == _undefined || delivery == null
          ? _instance.delivery
          : (delivery as Subscription$DeliveryChange$deliveryChange$delivery),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery<TRes>
  get delivery {
    final local$delivery = _instance.delivery;
    return CopyWith$Subscription$DeliveryChange$deliveryChange$delivery(
      local$delivery,
      (e) => call(delivery: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange<TRes>
    implements CopyWith$Subscription$DeliveryChange$deliveryChange<TRes> {
  _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange(this._res);

  TRes _res;

  call({
    Enum$DeliveryActions? action,
    Subscription$DeliveryChange$deliveryChange$delivery? delivery,
    String? $__typename,
  }) => _res;

  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery<TRes>
  get delivery =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery.stub(_res);
}

class Subscription$DeliveryChange$deliveryChange$delivery {
  Subscription$DeliveryChange$deliveryChange$delivery({
    required this.id,
    required this.type,
    required this.status,
    required this.deliveryId,
    required this.estimatedTime,
    required this.createdAt,
    required this.updatedAt,
    this.pickUp,
    required this.dropOff,
    this.recipient,
    this.packages,
    this.stops,
    required this.user,
    this.$__typename = 'Delivery',
  });

  factory Subscription$DeliveryChange$deliveryChange$delivery.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$type = json['type'];
    final l$status = json['status'];
    final l$deliveryId = json['deliveryId'];
    final l$estimatedTime = json['estimatedTime'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$pickUp = json['pickUp'];
    final l$dropOff = json['dropOff'];
    final l$recipient = json['recipient'];
    final l$packages = json['packages'];
    final l$stops = json['stops'];
    final l$user = json['user'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChange$deliveryChange$delivery(
      id: (l$id as String),
      type: fromJson$Enum$DeliveryType((l$type as String)),
      status: fromJson$Enum$DeliveryStatus((l$status as String)),
      deliveryId: (l$deliveryId as String),
      estimatedTime: (l$estimatedTime as num).toDouble(),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      pickUp: l$pickUp == null
          ? null
          : Subscription$DeliveryChange$deliveryChange$delivery$pickUp.fromJson(
              (l$pickUp as Map<String, dynamic>),
            ),
      dropOff:
          Subscription$DeliveryChange$deliveryChange$delivery$dropOff.fromJson(
            (l$dropOff as Map<String, dynamic>),
          ),
      recipient: l$recipient == null
          ? null
          : Subscription$DeliveryChange$deliveryChange$delivery$recipient.fromJson(
              (l$recipient as Map<String, dynamic>),
            ),
      packages: (l$packages as List<dynamic>?)
          ?.map(
            (e) =>
                Subscription$DeliveryChange$deliveryChange$delivery$packages.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      stops: (l$stops as List<dynamic>?)
          ?.map(
            (e) =>
                Subscription$DeliveryChange$deliveryChange$delivery$stops.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      user: Subscription$DeliveryChange$deliveryChange$delivery$user.fromJson(
        (l$user as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Enum$DeliveryType type;

  final Enum$DeliveryStatus status;

  final String deliveryId;

  final double estimatedTime;

  final String createdAt;

  final String updatedAt;

  final Subscription$DeliveryChange$deliveryChange$delivery$pickUp? pickUp;

  final Subscription$DeliveryChange$deliveryChange$delivery$dropOff dropOff;

  final Subscription$DeliveryChange$deliveryChange$delivery$recipient?
  recipient;

  final List<Subscription$DeliveryChange$deliveryChange$delivery$packages>?
  packages;

  final List<Subscription$DeliveryChange$deliveryChange$delivery$stops>? stops;

  final Subscription$DeliveryChange$deliveryChange$delivery$user user;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$type = type;
    _resultData['type'] = toJson$Enum$DeliveryType(l$type);
    final l$status = status;
    _resultData['status'] = toJson$Enum$DeliveryStatus(l$status);
    final l$deliveryId = deliveryId;
    _resultData['deliveryId'] = l$deliveryId;
    final l$estimatedTime = estimatedTime;
    _resultData['estimatedTime'] = l$estimatedTime;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$pickUp = pickUp;
    _resultData['pickUp'] = l$pickUp?.toJson();
    final l$dropOff = dropOff;
    _resultData['dropOff'] = l$dropOff.toJson();
    final l$recipient = recipient;
    _resultData['recipient'] = l$recipient?.toJson();
    final l$packages = packages;
    _resultData['packages'] = l$packages?.map((e) => e.toJson()).toList();
    final l$stops = stops;
    _resultData['stops'] = l$stops?.map((e) => e.toJson()).toList();
    final l$user = user;
    _resultData['user'] = l$user.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$type = type;
    final l$status = status;
    final l$deliveryId = deliveryId;
    final l$estimatedTime = estimatedTime;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$pickUp = pickUp;
    final l$dropOff = dropOff;
    final l$recipient = recipient;
    final l$packages = packages;
    final l$stops = stops;
    final l$user = user;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$type,
      l$status,
      l$deliveryId,
      l$estimatedTime,
      l$createdAt,
      l$updatedAt,
      l$pickUp,
      l$dropOff,
      l$recipient,
      l$packages == null ? null : Object.hashAll(l$packages.map((v) => v)),
      l$stops == null ? null : Object.hashAll(l$stops.map((v) => v)),
      l$user,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChange$deliveryChange$delivery ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$deliveryId = deliveryId;
    final lOther$deliveryId = other.deliveryId;
    if (l$deliveryId != lOther$deliveryId) {
      return false;
    }
    final l$estimatedTime = estimatedTime;
    final lOther$estimatedTime = other.estimatedTime;
    if (l$estimatedTime != lOther$estimatedTime) {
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
    final l$pickUp = pickUp;
    final lOther$pickUp = other.pickUp;
    if (l$pickUp != lOther$pickUp) {
      return false;
    }
    final l$dropOff = dropOff;
    final lOther$dropOff = other.dropOff;
    if (l$dropOff != lOther$dropOff) {
      return false;
    }
    final l$recipient = recipient;
    final lOther$recipient = other.recipient;
    if (l$recipient != lOther$recipient) {
      return false;
    }
    final l$packages = packages;
    final lOther$packages = other.packages;
    if (l$packages != null && lOther$packages != null) {
      if (l$packages.length != lOther$packages.length) {
        return false;
      }
      for (int i = 0; i < l$packages.length; i++) {
        final l$packages$entry = l$packages[i];
        final lOther$packages$entry = lOther$packages[i];
        if (l$packages$entry != lOther$packages$entry) {
          return false;
        }
      }
    } else if (l$packages != lOther$packages) {
      return false;
    }
    final l$stops = stops;
    final lOther$stops = other.stops;
    if (l$stops != null && lOther$stops != null) {
      if (l$stops.length != lOther$stops.length) {
        return false;
      }
      for (int i = 0; i < l$stops.length; i++) {
        final l$stops$entry = l$stops[i];
        final lOther$stops$entry = lOther$stops[i];
        if (l$stops$entry != lOther$stops$entry) {
          return false;
        }
      }
    } else if (l$stops != lOther$stops) {
      return false;
    }
    final l$user = user;
    final lOther$user = other.user;
    if (l$user != lOther$user) {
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

extension UtilityExtension$Subscription$DeliveryChange$deliveryChange$delivery
    on Subscription$DeliveryChange$deliveryChange$delivery {
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery<
    Subscription$DeliveryChange$deliveryChange$delivery
  >
  get copyWith => CopyWith$Subscription$DeliveryChange$deliveryChange$delivery(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Subscription$DeliveryChange$deliveryChange$delivery<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery(
    Subscription$DeliveryChange$deliveryChange$delivery instance,
    TRes Function(Subscription$DeliveryChange$deliveryChange$delivery) then,
  ) = _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery;

  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery;

  TRes call({
    String? id,
    Enum$DeliveryType? type,
    Enum$DeliveryStatus? status,
    String? deliveryId,
    double? estimatedTime,
    String? createdAt,
    String? updatedAt,
    Subscription$DeliveryChange$deliveryChange$delivery$pickUp? pickUp,
    Subscription$DeliveryChange$deliveryChange$delivery$dropOff? dropOff,
    Subscription$DeliveryChange$deliveryChange$delivery$recipient? recipient,
    List<Subscription$DeliveryChange$deliveryChange$delivery$packages>?
    packages,
    List<Subscription$DeliveryChange$deliveryChange$delivery$stops>? stops,
    Subscription$DeliveryChange$deliveryChange$delivery$user? user,
    String? $__typename,
  });
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$pickUp<TRes>
  get pickUp;
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$dropOff<TRes>
  get dropOff;
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$recipient<TRes>
  get recipient;
  TRes packages(
    Iterable<Subscription$DeliveryChange$deliveryChange$delivery$packages>?
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$packages<
          Subscription$DeliveryChange$deliveryChange$delivery$packages
        >
      >?,
    )
    _fn,
  );
  TRes stops(
    Iterable<Subscription$DeliveryChange$deliveryChange$delivery$stops>?
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops<
          Subscription$DeliveryChange$deliveryChange$delivery$stops
        >
      >?,
    )
    _fn,
  );
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$user<TRes>
  get user;
}

class _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery<TRes>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery<TRes> {
  _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChange$deliveryChange$delivery _instance;

  final TRes Function(Subscription$DeliveryChange$deliveryChange$delivery)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? type = _undefined,
    Object? status = _undefined,
    Object? deliveryId = _undefined,
    Object? estimatedTime = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? pickUp = _undefined,
    Object? dropOff = _undefined,
    Object? recipient = _undefined,
    Object? packages = _undefined,
    Object? stops = _undefined,
    Object? user = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChange$deliveryChange$delivery(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      type: type == _undefined || type == null
          ? _instance.type
          : (type as Enum$DeliveryType),
      status: status == _undefined || status == null
          ? _instance.status
          : (status as Enum$DeliveryStatus),
      deliveryId: deliveryId == _undefined || deliveryId == null
          ? _instance.deliveryId
          : (deliveryId as String),
      estimatedTime: estimatedTime == _undefined || estimatedTime == null
          ? _instance.estimatedTime
          : (estimatedTime as double),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      pickUp: pickUp == _undefined
          ? _instance.pickUp
          : (pickUp
                as Subscription$DeliveryChange$deliveryChange$delivery$pickUp?),
      dropOff: dropOff == _undefined || dropOff == null
          ? _instance.dropOff
          : (dropOff
                as Subscription$DeliveryChange$deliveryChange$delivery$dropOff),
      recipient: recipient == _undefined
          ? _instance.recipient
          : (recipient
                as Subscription$DeliveryChange$deliveryChange$delivery$recipient?),
      packages: packages == _undefined
          ? _instance.packages
          : (packages
                as List<
                  Subscription$DeliveryChange$deliveryChange$delivery$packages
                >?),
      stops: stops == _undefined
          ? _instance.stops
          : (stops
                as List<
                  Subscription$DeliveryChange$deliveryChange$delivery$stops
                >?),
      user: user == _undefined || user == null
          ? _instance.user
          : (user as Subscription$DeliveryChange$deliveryChange$delivery$user),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$pickUp<TRes>
  get pickUp {
    final local$pickUp = _instance.pickUp;
    return local$pickUp == null
        ? CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$pickUp.stub(
            _then(_instance),
          )
        : CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$pickUp(
            local$pickUp,
            (e) => call(pickUp: e),
          );
  }

  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$dropOff<TRes>
  get dropOff {
    final local$dropOff = _instance.dropOff;
    return CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$dropOff(
      local$dropOff,
      (e) => call(dropOff: e),
    );
  }

  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$recipient<TRes>
  get recipient {
    final local$recipient = _instance.recipient;
    return local$recipient == null
        ? CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$recipient.stub(
            _then(_instance),
          )
        : CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$recipient(
            local$recipient,
            (e) => call(recipient: e),
          );
  }

  TRes packages(
    Iterable<Subscription$DeliveryChange$deliveryChange$delivery$packages>?
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$packages<
          Subscription$DeliveryChange$deliveryChange$delivery$packages
        >
      >?,
    )
    _fn,
  ) => call(
    packages: _fn(
      _instance.packages?.map(
        (e) =>
            CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$packages(
              e,
              (i) => i,
            ),
      ),
    )?.toList(),
  );

  TRes stops(
    Iterable<Subscription$DeliveryChange$deliveryChange$delivery$stops>?
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops<
          Subscription$DeliveryChange$deliveryChange$delivery$stops
        >
      >?,
    )
    _fn,
  ) => call(
    stops: _fn(
      _instance.stops?.map(
        (e) =>
            CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops(
              e,
              (i) => i,
            ),
      ),
    )?.toList(),
  );

  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$user<TRes>
  get user {
    final local$user = _instance.user;
    return CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$user(
      local$user,
      (e) => call(user: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery<TRes> {
  _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery(
    this._res,
  );

  TRes _res;

  call({
    String? id,
    Enum$DeliveryType? type,
    Enum$DeliveryStatus? status,
    String? deliveryId,
    double? estimatedTime,
    String? createdAt,
    String? updatedAt,
    Subscription$DeliveryChange$deliveryChange$delivery$pickUp? pickUp,
    Subscription$DeliveryChange$deliveryChange$delivery$dropOff? dropOff,
    Subscription$DeliveryChange$deliveryChange$delivery$recipient? recipient,
    List<Subscription$DeliveryChange$deliveryChange$delivery$packages>?
    packages,
    List<Subscription$DeliveryChange$deliveryChange$delivery$stops>? stops,
    Subscription$DeliveryChange$deliveryChange$delivery$user? user,
    String? $__typename,
  }) => _res;

  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$pickUp<TRes>
  get pickUp =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$pickUp.stub(
        _res,
      );

  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$dropOff<TRes>
  get dropOff =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$dropOff.stub(
        _res,
      );

  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$recipient<TRes>
  get recipient =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$recipient.stub(
        _res,
      );

  packages(_fn) => _res;

  stops(_fn) => _res;

  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$user<TRes>
  get user =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$user.stub(
        _res,
      );
}

class Subscription$DeliveryChange$deliveryChange$delivery$pickUp {
  Subscription$DeliveryChange$deliveryChange$delivery$pickUp({
    required this.address,
    required this.coordinates,
    this.$__typename = 'Location',
  });

  factory Subscription$DeliveryChange$deliveryChange$delivery$pickUp.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$coordinates = json['coordinates'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChange$deliveryChange$delivery$pickUp(
      address: (l$address as String),
      coordinates: (l$coordinates as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String address;

  final List<double> coordinates;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    final l$coordinates = coordinates;
    _resultData['coordinates'] = l$coordinates.map((e) => e).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$coordinates = coordinates;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$address,
      Object.hashAll(l$coordinates.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChange$deliveryChange$delivery$pickUp ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$coordinates = coordinates;
    final lOther$coordinates = other.coordinates;
    if (l$coordinates.length != lOther$coordinates.length) {
      return false;
    }
    for (int i = 0; i < l$coordinates.length; i++) {
      final l$coordinates$entry = l$coordinates[i];
      final lOther$coordinates$entry = lOther$coordinates[i];
      if (l$coordinates$entry != lOther$coordinates$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$DeliveryChange$deliveryChange$delivery$pickUp
    on Subscription$DeliveryChange$deliveryChange$delivery$pickUp {
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$pickUp<
    Subscription$DeliveryChange$deliveryChange$delivery$pickUp
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$pickUp(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$pickUp<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$pickUp(
    Subscription$DeliveryChange$deliveryChange$delivery$pickUp instance,
    TRes Function(Subscription$DeliveryChange$deliveryChange$delivery$pickUp)
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$pickUp;

  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$pickUp.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$pickUp;

  TRes call({String? address, List<double>? coordinates, String? $__typename});
}

class _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$pickUp<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$pickUp<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$pickUp(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChange$deliveryChange$delivery$pickUp _instance;

  final TRes Function(
    Subscription$DeliveryChange$deliveryChange$delivery$pickUp,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address = _undefined,
    Object? coordinates = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChange$deliveryChange$delivery$pickUp(
      address: address == _undefined || address == null
          ? _instance.address
          : (address as String),
      coordinates: coordinates == _undefined || coordinates == null
          ? _instance.coordinates
          : (coordinates as List<double>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$pickUp<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$pickUp<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$pickUp(
    this._res,
  );

  TRes _res;

  call({String? address, List<double>? coordinates, String? $__typename}) =>
      _res;
}

class Subscription$DeliveryChange$deliveryChange$delivery$dropOff {
  Subscription$DeliveryChange$deliveryChange$delivery$dropOff({
    required this.address,
    required this.coordinates,
    this.$__typename = 'Location',
  });

  factory Subscription$DeliveryChange$deliveryChange$delivery$dropOff.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$coordinates = json['coordinates'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChange$deliveryChange$delivery$dropOff(
      address: (l$address as String),
      coordinates: (l$coordinates as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String address;

  final List<double> coordinates;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    final l$coordinates = coordinates;
    _resultData['coordinates'] = l$coordinates.map((e) => e).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$coordinates = coordinates;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$address,
      Object.hashAll(l$coordinates.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChange$deliveryChange$delivery$dropOff ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$coordinates = coordinates;
    final lOther$coordinates = other.coordinates;
    if (l$coordinates.length != lOther$coordinates.length) {
      return false;
    }
    for (int i = 0; i < l$coordinates.length; i++) {
      final l$coordinates$entry = l$coordinates[i];
      final lOther$coordinates$entry = lOther$coordinates[i];
      if (l$coordinates$entry != lOther$coordinates$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$DeliveryChange$deliveryChange$delivery$dropOff
    on Subscription$DeliveryChange$deliveryChange$delivery$dropOff {
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$dropOff<
    Subscription$DeliveryChange$deliveryChange$delivery$dropOff
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$dropOff(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$dropOff<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$dropOff(
    Subscription$DeliveryChange$deliveryChange$delivery$dropOff instance,
    TRes Function(Subscription$DeliveryChange$deliveryChange$delivery$dropOff)
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$dropOff;

  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$dropOff.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$dropOff;

  TRes call({String? address, List<double>? coordinates, String? $__typename});
}

class _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$dropOff<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$dropOff<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$dropOff(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChange$deliveryChange$delivery$dropOff _instance;

  final TRes Function(
    Subscription$DeliveryChange$deliveryChange$delivery$dropOff,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address = _undefined,
    Object? coordinates = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChange$deliveryChange$delivery$dropOff(
      address: address == _undefined || address == null
          ? _instance.address
          : (address as String),
      coordinates: coordinates == _undefined || coordinates == null
          ? _instance.coordinates
          : (coordinates as List<double>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$dropOff<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$dropOff<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$dropOff(
    this._res,
  );

  TRes _res;

  call({String? address, List<double>? coordinates, String? $__typename}) =>
      _res;
}

class Subscription$DeliveryChange$deliveryChange$delivery$recipient {
  Subscription$DeliveryChange$deliveryChange$delivery$recipient({
    required this.name,
    required this.phoneNumber,
    this.$__typename = 'Recipient',
  });

  factory Subscription$DeliveryChange$deliveryChange$delivery$recipient.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChange$deliveryChange$delivery$recipient(
      name: (l$name as String),
      phoneNumber: (l$phoneNumber as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String name;

  final String phoneNumber;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$phoneNumber = phoneNumber;
    _resultData['phoneNumber'] = l$phoneNumber;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$phoneNumber = phoneNumber;
    final l$$__typename = $__typename;
    return Object.hashAll([l$name, l$phoneNumber, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription$DeliveryChange$deliveryChange$delivery$recipient ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$phoneNumber = phoneNumber;
    final lOther$phoneNumber = other.phoneNumber;
    if (l$phoneNumber != lOther$phoneNumber) {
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

extension UtilityExtension$Subscription$DeliveryChange$deliveryChange$delivery$recipient
    on Subscription$DeliveryChange$deliveryChange$delivery$recipient {
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$recipient<
    Subscription$DeliveryChange$deliveryChange$delivery$recipient
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$recipient(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$recipient<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$recipient(
    Subscription$DeliveryChange$deliveryChange$delivery$recipient instance,
    TRes Function(Subscription$DeliveryChange$deliveryChange$delivery$recipient)
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$recipient;

  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$recipient.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$recipient;

  TRes call({String? name, String? phoneNumber, String? $__typename});
}

class _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$recipient<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$recipient<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$recipient(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChange$deliveryChange$delivery$recipient _instance;

  final TRes Function(
    Subscription$DeliveryChange$deliveryChange$delivery$recipient,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChange$deliveryChange$delivery$recipient(
      name: name == _undefined || name == null
          ? _instance.name
          : (name as String),
      phoneNumber: phoneNumber == _undefined || phoneNumber == null
          ? _instance.phoneNumber
          : (phoneNumber as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$recipient<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$recipient<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$recipient(
    this._res,
  );

  TRes _res;

  call({String? name, String? phoneNumber, String? $__typename}) => _res;
}

class Subscription$DeliveryChange$deliveryChange$delivery$packages {
  Subscription$DeliveryChange$deliveryChange$delivery$packages({
    required this.name,
    required this.quantity,
    this.recieptUrl,
    this.instruction,
    this.estimatedWeight,
    required this.dimension,
    this.condition,
    this.$__typename = 'Package',
  });

  factory Subscription$DeliveryChange$deliveryChange$delivery$packages.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$quantity = json['quantity'];
    final l$recieptUrl = json['recieptUrl'];
    final l$instruction = json['instruction'];
    final l$estimatedWeight = json['estimatedWeight'];
    final l$dimension = json['dimension'];
    final l$condition = json['condition'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChange$deliveryChange$delivery$packages(
      name: (l$name as String),
      quantity: (l$quantity as num).toDouble(),
      recieptUrl: (l$recieptUrl as String?),
      instruction: (l$instruction as String?),
      estimatedWeight: (l$estimatedWeight as num?)?.toDouble(),
      dimension: fromJson$Enum$PackageDimension((l$dimension as String)),
      condition: l$condition == null
          ? null
          : fromJson$Enum$PackageCondition((l$condition as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String name;

  final double quantity;

  final String? recieptUrl;

  final String? instruction;

  final double? estimatedWeight;

  final Enum$PackageDimension dimension;

  final Enum$PackageCondition? condition;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$quantity = quantity;
    _resultData['quantity'] = l$quantity;
    final l$recieptUrl = recieptUrl;
    _resultData['recieptUrl'] = l$recieptUrl;
    final l$instruction = instruction;
    _resultData['instruction'] = l$instruction;
    final l$estimatedWeight = estimatedWeight;
    _resultData['estimatedWeight'] = l$estimatedWeight;
    final l$dimension = dimension;
    _resultData['dimension'] = toJson$Enum$PackageDimension(l$dimension);
    final l$condition = condition;
    _resultData['condition'] = l$condition == null
        ? null
        : toJson$Enum$PackageCondition(l$condition);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$quantity = quantity;
    final l$recieptUrl = recieptUrl;
    final l$instruction = instruction;
    final l$estimatedWeight = estimatedWeight;
    final l$dimension = dimension;
    final l$condition = condition;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$name,
      l$quantity,
      l$recieptUrl,
      l$instruction,
      l$estimatedWeight,
      l$dimension,
      l$condition,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription$DeliveryChange$deliveryChange$delivery$packages ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$recieptUrl = recieptUrl;
    final lOther$recieptUrl = other.recieptUrl;
    if (l$recieptUrl != lOther$recieptUrl) {
      return false;
    }
    final l$instruction = instruction;
    final lOther$instruction = other.instruction;
    if (l$instruction != lOther$instruction) {
      return false;
    }
    final l$estimatedWeight = estimatedWeight;
    final lOther$estimatedWeight = other.estimatedWeight;
    if (l$estimatedWeight != lOther$estimatedWeight) {
      return false;
    }
    final l$dimension = dimension;
    final lOther$dimension = other.dimension;
    if (l$dimension != lOther$dimension) {
      return false;
    }
    final l$condition = condition;
    final lOther$condition = other.condition;
    if (l$condition != lOther$condition) {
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

extension UtilityExtension$Subscription$DeliveryChange$deliveryChange$delivery$packages
    on Subscription$DeliveryChange$deliveryChange$delivery$packages {
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$packages<
    Subscription$DeliveryChange$deliveryChange$delivery$packages
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$packages(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$packages<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$packages(
    Subscription$DeliveryChange$deliveryChange$delivery$packages instance,
    TRes Function(Subscription$DeliveryChange$deliveryChange$delivery$packages)
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$packages;

  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$packages.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$packages;

  TRes call({
    String? name,
    double? quantity,
    String? recieptUrl,
    String? instruction,
    double? estimatedWeight,
    Enum$PackageDimension? dimension,
    Enum$PackageCondition? condition,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$packages<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$packages<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$packages(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChange$deliveryChange$delivery$packages _instance;

  final TRes Function(
    Subscription$DeliveryChange$deliveryChange$delivery$packages,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? quantity = _undefined,
    Object? recieptUrl = _undefined,
    Object? instruction = _undefined,
    Object? estimatedWeight = _undefined,
    Object? dimension = _undefined,
    Object? condition = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChange$deliveryChange$delivery$packages(
      name: name == _undefined || name == null
          ? _instance.name
          : (name as String),
      quantity: quantity == _undefined || quantity == null
          ? _instance.quantity
          : (quantity as double),
      recieptUrl: recieptUrl == _undefined
          ? _instance.recieptUrl
          : (recieptUrl as String?),
      instruction: instruction == _undefined
          ? _instance.instruction
          : (instruction as String?),
      estimatedWeight: estimatedWeight == _undefined
          ? _instance.estimatedWeight
          : (estimatedWeight as double?),
      dimension: dimension == _undefined || dimension == null
          ? _instance.dimension
          : (dimension as Enum$PackageDimension),
      condition: condition == _undefined
          ? _instance.condition
          : (condition as Enum$PackageCondition?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$packages<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$packages<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$packages(
    this._res,
  );

  TRes _res;

  call({
    String? name,
    double? quantity,
    String? recieptUrl,
    String? instruction,
    double? estimatedWeight,
    Enum$PackageDimension? dimension,
    Enum$PackageCondition? condition,
    String? $__typename,
  }) => _res;
}

class Subscription$DeliveryChange$deliveryChange$delivery$stops {
  Subscription$DeliveryChange$deliveryChange$delivery$stops({
    this.instruction,
    required this.items,
    required this.location,
    this.$__typename = 'Stop',
  });

  factory Subscription$DeliveryChange$deliveryChange$delivery$stops.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$instruction = json['instruction'];
    final l$items = json['items'];
    final l$location = json['location'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChange$deliveryChange$delivery$stops(
      instruction: (l$instruction as String?),
      items: (l$items as List<dynamic>)
          .map(
            (e) =>
                Subscription$DeliveryChange$deliveryChange$delivery$stops$items.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      location:
          Subscription$DeliveryChange$deliveryChange$delivery$stops$location.fromJson(
            (l$location as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final String? instruction;

  final List<Subscription$DeliveryChange$deliveryChange$delivery$stops$items>
  items;

  final Subscription$DeliveryChange$deliveryChange$delivery$stops$location
  location;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$instruction = instruction;
    _resultData['instruction'] = l$instruction;
    final l$items = items;
    _resultData['items'] = l$items.map((e) => e.toJson()).toList();
    final l$location = location;
    _resultData['location'] = l$location.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$instruction = instruction;
    final l$items = items;
    final l$location = location;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$instruction,
      Object.hashAll(l$items.map((v) => v)),
      l$location,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChange$deliveryChange$delivery$stops ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$instruction = instruction;
    final lOther$instruction = other.instruction;
    if (l$instruction != lOther$instruction) {
      return false;
    }
    final l$items = items;
    final lOther$items = other.items;
    if (l$items.length != lOther$items.length) {
      return false;
    }
    for (int i = 0; i < l$items.length; i++) {
      final l$items$entry = l$items[i];
      final lOther$items$entry = lOther$items[i];
      if (l$items$entry != lOther$items$entry) {
        return false;
      }
    }
    final l$location = location;
    final lOther$location = other.location;
    if (l$location != lOther$location) {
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

extension UtilityExtension$Subscription$DeliveryChange$deliveryChange$delivery$stops
    on Subscription$DeliveryChange$deliveryChange$delivery$stops {
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops<
    Subscription$DeliveryChange$deliveryChange$delivery$stops
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops(
    Subscription$DeliveryChange$deliveryChange$delivery$stops instance,
    TRes Function(Subscription$DeliveryChange$deliveryChange$delivery$stops)
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops;

  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops;

  TRes call({
    String? instruction,
    List<Subscription$DeliveryChange$deliveryChange$delivery$stops$items>?
    items,
    Subscription$DeliveryChange$deliveryChange$delivery$stops$location?
    location,
    String? $__typename,
  });
  TRes items(
    Iterable<Subscription$DeliveryChange$deliveryChange$delivery$stops$items>
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$items<
          Subscription$DeliveryChange$deliveryChange$delivery$stops$items
        >
      >,
    )
    _fn,
  );
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$location<
    TRes
  >
  get location;
}

class _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChange$deliveryChange$delivery$stops _instance;

  final TRes Function(Subscription$DeliveryChange$deliveryChange$delivery$stops)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? instruction = _undefined,
    Object? items = _undefined,
    Object? location = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChange$deliveryChange$delivery$stops(
      instruction: instruction == _undefined
          ? _instance.instruction
          : (instruction as String?),
      items: items == _undefined || items == null
          ? _instance.items
          : (items
                as List<
                  Subscription$DeliveryChange$deliveryChange$delivery$stops$items
                >),
      location: location == _undefined || location == null
          ? _instance.location
          : (location
                as Subscription$DeliveryChange$deliveryChange$delivery$stops$location),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes items(
    Iterable<Subscription$DeliveryChange$deliveryChange$delivery$stops$items>
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$items<
          Subscription$DeliveryChange$deliveryChange$delivery$stops$items
        >
      >,
    )
    _fn,
  ) => call(
    items: _fn(
      _instance.items.map(
        (e) =>
            CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$items(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );

  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$location<
    TRes
  >
  get location {
    final local$location = _instance.location;
    return CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$location(
      local$location,
      (e) => call(location: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops(
    this._res,
  );

  TRes _res;

  call({
    String? instruction,
    List<Subscription$DeliveryChange$deliveryChange$delivery$stops$items>?
    items,
    Subscription$DeliveryChange$deliveryChange$delivery$stops$location?
    location,
    String? $__typename,
  }) => _res;

  items(_fn) => _res;

  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$location<
    TRes
  >
  get location =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$location.stub(
        _res,
      );
}

class Subscription$DeliveryChange$deliveryChange$delivery$stops$items {
  Subscription$DeliveryChange$deliveryChange$delivery$stops$items({
    required this.name,
    required this.quantity,
    this.$__typename = 'Item',
  });

  factory Subscription$DeliveryChange$deliveryChange$delivery$stops$items.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$quantity = json['quantity'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChange$deliveryChange$delivery$stops$items(
      name: (l$name as String),
      quantity: (l$quantity as num).toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final String name;

  final double quantity;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$quantity = quantity;
    _resultData['quantity'] = l$quantity;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$quantity = quantity;
    final l$$__typename = $__typename;
    return Object.hashAll([l$name, l$quantity, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription$DeliveryChange$deliveryChange$delivery$stops$items ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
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

extension UtilityExtension$Subscription$DeliveryChange$deliveryChange$delivery$stops$items
    on Subscription$DeliveryChange$deliveryChange$delivery$stops$items {
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$items<
    Subscription$DeliveryChange$deliveryChange$delivery$stops$items
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$items(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$items<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$items(
    Subscription$DeliveryChange$deliveryChange$delivery$stops$items instance,
    TRes Function(
      Subscription$DeliveryChange$deliveryChange$delivery$stops$items,
    )
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops$items;

  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$items.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops$items;

  TRes call({String? name, double? quantity, String? $__typename});
}

class _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops$items<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$items<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops$items(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChange$deliveryChange$delivery$stops$items
  _instance;

  final TRes Function(
    Subscription$DeliveryChange$deliveryChange$delivery$stops$items,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? quantity = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChange$deliveryChange$delivery$stops$items(
      name: name == _undefined || name == null
          ? _instance.name
          : (name as String),
      quantity: quantity == _undefined || quantity == null
          ? _instance.quantity
          : (quantity as double),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops$items<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$items<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops$items(
    this._res,
  );

  TRes _res;

  call({String? name, double? quantity, String? $__typename}) => _res;
}

class Subscription$DeliveryChange$deliveryChange$delivery$stops$location {
  Subscription$DeliveryChange$deliveryChange$delivery$stops$location({
    required this.address,
    required this.coordinates,
    this.$__typename = 'Location',
  });

  factory Subscription$DeliveryChange$deliveryChange$delivery$stops$location.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$coordinates = json['coordinates'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChange$deliveryChange$delivery$stops$location(
      address: (l$address as String),
      coordinates: (l$coordinates as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String address;

  final List<double> coordinates;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    final l$coordinates = coordinates;
    _resultData['coordinates'] = l$coordinates.map((e) => e).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$coordinates = coordinates;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$address,
      Object.hashAll(l$coordinates.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription$DeliveryChange$deliveryChange$delivery$stops$location ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$coordinates = coordinates;
    final lOther$coordinates = other.coordinates;
    if (l$coordinates.length != lOther$coordinates.length) {
      return false;
    }
    for (int i = 0; i < l$coordinates.length; i++) {
      final l$coordinates$entry = l$coordinates[i];
      final lOther$coordinates$entry = lOther$coordinates[i];
      if (l$coordinates$entry != lOther$coordinates$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$DeliveryChange$deliveryChange$delivery$stops$location
    on Subscription$DeliveryChange$deliveryChange$delivery$stops$location {
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$location<
    Subscription$DeliveryChange$deliveryChange$delivery$stops$location
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$location(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$location<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$location(
    Subscription$DeliveryChange$deliveryChange$delivery$stops$location instance,
    TRes Function(
      Subscription$DeliveryChange$deliveryChange$delivery$stops$location,
    )
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops$location;

  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$location.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops$location;

  TRes call({String? address, List<double>? coordinates, String? $__typename});
}

class _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops$location<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$location<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops$location(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChange$deliveryChange$delivery$stops$location
  _instance;

  final TRes Function(
    Subscription$DeliveryChange$deliveryChange$delivery$stops$location,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address = _undefined,
    Object? coordinates = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChange$deliveryChange$delivery$stops$location(
      address: address == _undefined || address == null
          ? _instance.address
          : (address as String),
      coordinates: coordinates == _undefined || coordinates == null
          ? _instance.coordinates
          : (coordinates as List<double>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops$location<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$stops$location<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$stops$location(
    this._res,
  );

  TRes _res;

  call({String? address, List<double>? coordinates, String? $__typename}) =>
      _res;
}

class Subscription$DeliveryChange$deliveryChange$delivery$user {
  Subscription$DeliveryChange$deliveryChange$delivery$user({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.$__typename = 'User',
  });

  factory Subscription$DeliveryChange$deliveryChange$delivery$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$email = json['email'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChange$deliveryChange$delivery$user(
      id: (l$id as String),
      firstName: (l$firstName as String),
      lastName: (l$lastName as String),
      email: (l$email as String),
      phoneNumber: (l$phoneNumber as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String firstName;

  final String lastName;

  final String email;

  final String? phoneNumber;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$firstName = firstName;
    _resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    _resultData['lastName'] = l$lastName;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$phoneNumber = phoneNumber;
    _resultData['phoneNumber'] = l$phoneNumber;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$email = email;
    final l$phoneNumber = phoneNumber;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$firstName,
      l$lastName,
      l$email,
      l$phoneNumber,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChange$deliveryChange$delivery$user ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$phoneNumber = phoneNumber;
    final lOther$phoneNumber = other.phoneNumber;
    if (l$phoneNumber != lOther$phoneNumber) {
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

extension UtilityExtension$Subscription$DeliveryChange$deliveryChange$delivery$user
    on Subscription$DeliveryChange$deliveryChange$delivery$user {
  CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$user<
    Subscription$DeliveryChange$deliveryChange$delivery$user
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$user(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$user<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$user(
    Subscription$DeliveryChange$deliveryChange$delivery$user instance,
    TRes Function(Subscription$DeliveryChange$deliveryChange$delivery$user)
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$user;

  factory CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$user.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$user;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$user<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$user<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChange$deliveryChange$delivery$user(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChange$deliveryChange$delivery$user _instance;

  final TRes Function(Subscription$DeliveryChange$deliveryChange$delivery$user)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? email = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChange$deliveryChange$delivery$user(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      firstName: firstName == _undefined || firstName == null
          ? _instance.firstName
          : (firstName as String),
      lastName: lastName == _undefined || lastName == null
          ? _instance.lastName
          : (lastName as String),
      email: email == _undefined || email == null
          ? _instance.email
          : (email as String),
      phoneNumber: phoneNumber == _undefined
          ? _instance.phoneNumber
          : (phoneNumber as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$user<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChange$deliveryChange$delivery$user<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChange$deliveryChange$delivery$user(
    this._res,
  );

  TRes _res;

  call({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? $__typename,
  }) => _res;
}

class Variables$Subscription$DeliveryChangeById {
  factory Variables$Subscription$DeliveryChangeById({
    required String deliveryId,
  }) =>
      Variables$Subscription$DeliveryChangeById._({r'deliveryId': deliveryId});

  Variables$Subscription$DeliveryChangeById._(this._$data);

  factory Variables$Subscription$DeliveryChangeById.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$deliveryId = data['deliveryId'];
    result$data['deliveryId'] = (l$deliveryId as String);
    return Variables$Subscription$DeliveryChangeById._(result$data);
  }

  Map<String, dynamic> _$data;

  String get deliveryId => (_$data['deliveryId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$deliveryId = deliveryId;
    result$data['deliveryId'] = l$deliveryId;
    return result$data;
  }

  CopyWith$Variables$Subscription$DeliveryChangeById<
    Variables$Subscription$DeliveryChangeById
  >
  get copyWith =>
      CopyWith$Variables$Subscription$DeliveryChangeById(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Subscription$DeliveryChangeById ||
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

abstract class CopyWith$Variables$Subscription$DeliveryChangeById<TRes> {
  factory CopyWith$Variables$Subscription$DeliveryChangeById(
    Variables$Subscription$DeliveryChangeById instance,
    TRes Function(Variables$Subscription$DeliveryChangeById) then,
  ) = _CopyWithImpl$Variables$Subscription$DeliveryChangeById;

  factory CopyWith$Variables$Subscription$DeliveryChangeById.stub(TRes res) =
      _CopyWithStubImpl$Variables$Subscription$DeliveryChangeById;

  TRes call({String? deliveryId});
}

class _CopyWithImpl$Variables$Subscription$DeliveryChangeById<TRes>
    implements CopyWith$Variables$Subscription$DeliveryChangeById<TRes> {
  _CopyWithImpl$Variables$Subscription$DeliveryChangeById(
    this._instance,
    this._then,
  );

  final Variables$Subscription$DeliveryChangeById _instance;

  final TRes Function(Variables$Subscription$DeliveryChangeById) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? deliveryId = _undefined}) => _then(
    Variables$Subscription$DeliveryChangeById._({
      ..._instance._$data,
      if (deliveryId != _undefined && deliveryId != null)
        'deliveryId': (deliveryId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Subscription$DeliveryChangeById<TRes>
    implements CopyWith$Variables$Subscription$DeliveryChangeById<TRes> {
  _CopyWithStubImpl$Variables$Subscription$DeliveryChangeById(this._res);

  TRes _res;

  call({String? deliveryId}) => _res;
}

class Subscription$DeliveryChangeById {
  Subscription$DeliveryChangeById({required this.deliveryChangeById});

  factory Subscription$DeliveryChangeById.fromJson(Map<String, dynamic> json) {
    final l$deliveryChangeById = json['deliveryChangeById'];
    return Subscription$DeliveryChangeById(
      deliveryChangeById:
          Subscription$DeliveryChangeById$deliveryChangeById.fromJson(
            (l$deliveryChangeById as Map<String, dynamic>),
          ),
    );
  }

  final Subscription$DeliveryChangeById$deliveryChangeById deliveryChangeById;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$deliveryChangeById = deliveryChangeById;
    _resultData['deliveryChangeById'] = l$deliveryChangeById.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$deliveryChangeById = deliveryChangeById;
    return Object.hashAll([l$deliveryChangeById]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChangeById ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$deliveryChangeById = deliveryChangeById;
    final lOther$deliveryChangeById = other.deliveryChangeById;
    if (l$deliveryChangeById != lOther$deliveryChangeById) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$DeliveryChangeById
    on Subscription$DeliveryChangeById {
  CopyWith$Subscription$DeliveryChangeById<Subscription$DeliveryChangeById>
  get copyWith => CopyWith$Subscription$DeliveryChangeById(this, (i) => i);
}

abstract class CopyWith$Subscription$DeliveryChangeById<TRes> {
  factory CopyWith$Subscription$DeliveryChangeById(
    Subscription$DeliveryChangeById instance,
    TRes Function(Subscription$DeliveryChangeById) then,
  ) = _CopyWithImpl$Subscription$DeliveryChangeById;

  factory CopyWith$Subscription$DeliveryChangeById.stub(TRes res) =
      _CopyWithStubImpl$Subscription$DeliveryChangeById;

  TRes call({
    Subscription$DeliveryChangeById$deliveryChangeById? deliveryChangeById,
  });
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById<TRes>
  get deliveryChangeById;
}

class _CopyWithImpl$Subscription$DeliveryChangeById<TRes>
    implements CopyWith$Subscription$DeliveryChangeById<TRes> {
  _CopyWithImpl$Subscription$DeliveryChangeById(this._instance, this._then);

  final Subscription$DeliveryChangeById _instance;

  final TRes Function(Subscription$DeliveryChangeById) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? deliveryChangeById = _undefined}) => _then(
    Subscription$DeliveryChangeById(
      deliveryChangeById:
          deliveryChangeById == _undefined || deliveryChangeById == null
          ? _instance.deliveryChangeById
          : (deliveryChangeById
                as Subscription$DeliveryChangeById$deliveryChangeById),
    ),
  );

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById<TRes>
  get deliveryChangeById {
    final local$deliveryChangeById = _instance.deliveryChangeById;
    return CopyWith$Subscription$DeliveryChangeById$deliveryChangeById(
      local$deliveryChangeById,
      (e) => call(deliveryChangeById: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$DeliveryChangeById<TRes>
    implements CopyWith$Subscription$DeliveryChangeById<TRes> {
  _CopyWithStubImpl$Subscription$DeliveryChangeById(this._res);

  TRes _res;

  call({
    Subscription$DeliveryChangeById$deliveryChangeById? deliveryChangeById,
  }) => _res;

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById<TRes>
  get deliveryChangeById =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById.stub(_res);
}

const documentNodeSubscriptionDeliveryChangeById = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.subscription,
      name: NameNode(value: 'DeliveryChangeById'),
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
            name: NameNode(value: 'deliveryChangeById'),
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
                  name: NameNode(value: 'type'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'status'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'deliveryId'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'estimatedTime'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'pin'),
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
                  name: NameNode(value: 'pickUp'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'address'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'coordinates'),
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
                  name: NameNode(value: 'dropOff'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'address'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'coordinates'),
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
                  name: NameNode(value: 'recipient'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'name'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'phoneNumber'),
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
                  name: NameNode(value: 'packages'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'name'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'quantity'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'recieptUrl'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'instruction'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'estimatedWeight'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'dimension'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'condition'),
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
                  name: NameNode(value: 'stops'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'instruction'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'items'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'name'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'quantity'),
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
                        name: NameNode(value: 'location'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'address'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'coordinates'),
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
                  name: NameNode(value: 'user'),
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
                        name: NameNode(value: 'email'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'phoneNumber'),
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
                  name: NameNode(value: 'accounts'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'accountName'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'accountNumber'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'bankName'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'externalReference'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'status'),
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
                        name: NameNode(value: 'expiresAt'),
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
                  name: NameNode(value: 'acceptedOffer'),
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
                        name: NameNode(value: 'createdAt'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'id'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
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
                              name: NameNode(value: 'phoneNumber'),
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
                        name: NameNode(value: 'partnerStatus'),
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
Subscription$DeliveryChangeById _parserFn$Subscription$DeliveryChangeById(
  Map<String, dynamic> data,
) => Subscription$DeliveryChangeById.fromJson(data);

class Options$Subscription$DeliveryChangeById
    extends graphql.SubscriptionOptions<Subscription$DeliveryChangeById> {
  Options$Subscription$DeliveryChangeById({
    String? operationName,
    required Variables$Subscription$DeliveryChangeById variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$DeliveryChangeById? typedOptimisticResult,
    graphql.Context? context,
  }) : super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeSubscriptionDeliveryChangeById,
         parserFn: _parserFn$Subscription$DeliveryChangeById,
       );
}

class WatchOptions$Subscription$DeliveryChangeById
    extends graphql.WatchQueryOptions<Subscription$DeliveryChangeById> {
  WatchOptions$Subscription$DeliveryChangeById({
    String? operationName,
    required Variables$Subscription$DeliveryChangeById variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$DeliveryChangeById? typedOptimisticResult,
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
         document: documentNodeSubscriptionDeliveryChangeById,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Subscription$DeliveryChangeById,
       );
}

class FetchMoreOptions$Subscription$DeliveryChangeById
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Subscription$DeliveryChangeById({
    required graphql.UpdateQuery updateQuery,
    required Variables$Subscription$DeliveryChangeById variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeSubscriptionDeliveryChangeById,
       );
}

extension ClientExtension$Subscription$DeliveryChangeById
    on graphql.GraphQLClient {
  Stream<graphql.QueryResult<Subscription$DeliveryChangeById>>
  subscribe$DeliveryChangeById(
    Options$Subscription$DeliveryChangeById options,
  ) => this.subscribe(options);

  graphql.ObservableQuery<Subscription$DeliveryChangeById>
  watchSubscription$DeliveryChangeById(
    WatchOptions$Subscription$DeliveryChangeById options,
  ) => this.watchQuery(options);
}

graphql.QueryResult<Subscription$DeliveryChangeById>
useSubscription$DeliveryChangeById(
  Options$Subscription$DeliveryChangeById options,
) => graphql_flutter.useSubscription(options);

class Subscription$DeliveryChangeById$Widget
    extends graphql_flutter.Subscription<Subscription$DeliveryChangeById> {
  Subscription$DeliveryChangeById$Widget({
    widgets.Key? key,
    required Options$Subscription$DeliveryChangeById options,
    required graphql_flutter.SubscriptionBuilder<
      Subscription$DeliveryChangeById
    >
    builder,
    graphql_flutter.OnSubscriptionResult<Subscription$DeliveryChangeById>?
    onSubscriptionResult,
  }) : super(
         key: key,
         options: options,
         builder: builder,
         onSubscriptionResult: onSubscriptionResult,
       );
}

class Subscription$DeliveryChangeById$deliveryChangeById {
  Subscription$DeliveryChangeById$deliveryChangeById({
    required this.id,
    required this.type,
    required this.status,
    required this.deliveryId,
    required this.estimatedTime,
    this.pin,
    required this.createdAt,
    required this.updatedAt,
    this.pickUp,
    required this.dropOff,
    this.recipient,
    this.packages,
    this.stops,
    required this.user,
    this.accounts,
    this.acceptedOffer,
    this.$__typename = 'Delivery',
  });

  factory Subscription$DeliveryChangeById$deliveryChangeById.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$type = json['type'];
    final l$status = json['status'];
    final l$deliveryId = json['deliveryId'];
    final l$estimatedTime = json['estimatedTime'];
    final l$pin = json['pin'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$pickUp = json['pickUp'];
    final l$dropOff = json['dropOff'];
    final l$recipient = json['recipient'];
    final l$packages = json['packages'];
    final l$stops = json['stops'];
    final l$user = json['user'];
    final l$accounts = json['accounts'];
    final l$acceptedOffer = json['acceptedOffer'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChangeById$deliveryChangeById(
      id: (l$id as String),
      type: fromJson$Enum$DeliveryType((l$type as String)),
      status: fromJson$Enum$DeliveryStatus((l$status as String)),
      deliveryId: (l$deliveryId as String),
      estimatedTime: (l$estimatedTime as num).toDouble(),
      pin: (l$pin as String?),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      pickUp: l$pickUp == null
          ? null
          : Subscription$DeliveryChangeById$deliveryChangeById$pickUp.fromJson(
              (l$pickUp as Map<String, dynamic>),
            ),
      dropOff:
          Subscription$DeliveryChangeById$deliveryChangeById$dropOff.fromJson(
            (l$dropOff as Map<String, dynamic>),
          ),
      recipient: l$recipient == null
          ? null
          : Subscription$DeliveryChangeById$deliveryChangeById$recipient.fromJson(
              (l$recipient as Map<String, dynamic>),
            ),
      packages: (l$packages as List<dynamic>?)
          ?.map(
            (e) =>
                Subscription$DeliveryChangeById$deliveryChangeById$packages.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      stops: (l$stops as List<dynamic>?)
          ?.map(
            (e) =>
                Subscription$DeliveryChangeById$deliveryChangeById$stops.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      user: Subscription$DeliveryChangeById$deliveryChangeById$user.fromJson(
        (l$user as Map<String, dynamic>),
      ),
      accounts: (l$accounts as List<dynamic>?)
          ?.map(
            (e) =>
                Subscription$DeliveryChangeById$deliveryChangeById$accounts.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      acceptedOffer: l$acceptedOffer == null
          ? null
          : Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer.fromJson(
              (l$acceptedOffer as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Enum$DeliveryType type;

  final Enum$DeliveryStatus status;

  final String deliveryId;

  final double estimatedTime;

  final String? pin;

  final String createdAt;

  final String updatedAt;

  final Subscription$DeliveryChangeById$deliveryChangeById$pickUp? pickUp;

  final Subscription$DeliveryChangeById$deliveryChangeById$dropOff dropOff;

  final Subscription$DeliveryChangeById$deliveryChangeById$recipient? recipient;

  final List<Subscription$DeliveryChangeById$deliveryChangeById$packages>?
  packages;

  final List<Subscription$DeliveryChangeById$deliveryChangeById$stops>? stops;

  final Subscription$DeliveryChangeById$deliveryChangeById$user user;

  final List<Subscription$DeliveryChangeById$deliveryChangeById$accounts>?
  accounts;

  final Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer?
  acceptedOffer;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$type = type;
    _resultData['type'] = toJson$Enum$DeliveryType(l$type);
    final l$status = status;
    _resultData['status'] = toJson$Enum$DeliveryStatus(l$status);
    final l$deliveryId = deliveryId;
    _resultData['deliveryId'] = l$deliveryId;
    final l$estimatedTime = estimatedTime;
    _resultData['estimatedTime'] = l$estimatedTime;
    final l$pin = pin;
    _resultData['pin'] = l$pin;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$pickUp = pickUp;
    _resultData['pickUp'] = l$pickUp?.toJson();
    final l$dropOff = dropOff;
    _resultData['dropOff'] = l$dropOff.toJson();
    final l$recipient = recipient;
    _resultData['recipient'] = l$recipient?.toJson();
    final l$packages = packages;
    _resultData['packages'] = l$packages?.map((e) => e.toJson()).toList();
    final l$stops = stops;
    _resultData['stops'] = l$stops?.map((e) => e.toJson()).toList();
    final l$user = user;
    _resultData['user'] = l$user.toJson();
    final l$accounts = accounts;
    _resultData['accounts'] = l$accounts?.map((e) => e.toJson()).toList();
    final l$acceptedOffer = acceptedOffer;
    _resultData['acceptedOffer'] = l$acceptedOffer?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$type = type;
    final l$status = status;
    final l$deliveryId = deliveryId;
    final l$estimatedTime = estimatedTime;
    final l$pin = pin;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$pickUp = pickUp;
    final l$dropOff = dropOff;
    final l$recipient = recipient;
    final l$packages = packages;
    final l$stops = stops;
    final l$user = user;
    final l$accounts = accounts;
    final l$acceptedOffer = acceptedOffer;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$type,
      l$status,
      l$deliveryId,
      l$estimatedTime,
      l$pin,
      l$createdAt,
      l$updatedAt,
      l$pickUp,
      l$dropOff,
      l$recipient,
      l$packages == null ? null : Object.hashAll(l$packages.map((v) => v)),
      l$stops == null ? null : Object.hashAll(l$stops.map((v) => v)),
      l$user,
      l$accounts == null ? null : Object.hashAll(l$accounts.map((v) => v)),
      l$acceptedOffer,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChangeById$deliveryChangeById ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$deliveryId = deliveryId;
    final lOther$deliveryId = other.deliveryId;
    if (l$deliveryId != lOther$deliveryId) {
      return false;
    }
    final l$estimatedTime = estimatedTime;
    final lOther$estimatedTime = other.estimatedTime;
    if (l$estimatedTime != lOther$estimatedTime) {
      return false;
    }
    final l$pin = pin;
    final lOther$pin = other.pin;
    if (l$pin != lOther$pin) {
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
    final l$pickUp = pickUp;
    final lOther$pickUp = other.pickUp;
    if (l$pickUp != lOther$pickUp) {
      return false;
    }
    final l$dropOff = dropOff;
    final lOther$dropOff = other.dropOff;
    if (l$dropOff != lOther$dropOff) {
      return false;
    }
    final l$recipient = recipient;
    final lOther$recipient = other.recipient;
    if (l$recipient != lOther$recipient) {
      return false;
    }
    final l$packages = packages;
    final lOther$packages = other.packages;
    if (l$packages != null && lOther$packages != null) {
      if (l$packages.length != lOther$packages.length) {
        return false;
      }
      for (int i = 0; i < l$packages.length; i++) {
        final l$packages$entry = l$packages[i];
        final lOther$packages$entry = lOther$packages[i];
        if (l$packages$entry != lOther$packages$entry) {
          return false;
        }
      }
    } else if (l$packages != lOther$packages) {
      return false;
    }
    final l$stops = stops;
    final lOther$stops = other.stops;
    if (l$stops != null && lOther$stops != null) {
      if (l$stops.length != lOther$stops.length) {
        return false;
      }
      for (int i = 0; i < l$stops.length; i++) {
        final l$stops$entry = l$stops[i];
        final lOther$stops$entry = lOther$stops[i];
        if (l$stops$entry != lOther$stops$entry) {
          return false;
        }
      }
    } else if (l$stops != lOther$stops) {
      return false;
    }
    final l$user = user;
    final lOther$user = other.user;
    if (l$user != lOther$user) {
      return false;
    }
    final l$accounts = accounts;
    final lOther$accounts = other.accounts;
    if (l$accounts != null && lOther$accounts != null) {
      if (l$accounts.length != lOther$accounts.length) {
        return false;
      }
      for (int i = 0; i < l$accounts.length; i++) {
        final l$accounts$entry = l$accounts[i];
        final lOther$accounts$entry = lOther$accounts[i];
        if (l$accounts$entry != lOther$accounts$entry) {
          return false;
        }
      }
    } else if (l$accounts != lOther$accounts) {
      return false;
    }
    final l$acceptedOffer = acceptedOffer;
    final lOther$acceptedOffer = other.acceptedOffer;
    if (l$acceptedOffer != lOther$acceptedOffer) {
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

extension UtilityExtension$Subscription$DeliveryChangeById$deliveryChangeById
    on Subscription$DeliveryChangeById$deliveryChangeById {
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById<
    Subscription$DeliveryChangeById$deliveryChangeById
  >
  get copyWith => CopyWith$Subscription$DeliveryChangeById$deliveryChangeById(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Subscription$DeliveryChangeById$deliveryChangeById<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById(
    Subscription$DeliveryChangeById$deliveryChangeById instance,
    TRes Function(Subscription$DeliveryChangeById$deliveryChangeById) then,
  ) = _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById;

  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById;

  TRes call({
    String? id,
    Enum$DeliveryType? type,
    Enum$DeliveryStatus? status,
    String? deliveryId,
    double? estimatedTime,
    String? pin,
    String? createdAt,
    String? updatedAt,
    Subscription$DeliveryChangeById$deliveryChangeById$pickUp? pickUp,
    Subscription$DeliveryChangeById$deliveryChangeById$dropOff? dropOff,
    Subscription$DeliveryChangeById$deliveryChangeById$recipient? recipient,
    List<Subscription$DeliveryChangeById$deliveryChangeById$packages>? packages,
    List<Subscription$DeliveryChangeById$deliveryChangeById$stops>? stops,
    Subscription$DeliveryChangeById$deliveryChangeById$user? user,
    List<Subscription$DeliveryChangeById$deliveryChangeById$accounts>? accounts,
    Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer?
    acceptedOffer,
    String? $__typename,
  });
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$pickUp<TRes>
  get pickUp;
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$dropOff<TRes>
  get dropOff;
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$recipient<TRes>
  get recipient;
  TRes packages(
    Iterable<Subscription$DeliveryChangeById$deliveryChangeById$packages>?
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$packages<
          Subscription$DeliveryChangeById$deliveryChangeById$packages
        >
      >?,
    )
    _fn,
  );
  TRes stops(
    Iterable<Subscription$DeliveryChangeById$deliveryChangeById$stops>?
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops<
          Subscription$DeliveryChangeById$deliveryChangeById$stops
        >
      >?,
    )
    _fn,
  );
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$user<TRes>
  get user;
  TRes accounts(
    Iterable<Subscription$DeliveryChangeById$deliveryChangeById$accounts>?
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$accounts<
          Subscription$DeliveryChangeById$deliveryChangeById$accounts
        >
      >?,
    )
    _fn,
  );
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer<
    TRes
  >
  get acceptedOffer;
}

class _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById<TRes>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById<TRes> {
  _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChangeById$deliveryChangeById _instance;

  final TRes Function(Subscription$DeliveryChangeById$deliveryChangeById) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? type = _undefined,
    Object? status = _undefined,
    Object? deliveryId = _undefined,
    Object? estimatedTime = _undefined,
    Object? pin = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? pickUp = _undefined,
    Object? dropOff = _undefined,
    Object? recipient = _undefined,
    Object? packages = _undefined,
    Object? stops = _undefined,
    Object? user = _undefined,
    Object? accounts = _undefined,
    Object? acceptedOffer = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChangeById$deliveryChangeById(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      type: type == _undefined || type == null
          ? _instance.type
          : (type as Enum$DeliveryType),
      status: status == _undefined || status == null
          ? _instance.status
          : (status as Enum$DeliveryStatus),
      deliveryId: deliveryId == _undefined || deliveryId == null
          ? _instance.deliveryId
          : (deliveryId as String),
      estimatedTime: estimatedTime == _undefined || estimatedTime == null
          ? _instance.estimatedTime
          : (estimatedTime as double),
      pin: pin == _undefined ? _instance.pin : (pin as String?),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      pickUp: pickUp == _undefined
          ? _instance.pickUp
          : (pickUp
                as Subscription$DeliveryChangeById$deliveryChangeById$pickUp?),
      dropOff: dropOff == _undefined || dropOff == null
          ? _instance.dropOff
          : (dropOff
                as Subscription$DeliveryChangeById$deliveryChangeById$dropOff),
      recipient: recipient == _undefined
          ? _instance.recipient
          : (recipient
                as Subscription$DeliveryChangeById$deliveryChangeById$recipient?),
      packages: packages == _undefined
          ? _instance.packages
          : (packages
                as List<
                  Subscription$DeliveryChangeById$deliveryChangeById$packages
                >?),
      stops: stops == _undefined
          ? _instance.stops
          : (stops
                as List<
                  Subscription$DeliveryChangeById$deliveryChangeById$stops
                >?),
      user: user == _undefined || user == null
          ? _instance.user
          : (user as Subscription$DeliveryChangeById$deliveryChangeById$user),
      accounts: accounts == _undefined
          ? _instance.accounts
          : (accounts
                as List<
                  Subscription$DeliveryChangeById$deliveryChangeById$accounts
                >?),
      acceptedOffer: acceptedOffer == _undefined
          ? _instance.acceptedOffer
          : (acceptedOffer
                as Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$pickUp<TRes>
  get pickUp {
    final local$pickUp = _instance.pickUp;
    return local$pickUp == null
        ? CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$pickUp.stub(
            _then(_instance),
          )
        : CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$pickUp(
            local$pickUp,
            (e) => call(pickUp: e),
          );
  }

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$dropOff<TRes>
  get dropOff {
    final local$dropOff = _instance.dropOff;
    return CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$dropOff(
      local$dropOff,
      (e) => call(dropOff: e),
    );
  }

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$recipient<TRes>
  get recipient {
    final local$recipient = _instance.recipient;
    return local$recipient == null
        ? CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$recipient.stub(
            _then(_instance),
          )
        : CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$recipient(
            local$recipient,
            (e) => call(recipient: e),
          );
  }

  TRes packages(
    Iterable<Subscription$DeliveryChangeById$deliveryChangeById$packages>?
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$packages<
          Subscription$DeliveryChangeById$deliveryChangeById$packages
        >
      >?,
    )
    _fn,
  ) => call(
    packages: _fn(
      _instance.packages?.map(
        (e) =>
            CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$packages(
              e,
              (i) => i,
            ),
      ),
    )?.toList(),
  );

  TRes stops(
    Iterable<Subscription$DeliveryChangeById$deliveryChangeById$stops>?
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops<
          Subscription$DeliveryChangeById$deliveryChangeById$stops
        >
      >?,
    )
    _fn,
  ) => call(
    stops: _fn(
      _instance.stops?.map(
        (e) =>
            CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops(
              e,
              (i) => i,
            ),
      ),
    )?.toList(),
  );

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$user<TRes>
  get user {
    final local$user = _instance.user;
    return CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$user(
      local$user,
      (e) => call(user: e),
    );
  }

  TRes accounts(
    Iterable<Subscription$DeliveryChangeById$deliveryChangeById$accounts>?
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$accounts<
          Subscription$DeliveryChangeById$deliveryChangeById$accounts
        >
      >?,
    )
    _fn,
  ) => call(
    accounts: _fn(
      _instance.accounts?.map(
        (e) =>
            CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$accounts(
              e,
              (i) => i,
            ),
      ),
    )?.toList(),
  );

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer<
    TRes
  >
  get acceptedOffer {
    final local$acceptedOffer = _instance.acceptedOffer;
    return local$acceptedOffer == null
        ? CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer.stub(
            _then(_instance),
          )
        : CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer(
            local$acceptedOffer,
            (e) => call(acceptedOffer: e),
          );
  }
}

class _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById<TRes>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById<TRes> {
  _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById(
    this._res,
  );

  TRes _res;

  call({
    String? id,
    Enum$DeliveryType? type,
    Enum$DeliveryStatus? status,
    String? deliveryId,
    double? estimatedTime,
    String? pin,
    String? createdAt,
    String? updatedAt,
    Subscription$DeliveryChangeById$deliveryChangeById$pickUp? pickUp,
    Subscription$DeliveryChangeById$deliveryChangeById$dropOff? dropOff,
    Subscription$DeliveryChangeById$deliveryChangeById$recipient? recipient,
    List<Subscription$DeliveryChangeById$deliveryChangeById$packages>? packages,
    List<Subscription$DeliveryChangeById$deliveryChangeById$stops>? stops,
    Subscription$DeliveryChangeById$deliveryChangeById$user? user,
    List<Subscription$DeliveryChangeById$deliveryChangeById$accounts>? accounts,
    Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer?
    acceptedOffer,
    String? $__typename,
  }) => _res;

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$pickUp<TRes>
  get pickUp =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$pickUp.stub(
        _res,
      );

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$dropOff<TRes>
  get dropOff =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$dropOff.stub(
        _res,
      );

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$recipient<TRes>
  get recipient =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$recipient.stub(
        _res,
      );

  packages(_fn) => _res;

  stops(_fn) => _res;

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$user<TRes>
  get user =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$user.stub(
        _res,
      );

  accounts(_fn) => _res;

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer<
    TRes
  >
  get acceptedOffer =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer.stub(
        _res,
      );
}

class Subscription$DeliveryChangeById$deliveryChangeById$pickUp {
  Subscription$DeliveryChangeById$deliveryChangeById$pickUp({
    required this.address,
    required this.coordinates,
    this.$__typename = 'Location',
  });

  factory Subscription$DeliveryChangeById$deliveryChangeById$pickUp.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$coordinates = json['coordinates'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChangeById$deliveryChangeById$pickUp(
      address: (l$address as String),
      coordinates: (l$coordinates as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String address;

  final List<double> coordinates;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    final l$coordinates = coordinates;
    _resultData['coordinates'] = l$coordinates.map((e) => e).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$coordinates = coordinates;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$address,
      Object.hashAll(l$coordinates.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChangeById$deliveryChangeById$pickUp ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$coordinates = coordinates;
    final lOther$coordinates = other.coordinates;
    if (l$coordinates.length != lOther$coordinates.length) {
      return false;
    }
    for (int i = 0; i < l$coordinates.length; i++) {
      final l$coordinates$entry = l$coordinates[i];
      final lOther$coordinates$entry = lOther$coordinates[i];
      if (l$coordinates$entry != lOther$coordinates$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$DeliveryChangeById$deliveryChangeById$pickUp
    on Subscription$DeliveryChangeById$deliveryChangeById$pickUp {
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$pickUp<
    Subscription$DeliveryChangeById$deliveryChangeById$pickUp
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$pickUp(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$pickUp<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$pickUp(
    Subscription$DeliveryChangeById$deliveryChangeById$pickUp instance,
    TRes Function(Subscription$DeliveryChangeById$deliveryChangeById$pickUp)
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$pickUp;

  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$pickUp.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$pickUp;

  TRes call({String? address, List<double>? coordinates, String? $__typename});
}

class _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$pickUp<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$pickUp<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$pickUp(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChangeById$deliveryChangeById$pickUp _instance;

  final TRes Function(Subscription$DeliveryChangeById$deliveryChangeById$pickUp)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address = _undefined,
    Object? coordinates = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChangeById$deliveryChangeById$pickUp(
      address: address == _undefined || address == null
          ? _instance.address
          : (address as String),
      coordinates: coordinates == _undefined || coordinates == null
          ? _instance.coordinates
          : (coordinates as List<double>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$pickUp<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$pickUp<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$pickUp(
    this._res,
  );

  TRes _res;

  call({String? address, List<double>? coordinates, String? $__typename}) =>
      _res;
}

class Subscription$DeliveryChangeById$deliveryChangeById$dropOff {
  Subscription$DeliveryChangeById$deliveryChangeById$dropOff({
    required this.address,
    required this.coordinates,
    this.$__typename = 'Location',
  });

  factory Subscription$DeliveryChangeById$deliveryChangeById$dropOff.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$coordinates = json['coordinates'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChangeById$deliveryChangeById$dropOff(
      address: (l$address as String),
      coordinates: (l$coordinates as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String address;

  final List<double> coordinates;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    final l$coordinates = coordinates;
    _resultData['coordinates'] = l$coordinates.map((e) => e).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$coordinates = coordinates;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$address,
      Object.hashAll(l$coordinates.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChangeById$deliveryChangeById$dropOff ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$coordinates = coordinates;
    final lOther$coordinates = other.coordinates;
    if (l$coordinates.length != lOther$coordinates.length) {
      return false;
    }
    for (int i = 0; i < l$coordinates.length; i++) {
      final l$coordinates$entry = l$coordinates[i];
      final lOther$coordinates$entry = lOther$coordinates[i];
      if (l$coordinates$entry != lOther$coordinates$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$DeliveryChangeById$deliveryChangeById$dropOff
    on Subscription$DeliveryChangeById$deliveryChangeById$dropOff {
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$dropOff<
    Subscription$DeliveryChangeById$deliveryChangeById$dropOff
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$dropOff(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$dropOff<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$dropOff(
    Subscription$DeliveryChangeById$deliveryChangeById$dropOff instance,
    TRes Function(Subscription$DeliveryChangeById$deliveryChangeById$dropOff)
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$dropOff;

  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$dropOff.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$dropOff;

  TRes call({String? address, List<double>? coordinates, String? $__typename});
}

class _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$dropOff<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$dropOff<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$dropOff(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChangeById$deliveryChangeById$dropOff _instance;

  final TRes Function(
    Subscription$DeliveryChangeById$deliveryChangeById$dropOff,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address = _undefined,
    Object? coordinates = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChangeById$deliveryChangeById$dropOff(
      address: address == _undefined || address == null
          ? _instance.address
          : (address as String),
      coordinates: coordinates == _undefined || coordinates == null
          ? _instance.coordinates
          : (coordinates as List<double>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$dropOff<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$dropOff<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$dropOff(
    this._res,
  );

  TRes _res;

  call({String? address, List<double>? coordinates, String? $__typename}) =>
      _res;
}

class Subscription$DeliveryChangeById$deliveryChangeById$recipient {
  Subscription$DeliveryChangeById$deliveryChangeById$recipient({
    required this.name,
    required this.phoneNumber,
    this.$__typename = 'Recipient',
  });

  factory Subscription$DeliveryChangeById$deliveryChangeById$recipient.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChangeById$deliveryChangeById$recipient(
      name: (l$name as String),
      phoneNumber: (l$phoneNumber as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String name;

  final String phoneNumber;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$phoneNumber = phoneNumber;
    _resultData['phoneNumber'] = l$phoneNumber;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$phoneNumber = phoneNumber;
    final l$$__typename = $__typename;
    return Object.hashAll([l$name, l$phoneNumber, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription$DeliveryChangeById$deliveryChangeById$recipient ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$phoneNumber = phoneNumber;
    final lOther$phoneNumber = other.phoneNumber;
    if (l$phoneNumber != lOther$phoneNumber) {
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

extension UtilityExtension$Subscription$DeliveryChangeById$deliveryChangeById$recipient
    on Subscription$DeliveryChangeById$deliveryChangeById$recipient {
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$recipient<
    Subscription$DeliveryChangeById$deliveryChangeById$recipient
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$recipient(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$recipient<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$recipient(
    Subscription$DeliveryChangeById$deliveryChangeById$recipient instance,
    TRes Function(Subscription$DeliveryChangeById$deliveryChangeById$recipient)
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$recipient;

  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$recipient.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$recipient;

  TRes call({String? name, String? phoneNumber, String? $__typename});
}

class _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$recipient<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$recipient<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$recipient(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChangeById$deliveryChangeById$recipient _instance;

  final TRes Function(
    Subscription$DeliveryChangeById$deliveryChangeById$recipient,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChangeById$deliveryChangeById$recipient(
      name: name == _undefined || name == null
          ? _instance.name
          : (name as String),
      phoneNumber: phoneNumber == _undefined || phoneNumber == null
          ? _instance.phoneNumber
          : (phoneNumber as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$recipient<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$recipient<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$recipient(
    this._res,
  );

  TRes _res;

  call({String? name, String? phoneNumber, String? $__typename}) => _res;
}

class Subscription$DeliveryChangeById$deliveryChangeById$packages {
  Subscription$DeliveryChangeById$deliveryChangeById$packages({
    required this.name,
    required this.quantity,
    this.recieptUrl,
    this.instruction,
    this.estimatedWeight,
    required this.dimension,
    this.condition,
    this.$__typename = 'Package',
  });

  factory Subscription$DeliveryChangeById$deliveryChangeById$packages.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$quantity = json['quantity'];
    final l$recieptUrl = json['recieptUrl'];
    final l$instruction = json['instruction'];
    final l$estimatedWeight = json['estimatedWeight'];
    final l$dimension = json['dimension'];
    final l$condition = json['condition'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChangeById$deliveryChangeById$packages(
      name: (l$name as String),
      quantity: (l$quantity as num).toDouble(),
      recieptUrl: (l$recieptUrl as String?),
      instruction: (l$instruction as String?),
      estimatedWeight: (l$estimatedWeight as num?)?.toDouble(),
      dimension: fromJson$Enum$PackageDimension((l$dimension as String)),
      condition: l$condition == null
          ? null
          : fromJson$Enum$PackageCondition((l$condition as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String name;

  final double quantity;

  final String? recieptUrl;

  final String? instruction;

  final double? estimatedWeight;

  final Enum$PackageDimension dimension;

  final Enum$PackageCondition? condition;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$quantity = quantity;
    _resultData['quantity'] = l$quantity;
    final l$recieptUrl = recieptUrl;
    _resultData['recieptUrl'] = l$recieptUrl;
    final l$instruction = instruction;
    _resultData['instruction'] = l$instruction;
    final l$estimatedWeight = estimatedWeight;
    _resultData['estimatedWeight'] = l$estimatedWeight;
    final l$dimension = dimension;
    _resultData['dimension'] = toJson$Enum$PackageDimension(l$dimension);
    final l$condition = condition;
    _resultData['condition'] = l$condition == null
        ? null
        : toJson$Enum$PackageCondition(l$condition);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$quantity = quantity;
    final l$recieptUrl = recieptUrl;
    final l$instruction = instruction;
    final l$estimatedWeight = estimatedWeight;
    final l$dimension = dimension;
    final l$condition = condition;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$name,
      l$quantity,
      l$recieptUrl,
      l$instruction,
      l$estimatedWeight,
      l$dimension,
      l$condition,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChangeById$deliveryChangeById$packages ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$recieptUrl = recieptUrl;
    final lOther$recieptUrl = other.recieptUrl;
    if (l$recieptUrl != lOther$recieptUrl) {
      return false;
    }
    final l$instruction = instruction;
    final lOther$instruction = other.instruction;
    if (l$instruction != lOther$instruction) {
      return false;
    }
    final l$estimatedWeight = estimatedWeight;
    final lOther$estimatedWeight = other.estimatedWeight;
    if (l$estimatedWeight != lOther$estimatedWeight) {
      return false;
    }
    final l$dimension = dimension;
    final lOther$dimension = other.dimension;
    if (l$dimension != lOther$dimension) {
      return false;
    }
    final l$condition = condition;
    final lOther$condition = other.condition;
    if (l$condition != lOther$condition) {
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

extension UtilityExtension$Subscription$DeliveryChangeById$deliveryChangeById$packages
    on Subscription$DeliveryChangeById$deliveryChangeById$packages {
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$packages<
    Subscription$DeliveryChangeById$deliveryChangeById$packages
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$packages(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$packages<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$packages(
    Subscription$DeliveryChangeById$deliveryChangeById$packages instance,
    TRes Function(Subscription$DeliveryChangeById$deliveryChangeById$packages)
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$packages;

  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$packages.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$packages;

  TRes call({
    String? name,
    double? quantity,
    String? recieptUrl,
    String? instruction,
    double? estimatedWeight,
    Enum$PackageDimension? dimension,
    Enum$PackageCondition? condition,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$packages<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$packages<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$packages(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChangeById$deliveryChangeById$packages _instance;

  final TRes Function(
    Subscription$DeliveryChangeById$deliveryChangeById$packages,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? quantity = _undefined,
    Object? recieptUrl = _undefined,
    Object? instruction = _undefined,
    Object? estimatedWeight = _undefined,
    Object? dimension = _undefined,
    Object? condition = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChangeById$deliveryChangeById$packages(
      name: name == _undefined || name == null
          ? _instance.name
          : (name as String),
      quantity: quantity == _undefined || quantity == null
          ? _instance.quantity
          : (quantity as double),
      recieptUrl: recieptUrl == _undefined
          ? _instance.recieptUrl
          : (recieptUrl as String?),
      instruction: instruction == _undefined
          ? _instance.instruction
          : (instruction as String?),
      estimatedWeight: estimatedWeight == _undefined
          ? _instance.estimatedWeight
          : (estimatedWeight as double?),
      dimension: dimension == _undefined || dimension == null
          ? _instance.dimension
          : (dimension as Enum$PackageDimension),
      condition: condition == _undefined
          ? _instance.condition
          : (condition as Enum$PackageCondition?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$packages<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$packages<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$packages(
    this._res,
  );

  TRes _res;

  call({
    String? name,
    double? quantity,
    String? recieptUrl,
    String? instruction,
    double? estimatedWeight,
    Enum$PackageDimension? dimension,
    Enum$PackageCondition? condition,
    String? $__typename,
  }) => _res;
}

class Subscription$DeliveryChangeById$deliveryChangeById$stops {
  Subscription$DeliveryChangeById$deliveryChangeById$stops({
    this.instruction,
    required this.items,
    required this.location,
    this.$__typename = 'Stop',
  });

  factory Subscription$DeliveryChangeById$deliveryChangeById$stops.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$instruction = json['instruction'];
    final l$items = json['items'];
    final l$location = json['location'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChangeById$deliveryChangeById$stops(
      instruction: (l$instruction as String?),
      items: (l$items as List<dynamic>)
          .map(
            (e) =>
                Subscription$DeliveryChangeById$deliveryChangeById$stops$items.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      location:
          Subscription$DeliveryChangeById$deliveryChangeById$stops$location.fromJson(
            (l$location as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final String? instruction;

  final List<Subscription$DeliveryChangeById$deliveryChangeById$stops$items>
  items;

  final Subscription$DeliveryChangeById$deliveryChangeById$stops$location
  location;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$instruction = instruction;
    _resultData['instruction'] = l$instruction;
    final l$items = items;
    _resultData['items'] = l$items.map((e) => e.toJson()).toList();
    final l$location = location;
    _resultData['location'] = l$location.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$instruction = instruction;
    final l$items = items;
    final l$location = location;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$instruction,
      Object.hashAll(l$items.map((v) => v)),
      l$location,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChangeById$deliveryChangeById$stops ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$instruction = instruction;
    final lOther$instruction = other.instruction;
    if (l$instruction != lOther$instruction) {
      return false;
    }
    final l$items = items;
    final lOther$items = other.items;
    if (l$items.length != lOther$items.length) {
      return false;
    }
    for (int i = 0; i < l$items.length; i++) {
      final l$items$entry = l$items[i];
      final lOther$items$entry = lOther$items[i];
      if (l$items$entry != lOther$items$entry) {
        return false;
      }
    }
    final l$location = location;
    final lOther$location = other.location;
    if (l$location != lOther$location) {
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

extension UtilityExtension$Subscription$DeliveryChangeById$deliveryChangeById$stops
    on Subscription$DeliveryChangeById$deliveryChangeById$stops {
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops<
    Subscription$DeliveryChangeById$deliveryChangeById$stops
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops(
    Subscription$DeliveryChangeById$deliveryChangeById$stops instance,
    TRes Function(Subscription$DeliveryChangeById$deliveryChangeById$stops)
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops;

  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops;

  TRes call({
    String? instruction,
    List<Subscription$DeliveryChangeById$deliveryChangeById$stops$items>? items,
    Subscription$DeliveryChangeById$deliveryChangeById$stops$location? location,
    String? $__typename,
  });
  TRes items(
    Iterable<Subscription$DeliveryChangeById$deliveryChangeById$stops$items>
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$items<
          Subscription$DeliveryChangeById$deliveryChangeById$stops$items
        >
      >,
    )
    _fn,
  );
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$location<
    TRes
  >
  get location;
}

class _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChangeById$deliveryChangeById$stops _instance;

  final TRes Function(Subscription$DeliveryChangeById$deliveryChangeById$stops)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? instruction = _undefined,
    Object? items = _undefined,
    Object? location = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChangeById$deliveryChangeById$stops(
      instruction: instruction == _undefined
          ? _instance.instruction
          : (instruction as String?),
      items: items == _undefined || items == null
          ? _instance.items
          : (items
                as List<
                  Subscription$DeliveryChangeById$deliveryChangeById$stops$items
                >),
      location: location == _undefined || location == null
          ? _instance.location
          : (location
                as Subscription$DeliveryChangeById$deliveryChangeById$stops$location),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes items(
    Iterable<Subscription$DeliveryChangeById$deliveryChangeById$stops$items>
    Function(
      Iterable<
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$items<
          Subscription$DeliveryChangeById$deliveryChangeById$stops$items
        >
      >,
    )
    _fn,
  ) => call(
    items: _fn(
      _instance.items.map(
        (e) =>
            CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$items(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$location<
    TRes
  >
  get location {
    final local$location = _instance.location;
    return CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$location(
      local$location,
      (e) => call(location: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops(
    this._res,
  );

  TRes _res;

  call({
    String? instruction,
    List<Subscription$DeliveryChangeById$deliveryChangeById$stops$items>? items,
    Subscription$DeliveryChangeById$deliveryChangeById$stops$location? location,
    String? $__typename,
  }) => _res;

  items(_fn) => _res;

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$location<
    TRes
  >
  get location =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$location.stub(
        _res,
      );
}

class Subscription$DeliveryChangeById$deliveryChangeById$stops$items {
  Subscription$DeliveryChangeById$deliveryChangeById$stops$items({
    required this.name,
    required this.quantity,
    this.$__typename = 'Item',
  });

  factory Subscription$DeliveryChangeById$deliveryChangeById$stops$items.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$quantity = json['quantity'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChangeById$deliveryChangeById$stops$items(
      name: (l$name as String),
      quantity: (l$quantity as num).toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final String name;

  final double quantity;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$name = name;
    _resultData['name'] = l$name;
    final l$quantity = quantity;
    _resultData['quantity'] = l$quantity;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$quantity = quantity;
    final l$$__typename = $__typename;
    return Object.hashAll([l$name, l$quantity, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription$DeliveryChangeById$deliveryChangeById$stops$items ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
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

extension UtilityExtension$Subscription$DeliveryChangeById$deliveryChangeById$stops$items
    on Subscription$DeliveryChangeById$deliveryChangeById$stops$items {
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$items<
    Subscription$DeliveryChangeById$deliveryChangeById$stops$items
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$items(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$items<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$items(
    Subscription$DeliveryChangeById$deliveryChangeById$stops$items instance,
    TRes Function(
      Subscription$DeliveryChangeById$deliveryChangeById$stops$items,
    )
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops$items;

  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$items.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops$items;

  TRes call({String? name, double? quantity, String? $__typename});
}

class _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops$items<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$items<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops$items(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChangeById$deliveryChangeById$stops$items
  _instance;

  final TRes Function(
    Subscription$DeliveryChangeById$deliveryChangeById$stops$items,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? quantity = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChangeById$deliveryChangeById$stops$items(
      name: name == _undefined || name == null
          ? _instance.name
          : (name as String),
      quantity: quantity == _undefined || quantity == null
          ? _instance.quantity
          : (quantity as double),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops$items<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$items<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops$items(
    this._res,
  );

  TRes _res;

  call({String? name, double? quantity, String? $__typename}) => _res;
}

class Subscription$DeliveryChangeById$deliveryChangeById$stops$location {
  Subscription$DeliveryChangeById$deliveryChangeById$stops$location({
    required this.address,
    required this.coordinates,
    this.$__typename = 'Location',
  });

  factory Subscription$DeliveryChangeById$deliveryChangeById$stops$location.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$coordinates = json['coordinates'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChangeById$deliveryChangeById$stops$location(
      address: (l$address as String),
      coordinates: (l$coordinates as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String address;

  final List<double> coordinates;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$address = address;
    _resultData['address'] = l$address;
    final l$coordinates = coordinates;
    _resultData['coordinates'] = l$coordinates.map((e) => e).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$coordinates = coordinates;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$address,
      Object.hashAll(l$coordinates.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription$DeliveryChangeById$deliveryChangeById$stops$location ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$address = address;
    final lOther$address = other.address;
    if (l$address != lOther$address) {
      return false;
    }
    final l$coordinates = coordinates;
    final lOther$coordinates = other.coordinates;
    if (l$coordinates.length != lOther$coordinates.length) {
      return false;
    }
    for (int i = 0; i < l$coordinates.length; i++) {
      final l$coordinates$entry = l$coordinates[i];
      final lOther$coordinates$entry = lOther$coordinates[i];
      if (l$coordinates$entry != lOther$coordinates$entry) {
        return false;
      }
    }
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$DeliveryChangeById$deliveryChangeById$stops$location
    on Subscription$DeliveryChangeById$deliveryChangeById$stops$location {
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$location<
    Subscription$DeliveryChangeById$deliveryChangeById$stops$location
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$location(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$location<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$location(
    Subscription$DeliveryChangeById$deliveryChangeById$stops$location instance,
    TRes Function(
      Subscription$DeliveryChangeById$deliveryChangeById$stops$location,
    )
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops$location;

  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$location.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops$location;

  TRes call({String? address, List<double>? coordinates, String? $__typename});
}

class _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops$location<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$location<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops$location(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChangeById$deliveryChangeById$stops$location
  _instance;

  final TRes Function(
    Subscription$DeliveryChangeById$deliveryChangeById$stops$location,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address = _undefined,
    Object? coordinates = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChangeById$deliveryChangeById$stops$location(
      address: address == _undefined || address == null
          ? _instance.address
          : (address as String),
      coordinates: coordinates == _undefined || coordinates == null
          ? _instance.coordinates
          : (coordinates as List<double>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops$location<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$stops$location<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$stops$location(
    this._res,
  );

  TRes _res;

  call({String? address, List<double>? coordinates, String? $__typename}) =>
      _res;
}

class Subscription$DeliveryChangeById$deliveryChangeById$user {
  Subscription$DeliveryChangeById$deliveryChangeById$user({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.$__typename = 'User',
  });

  factory Subscription$DeliveryChangeById$deliveryChangeById$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$email = json['email'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChangeById$deliveryChangeById$user(
      id: (l$id as String),
      firstName: (l$firstName as String),
      lastName: (l$lastName as String),
      email: (l$email as String),
      phoneNumber: (l$phoneNumber as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String firstName;

  final String lastName;

  final String email;

  final String? phoneNumber;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$firstName = firstName;
    _resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    _resultData['lastName'] = l$lastName;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$phoneNumber = phoneNumber;
    _resultData['phoneNumber'] = l$phoneNumber;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$email = email;
    final l$phoneNumber = phoneNumber;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$firstName,
      l$lastName,
      l$email,
      l$phoneNumber,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChangeById$deliveryChangeById$user ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$phoneNumber = phoneNumber;
    final lOther$phoneNumber = other.phoneNumber;
    if (l$phoneNumber != lOther$phoneNumber) {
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

extension UtilityExtension$Subscription$DeliveryChangeById$deliveryChangeById$user
    on Subscription$DeliveryChangeById$deliveryChangeById$user {
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$user<
    Subscription$DeliveryChangeById$deliveryChangeById$user
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$user(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$user<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$user(
    Subscription$DeliveryChangeById$deliveryChangeById$user instance,
    TRes Function(Subscription$DeliveryChangeById$deliveryChangeById$user) then,
  ) = _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$user;

  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$user.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$user;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$user<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$user<TRes> {
  _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$user(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChangeById$deliveryChangeById$user _instance;

  final TRes Function(Subscription$DeliveryChangeById$deliveryChangeById$user)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? email = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChangeById$deliveryChangeById$user(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      firstName: firstName == _undefined || firstName == null
          ? _instance.firstName
          : (firstName as String),
      lastName: lastName == _undefined || lastName == null
          ? _instance.lastName
          : (lastName as String),
      email: email == _undefined || email == null
          ? _instance.email
          : (email as String),
      phoneNumber: phoneNumber == _undefined
          ? _instance.phoneNumber
          : (phoneNumber as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$user<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$user<TRes> {
  _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$user(
    this._res,
  );

  TRes _res;

  call({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? $__typename,
  }) => _res;
}

class Subscription$DeliveryChangeById$deliveryChangeById$accounts {
  Subscription$DeliveryChangeById$deliveryChangeById$accounts({
    required this.accountName,
    required this.accountNumber,
    required this.bankName,
    required this.externalReference,
    required this.status,
    required this.createdAt,
    required this.expiresAt,
    this.$__typename = 'Account',
  });

  factory Subscription$DeliveryChangeById$deliveryChangeById$accounts.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$accountName = json['accountName'];
    final l$accountNumber = json['accountNumber'];
    final l$bankName = json['bankName'];
    final l$externalReference = json['externalReference'];
    final l$status = json['status'];
    final l$createdAt = json['createdAt'];
    final l$expiresAt = json['expiresAt'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChangeById$deliveryChangeById$accounts(
      accountName: (l$accountName as String),
      accountNumber: (l$accountNumber as String),
      bankName: (l$bankName as String),
      externalReference: (l$externalReference as String),
      status: fromJson$Enum$AccountStatus((l$status as String)),
      createdAt: (l$createdAt as String),
      expiresAt: (l$expiresAt as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String accountName;

  final String accountNumber;

  final String bankName;

  final String externalReference;

  final Enum$AccountStatus status;

  final String createdAt;

  final String expiresAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$accountName = accountName;
    _resultData['accountName'] = l$accountName;
    final l$accountNumber = accountNumber;
    _resultData['accountNumber'] = l$accountNumber;
    final l$bankName = bankName;
    _resultData['bankName'] = l$bankName;
    final l$externalReference = externalReference;
    _resultData['externalReference'] = l$externalReference;
    final l$status = status;
    _resultData['status'] = toJson$Enum$AccountStatus(l$status);
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$expiresAt = expiresAt;
    _resultData['expiresAt'] = l$expiresAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$accountName = accountName;
    final l$accountNumber = accountNumber;
    final l$bankName = bankName;
    final l$externalReference = externalReference;
    final l$status = status;
    final l$createdAt = createdAt;
    final l$expiresAt = expiresAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$accountName,
      l$accountNumber,
      l$bankName,
      l$externalReference,
      l$status,
      l$createdAt,
      l$expiresAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$DeliveryChangeById$deliveryChangeById$accounts ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$accountName = accountName;
    final lOther$accountName = other.accountName;
    if (l$accountName != lOther$accountName) {
      return false;
    }
    final l$accountNumber = accountNumber;
    final lOther$accountNumber = other.accountNumber;
    if (l$accountNumber != lOther$accountNumber) {
      return false;
    }
    final l$bankName = bankName;
    final lOther$bankName = other.bankName;
    if (l$bankName != lOther$bankName) {
      return false;
    }
    final l$externalReference = externalReference;
    final lOther$externalReference = other.externalReference;
    if (l$externalReference != lOther$externalReference) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$expiresAt = expiresAt;
    final lOther$expiresAt = other.expiresAt;
    if (l$expiresAt != lOther$expiresAt) {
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

extension UtilityExtension$Subscription$DeliveryChangeById$deliveryChangeById$accounts
    on Subscription$DeliveryChangeById$deliveryChangeById$accounts {
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$accounts<
    Subscription$DeliveryChangeById$deliveryChangeById$accounts
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$accounts(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$accounts<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$accounts(
    Subscription$DeliveryChangeById$deliveryChangeById$accounts instance,
    TRes Function(Subscription$DeliveryChangeById$deliveryChangeById$accounts)
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$accounts;

  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$accounts.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$accounts;

  TRes call({
    String? accountName,
    String? accountNumber,
    String? bankName,
    String? externalReference,
    Enum$AccountStatus? status,
    String? createdAt,
    String? expiresAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$accounts<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$accounts<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$accounts(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChangeById$deliveryChangeById$accounts _instance;

  final TRes Function(
    Subscription$DeliveryChangeById$deliveryChangeById$accounts,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? accountName = _undefined,
    Object? accountNumber = _undefined,
    Object? bankName = _undefined,
    Object? externalReference = _undefined,
    Object? status = _undefined,
    Object? createdAt = _undefined,
    Object? expiresAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChangeById$deliveryChangeById$accounts(
      accountName: accountName == _undefined || accountName == null
          ? _instance.accountName
          : (accountName as String),
      accountNumber: accountNumber == _undefined || accountNumber == null
          ? _instance.accountNumber
          : (accountNumber as String),
      bankName: bankName == _undefined || bankName == null
          ? _instance.bankName
          : (bankName as String),
      externalReference:
          externalReference == _undefined || externalReference == null
          ? _instance.externalReference
          : (externalReference as String),
      status: status == _undefined || status == null
          ? _instance.status
          : (status as Enum$AccountStatus),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      expiresAt: expiresAt == _undefined || expiresAt == null
          ? _instance.expiresAt
          : (expiresAt as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$accounts<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$accounts<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$accounts(
    this._res,
  );

  TRes _res;

  call({
    String? accountName,
    String? accountNumber,
    String? bankName,
    String? externalReference,
    Enum$AccountStatus? status,
    String? createdAt,
    String? expiresAt,
    String? $__typename,
  }) => _res;
}

class Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer {
  Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer({
    required this.amount,
    required this.createdAt,
    required this.id,
    required this.partner,
    required this.partnerStatus,
    required this.updatedAt,
    required this.userStatus,
    this.$__typename = 'Offer',
  });

  factory Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$amount = json['amount'];
    final l$createdAt = json['createdAt'];
    final l$id = json['id'];
    final l$partner = json['partner'];
    final l$partnerStatus = json['partnerStatus'];
    final l$updatedAt = json['updatedAt'];
    final l$userStatus = json['userStatus'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer(
      amount: (l$amount as String),
      createdAt: (l$createdAt as String),
      id: (l$id as String),
      partner:
          Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner.fromJson(
            (l$partner as Map<String, dynamic>),
          ),
      partnerStatus: fromJson$Enum$OfferStatus((l$partnerStatus as String)),
      updatedAt: (l$updatedAt as String),
      userStatus: fromJson$Enum$OfferStatus((l$userStatus as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String amount;

  final String createdAt;

  final String id;

  final Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner
  partner;

  final Enum$OfferStatus partnerStatus;

  final String updatedAt;

  final Enum$OfferStatus userStatus;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$id = id;
    _resultData['id'] = l$id;
    final l$partner = partner;
    _resultData['partner'] = l$partner.toJson();
    final l$partnerStatus = partnerStatus;
    _resultData['partnerStatus'] = toJson$Enum$OfferStatus(l$partnerStatus);
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$userStatus = userStatus;
    _resultData['userStatus'] = toJson$Enum$OfferStatus(l$userStatus);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$createdAt = createdAt;
    final l$id = id;
    final l$partner = partner;
    final l$partnerStatus = partnerStatus;
    final l$updatedAt = updatedAt;
    final l$userStatus = userStatus;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$amount,
      l$createdAt,
      l$id,
      l$partner,
      l$partnerStatus,
      l$updatedAt,
      l$userStatus,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer ||
        runtimeType != other.runtimeType) {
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
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$partner = partner;
    final lOther$partner = other.partner;
    if (l$partner != lOther$partner) {
      return false;
    }
    final l$partnerStatus = partnerStatus;
    final lOther$partnerStatus = other.partnerStatus;
    if (l$partnerStatus != lOther$partnerStatus) {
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer
    on Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer {
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer<
    Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer(
    Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer instance,
    TRes Function(
      Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer,
    )
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer;

  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer;

  TRes call({
    String? amount,
    String? createdAt,
    String? id,
    Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner?
    partner,
    Enum$OfferStatus? partnerStatus,
    String? updatedAt,
    Enum$OfferStatus? userStatus,
    String? $__typename,
  });
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner<
    TRes
  >
  get partner;
}

class _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer
  _instance;

  final TRes Function(
    Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? amount = _undefined,
    Object? createdAt = _undefined,
    Object? id = _undefined,
    Object? partner = _undefined,
    Object? partnerStatus = _undefined,
    Object? updatedAt = _undefined,
    Object? userStatus = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer(
      amount: amount == _undefined || amount == null
          ? _instance.amount
          : (amount as String),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      partner: partner == _undefined || partner == null
          ? _instance.partner
          : (partner
                as Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner),
      partnerStatus: partnerStatus == _undefined || partnerStatus == null
          ? _instance.partnerStatus
          : (partnerStatus as Enum$OfferStatus),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      userStatus: userStatus == _undefined || userStatus == null
          ? _instance.userStatus
          : (userStatus as Enum$OfferStatus),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner<
    TRes
  >
  get partner {
    final local$partner = _instance.partner;
    return CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner(
      local$partner,
      (e) => call(partner: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer(
    this._res,
  );

  TRes _res;

  call({
    String? amount,
    String? createdAt,
    String? id,
    Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner?
    partner,
    Enum$OfferStatus? partnerStatus,
    String? updatedAt,
    Enum$OfferStatus? userStatus,
    String? $__typename,
  }) => _res;

  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner<
    TRes
  >
  get partner =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner.stub(
        _res,
      );
}

class Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner {
  Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    required this.email,
    this.$__typename = 'User',
  });

  factory Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$phoneNumber = json['phoneNumber'];
    final l$email = json['email'];
    final l$$__typename = json['__typename'];
    return Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner(
      id: (l$id as String),
      firstName: (l$firstName as String),
      lastName: (l$lastName as String),
      phoneNumber: (l$phoneNumber as String?),
      email: (l$email as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String firstName;

  final String lastName;

  final String? phoneNumber;

  final String email;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$firstName = firstName;
    _resultData['firstName'] = l$firstName;
    final l$lastName = lastName;
    _resultData['lastName'] = l$lastName;
    final l$phoneNumber = phoneNumber;
    _resultData['phoneNumber'] = l$phoneNumber;
    final l$email = email;
    _resultData['email'] = l$email;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$phoneNumber = phoneNumber;
    final l$email = email;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$firstName,
      l$lastName,
      l$phoneNumber,
      l$email,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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
    final l$phoneNumber = phoneNumber;
    final lOther$phoneNumber = other.phoneNumber;
    if (l$phoneNumber != lOther$phoneNumber) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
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

extension UtilityExtension$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner
    on Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner {
  CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner<
    Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner
  >
  get copyWith =>
      CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner<
  TRes
> {
  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner(
    Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner
    instance,
    TRes Function(
      Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner,
    )
    then,
  ) = _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner;

  factory CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? email,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner<
          TRes
        > {
  _CopyWithImpl$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner(
    this._instance,
    this._then,
  );

  final Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner
  _instance;

  final TRes Function(
    Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? phoneNumber = _undefined,
    Object? email = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      firstName: firstName == _undefined || firstName == null
          ? _instance.firstName
          : (firstName as String),
      lastName: lastName == _undefined || lastName == null
          ? _instance.lastName
          : (lastName as String),
      phoneNumber: phoneNumber == _undefined
          ? _instance.phoneNumber
          : (phoneNumber as String?),
      email: email == _undefined || email == null
          ? _instance.email
          : (email as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner<
  TRes
>
    implements
        CopyWith$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner<
          TRes
        > {
  _CopyWithStubImpl$Subscription$DeliveryChangeById$deliveryChangeById$acceptedOffer$partner(
    this._res,
  );

  TRes _res;

  call({
    String? id,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? email,
    String? $__typename,
  }) => _res;
}
