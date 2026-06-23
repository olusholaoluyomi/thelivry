import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Subscription$ChatChange {
  factory Variables$Subscription$ChatChange({required String userId}) =>
      Variables$Subscription$ChatChange._({r'userId': userId});

  Variables$Subscription$ChatChange._(this._$data);

  factory Variables$Subscription$ChatChange.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$userId = data['userId'];
    result$data['userId'] = (l$userId as String);
    return Variables$Subscription$ChatChange._(result$data);
  }

  Map<String, dynamic> _$data;

  String get userId => (_$data['userId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$userId = userId;
    result$data['userId'] = l$userId;
    return result$data;
  }

  CopyWith$Variables$Subscription$ChatChange<Variables$Subscription$ChatChange>
  get copyWith => CopyWith$Variables$Subscription$ChatChange(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Subscription$ChatChange ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (l$userId != lOther$userId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$userId = userId;
    return Object.hashAll([l$userId]);
  }
}

abstract class CopyWith$Variables$Subscription$ChatChange<TRes> {
  factory CopyWith$Variables$Subscription$ChatChange(
    Variables$Subscription$ChatChange instance,
    TRes Function(Variables$Subscription$ChatChange) then,
  ) = _CopyWithImpl$Variables$Subscription$ChatChange;

  factory CopyWith$Variables$Subscription$ChatChange.stub(TRes res) =
      _CopyWithStubImpl$Variables$Subscription$ChatChange;

  TRes call({String? userId});
}

class _CopyWithImpl$Variables$Subscription$ChatChange<TRes>
    implements CopyWith$Variables$Subscription$ChatChange<TRes> {
  _CopyWithImpl$Variables$Subscription$ChatChange(this._instance, this._then);

  final Variables$Subscription$ChatChange _instance;

  final TRes Function(Variables$Subscription$ChatChange) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? userId = _undefined}) => _then(
    Variables$Subscription$ChatChange._({
      ..._instance._$data,
      if (userId != _undefined && userId != null) 'userId': (userId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Subscription$ChatChange<TRes>
    implements CopyWith$Variables$Subscription$ChatChange<TRes> {
  _CopyWithStubImpl$Variables$Subscription$ChatChange(this._res);

  TRes _res;

  call({String? userId}) => _res;
}

class Subscription$ChatChange {
  Subscription$ChatChange({required this.chatChange});

  factory Subscription$ChatChange.fromJson(Map<String, dynamic> json) {
    final l$chatChange = json['chatChange'];
    return Subscription$ChatChange(
      chatChange: Subscription$ChatChange$chatChange.fromJson(
        (l$chatChange as Map<String, dynamic>),
      ),
    );
  }

  final Subscription$ChatChange$chatChange chatChange;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$chatChange = chatChange;
    _resultData['chatChange'] = l$chatChange.toJson();
    return _resultData;
  }

  @override
  int get hashCode {
    final l$chatChange = chatChange;
    return Object.hashAll([l$chatChange]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$ChatChange || runtimeType != other.runtimeType) {
      return false;
    }
    final l$chatChange = chatChange;
    final lOther$chatChange = other.chatChange;
    if (l$chatChange != lOther$chatChange) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$ChatChange on Subscription$ChatChange {
  CopyWith$Subscription$ChatChange<Subscription$ChatChange> get copyWith =>
      CopyWith$Subscription$ChatChange(this, (i) => i);
}

abstract class CopyWith$Subscription$ChatChange<TRes> {
  factory CopyWith$Subscription$ChatChange(
    Subscription$ChatChange instance,
    TRes Function(Subscription$ChatChange) then,
  ) = _CopyWithImpl$Subscription$ChatChange;

  factory CopyWith$Subscription$ChatChange.stub(TRes res) =
      _CopyWithStubImpl$Subscription$ChatChange;

  TRes call({Subscription$ChatChange$chatChange? chatChange});
  CopyWith$Subscription$ChatChange$chatChange<TRes> get chatChange;
}

class _CopyWithImpl$Subscription$ChatChange<TRes>
    implements CopyWith$Subscription$ChatChange<TRes> {
  _CopyWithImpl$Subscription$ChatChange(this._instance, this._then);

  final Subscription$ChatChange _instance;

  final TRes Function(Subscription$ChatChange) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? chatChange = _undefined}) => _then(
    Subscription$ChatChange(
      chatChange: chatChange == _undefined || chatChange == null
          ? _instance.chatChange
          : (chatChange as Subscription$ChatChange$chatChange),
    ),
  );

  CopyWith$Subscription$ChatChange$chatChange<TRes> get chatChange {
    final local$chatChange = _instance.chatChange;
    return CopyWith$Subscription$ChatChange$chatChange(
      local$chatChange,
      (e) => call(chatChange: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$ChatChange<TRes>
    implements CopyWith$Subscription$ChatChange<TRes> {
  _CopyWithStubImpl$Subscription$ChatChange(this._res);

  TRes _res;

  call({Subscription$ChatChange$chatChange? chatChange}) => _res;

  CopyWith$Subscription$ChatChange$chatChange<TRes> get chatChange =>
      CopyWith$Subscription$ChatChange$chatChange.stub(_res);
}

const documentNodeSubscriptionChatChange = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.subscription,
      name: NameNode(value: 'ChatChange'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'userId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'chatChange'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'userId'),
                value: VariableNode(name: NameNode(value: 'userId')),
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
                  name: NameNode(value: 'dm'),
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
                              name: NameNode(value: 'deliveryId'),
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
                              name: NameNode(value: 'acceptedOffer'),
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
                        name: NameNode(value: 'participants'),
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
                        name: NameNode(value: 'lastMessage'),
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
                              name: NameNode(value: 'message'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'readIds'),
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
                              name: NameNode(value: 'attachment'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: SelectionSetNode(
                                selections: [
                                  FieldNode(
                                    name: NameNode(value: 'fileUrl'),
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
                              name: NameNode(value: 'sender'),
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
                FieldNode(
                  name: NameNode(value: 'message'),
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
                        name: NameNode(value: 'message'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'readIds'),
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
                        name: NameNode(value: 'attachment'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'fileUrl'),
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
                        name: NameNode(value: 'sender'),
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
Subscription$ChatChange _parserFn$Subscription$ChatChange(
  Map<String, dynamic> data,
) => Subscription$ChatChange.fromJson(data);

class Options$Subscription$ChatChange
    extends graphql.SubscriptionOptions<Subscription$ChatChange> {
  Options$Subscription$ChatChange({
    String? operationName,
    required Variables$Subscription$ChatChange variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$ChatChange? typedOptimisticResult,
    graphql.Context? context,
  }) : super(
         variables: variables.toJson(),
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeSubscriptionChatChange,
         parserFn: _parserFn$Subscription$ChatChange,
       );
}

class WatchOptions$Subscription$ChatChange
    extends graphql.WatchQueryOptions<Subscription$ChatChange> {
  WatchOptions$Subscription$ChatChange({
    String? operationName,
    required Variables$Subscription$ChatChange variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Subscription$ChatChange? typedOptimisticResult,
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
         document: documentNodeSubscriptionChatChange,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Subscription$ChatChange,
       );
}

class FetchMoreOptions$Subscription$ChatChange
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Subscription$ChatChange({
    required graphql.UpdateQuery updateQuery,
    required Variables$Subscription$ChatChange variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeSubscriptionChatChange,
       );
}

extension ClientExtension$Subscription$ChatChange on graphql.GraphQLClient {
  Stream<graphql.QueryResult<Subscription$ChatChange>> subscribe$ChatChange(
    Options$Subscription$ChatChange options,
  ) => this.subscribe(options);

  graphql.ObservableQuery<Subscription$ChatChange> watchSubscription$ChatChange(
    WatchOptions$Subscription$ChatChange options,
  ) => this.watchQuery(options);
}

graphql.QueryResult<Subscription$ChatChange> useSubscription$ChatChange(
  Options$Subscription$ChatChange options,
) => graphql_flutter.useSubscription(options);

class Subscription$ChatChange$Widget
    extends graphql_flutter.Subscription<Subscription$ChatChange> {
  Subscription$ChatChange$Widget({
    widgets.Key? key,
    required Options$Subscription$ChatChange options,
    required graphql_flutter.SubscriptionBuilder<Subscription$ChatChange>
    builder,
    graphql_flutter.OnSubscriptionResult<Subscription$ChatChange>?
    onSubscriptionResult,
  }) : super(
         key: key,
         options: options,
         builder: builder,
         onSubscriptionResult: onSubscriptionResult,
       );
}

class Subscription$ChatChange$chatChange {
  Subscription$ChatChange$chatChange({
    required this.action,
    this.dm,
    this.message,
    this.$__typename = 'ChatSubOutput',
  });

  factory Subscription$ChatChange$chatChange.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$action = json['action'];
    final l$dm = json['dm'];
    final l$message = json['message'];
    final l$$__typename = json['__typename'];
    return Subscription$ChatChange$chatChange(
      action: fromJson$Enum$ChatActions((l$action as String)),
      dm: l$dm == null
          ? null
          : Subscription$ChatChange$chatChange$dm.fromJson(
              (l$dm as Map<String, dynamic>),
            ),
      message: l$message == null
          ? null
          : Subscription$ChatChange$chatChange$message.fromJson(
              (l$message as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final Enum$ChatActions action;

  final Subscription$ChatChange$chatChange$dm? dm;

  final Subscription$ChatChange$chatChange$message? message;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$action = action;
    _resultData['action'] = toJson$Enum$ChatActions(l$action);
    final l$dm = dm;
    _resultData['dm'] = l$dm?.toJson();
    final l$message = message;
    _resultData['message'] = l$message?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$action = action;
    final l$dm = dm;
    final l$message = message;
    final l$$__typename = $__typename;
    return Object.hashAll([l$action, l$dm, l$message, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$ChatChange$chatChange ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$action = action;
    final lOther$action = other.action;
    if (l$action != lOther$action) {
      return false;
    }
    final l$dm = dm;
    final lOther$dm = other.dm;
    if (l$dm != lOther$dm) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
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

extension UtilityExtension$Subscription$ChatChange$chatChange
    on Subscription$ChatChange$chatChange {
  CopyWith$Subscription$ChatChange$chatChange<
    Subscription$ChatChange$chatChange
  >
  get copyWith => CopyWith$Subscription$ChatChange$chatChange(this, (i) => i);
}

abstract class CopyWith$Subscription$ChatChange$chatChange<TRes> {
  factory CopyWith$Subscription$ChatChange$chatChange(
    Subscription$ChatChange$chatChange instance,
    TRes Function(Subscription$ChatChange$chatChange) then,
  ) = _CopyWithImpl$Subscription$ChatChange$chatChange;

  factory CopyWith$Subscription$ChatChange$chatChange.stub(TRes res) =
      _CopyWithStubImpl$Subscription$ChatChange$chatChange;

  TRes call({
    Enum$ChatActions? action,
    Subscription$ChatChange$chatChange$dm? dm,
    Subscription$ChatChange$chatChange$message? message,
    String? $__typename,
  });
  CopyWith$Subscription$ChatChange$chatChange$dm<TRes> get dm;
  CopyWith$Subscription$ChatChange$chatChange$message<TRes> get message;
}

class _CopyWithImpl$Subscription$ChatChange$chatChange<TRes>
    implements CopyWith$Subscription$ChatChange$chatChange<TRes> {
  _CopyWithImpl$Subscription$ChatChange$chatChange(this._instance, this._then);

  final Subscription$ChatChange$chatChange _instance;

  final TRes Function(Subscription$ChatChange$chatChange) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? action = _undefined,
    Object? dm = _undefined,
    Object? message = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$ChatChange$chatChange(
      action: action == _undefined || action == null
          ? _instance.action
          : (action as Enum$ChatActions),
      dm: dm == _undefined
          ? _instance.dm
          : (dm as Subscription$ChatChange$chatChange$dm?),
      message: message == _undefined
          ? _instance.message
          : (message as Subscription$ChatChange$chatChange$message?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Subscription$ChatChange$chatChange$dm<TRes> get dm {
    final local$dm = _instance.dm;
    return local$dm == null
        ? CopyWith$Subscription$ChatChange$chatChange$dm.stub(_then(_instance))
        : CopyWith$Subscription$ChatChange$chatChange$dm(
            local$dm,
            (e) => call(dm: e),
          );
  }

  CopyWith$Subscription$ChatChange$chatChange$message<TRes> get message {
    final local$message = _instance.message;
    return local$message == null
        ? CopyWith$Subscription$ChatChange$chatChange$message.stub(
            _then(_instance),
          )
        : CopyWith$Subscription$ChatChange$chatChange$message(
            local$message,
            (e) => call(message: e),
          );
  }
}

class _CopyWithStubImpl$Subscription$ChatChange$chatChange<TRes>
    implements CopyWith$Subscription$ChatChange$chatChange<TRes> {
  _CopyWithStubImpl$Subscription$ChatChange$chatChange(this._res);

  TRes _res;

  call({
    Enum$ChatActions? action,
    Subscription$ChatChange$chatChange$dm? dm,
    Subscription$ChatChange$chatChange$message? message,
    String? $__typename,
  }) => _res;

  CopyWith$Subscription$ChatChange$chatChange$dm<TRes> get dm =>
      CopyWith$Subscription$ChatChange$chatChange$dm.stub(_res);

  CopyWith$Subscription$ChatChange$chatChange$message<TRes> get message =>
      CopyWith$Subscription$ChatChange$chatChange$message.stub(_res);
}

class Subscription$ChatChange$chatChange$dm {
  Subscription$ChatChange$chatChange$dm({
    required this.id,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
    this.delivery,
    required this.participants,
    this.lastMessage,
    this.$__typename = 'ChatDM',
  });

  factory Subscription$ChatChange$chatChange$dm.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$type = json['type'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$delivery = json['delivery'];
    final l$participants = json['participants'];
    final l$lastMessage = json['lastMessage'];
    final l$$__typename = json['__typename'];
    return Subscription$ChatChange$chatChange$dm(
      id: (l$id as String),
      type: fromJson$Enum$ChatType((l$type as String)),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      delivery: l$delivery == null
          ? null
          : Subscription$ChatChange$chatChange$dm$delivery.fromJson(
              (l$delivery as Map<String, dynamic>),
            ),
      participants: (l$participants as List<dynamic>)
          .map(
            (e) => Subscription$ChatChange$chatChange$dm$participants.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      lastMessage: l$lastMessage == null
          ? null
          : Subscription$ChatChange$chatChange$dm$lastMessage.fromJson(
              (l$lastMessage as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Enum$ChatType type;

  final String createdAt;

  final String updatedAt;

  final Subscription$ChatChange$chatChange$dm$delivery? delivery;

  final List<Subscription$ChatChange$chatChange$dm$participants> participants;

  final Subscription$ChatChange$chatChange$dm$lastMessage? lastMessage;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$type = type;
    _resultData['type'] = toJson$Enum$ChatType(l$type);
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$delivery = delivery;
    _resultData['delivery'] = l$delivery?.toJson();
    final l$participants = participants;
    _resultData['participants'] = l$participants
        .map((e) => e.toJson())
        .toList();
    final l$lastMessage = lastMessage;
    _resultData['lastMessage'] = l$lastMessage?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$type = type;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$delivery = delivery;
    final l$participants = participants;
    final l$lastMessage = lastMessage;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$type,
      l$createdAt,
      l$updatedAt,
      l$delivery,
      Object.hashAll(l$participants.map((v) => v)),
      l$lastMessage,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$ChatChange$chatChange$dm ||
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
    final l$delivery = delivery;
    final lOther$delivery = other.delivery;
    if (l$delivery != lOther$delivery) {
      return false;
    }
    final l$participants = participants;
    final lOther$participants = other.participants;
    if (l$participants.length != lOther$participants.length) {
      return false;
    }
    for (int i = 0; i < l$participants.length; i++) {
      final l$participants$entry = l$participants[i];
      final lOther$participants$entry = lOther$participants[i];
      if (l$participants$entry != lOther$participants$entry) {
        return false;
      }
    }
    final l$lastMessage = lastMessage;
    final lOther$lastMessage = other.lastMessage;
    if (l$lastMessage != lOther$lastMessage) {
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

extension UtilityExtension$Subscription$ChatChange$chatChange$dm
    on Subscription$ChatChange$chatChange$dm {
  CopyWith$Subscription$ChatChange$chatChange$dm<
    Subscription$ChatChange$chatChange$dm
  >
  get copyWith =>
      CopyWith$Subscription$ChatChange$chatChange$dm(this, (i) => i);
}

abstract class CopyWith$Subscription$ChatChange$chatChange$dm<TRes> {
  factory CopyWith$Subscription$ChatChange$chatChange$dm(
    Subscription$ChatChange$chatChange$dm instance,
    TRes Function(Subscription$ChatChange$chatChange$dm) then,
  ) = _CopyWithImpl$Subscription$ChatChange$chatChange$dm;

  factory CopyWith$Subscription$ChatChange$chatChange$dm.stub(TRes res) =
      _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm;

  TRes call({
    String? id,
    Enum$ChatType? type,
    String? createdAt,
    String? updatedAt,
    Subscription$ChatChange$chatChange$dm$delivery? delivery,
    List<Subscription$ChatChange$chatChange$dm$participants>? participants,
    Subscription$ChatChange$chatChange$dm$lastMessage? lastMessage,
    String? $__typename,
  });
  CopyWith$Subscription$ChatChange$chatChange$dm$delivery<TRes> get delivery;
  TRes participants(
    Iterable<Subscription$ChatChange$chatChange$dm$participants> Function(
      Iterable<
        CopyWith$Subscription$ChatChange$chatChange$dm$participants<
          Subscription$ChatChange$chatChange$dm$participants
        >
      >,
    )
    _fn,
  );
  CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage<TRes>
  get lastMessage;
}

class _CopyWithImpl$Subscription$ChatChange$chatChange$dm<TRes>
    implements CopyWith$Subscription$ChatChange$chatChange$dm<TRes> {
  _CopyWithImpl$Subscription$ChatChange$chatChange$dm(
    this._instance,
    this._then,
  );

  final Subscription$ChatChange$chatChange$dm _instance;

  final TRes Function(Subscription$ChatChange$chatChange$dm) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? type = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? delivery = _undefined,
    Object? participants = _undefined,
    Object? lastMessage = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$ChatChange$chatChange$dm(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      type: type == _undefined || type == null
          ? _instance.type
          : (type as Enum$ChatType),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      delivery: delivery == _undefined
          ? _instance.delivery
          : (delivery as Subscription$ChatChange$chatChange$dm$delivery?),
      participants: participants == _undefined || participants == null
          ? _instance.participants
          : (participants
                as List<Subscription$ChatChange$chatChange$dm$participants>),
      lastMessage: lastMessage == _undefined
          ? _instance.lastMessage
          : (lastMessage as Subscription$ChatChange$chatChange$dm$lastMessage?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Subscription$ChatChange$chatChange$dm$delivery<TRes> get delivery {
    final local$delivery = _instance.delivery;
    return local$delivery == null
        ? CopyWith$Subscription$ChatChange$chatChange$dm$delivery.stub(
            _then(_instance),
          )
        : CopyWith$Subscription$ChatChange$chatChange$dm$delivery(
            local$delivery,
            (e) => call(delivery: e),
          );
  }

  TRes participants(
    Iterable<Subscription$ChatChange$chatChange$dm$participants> Function(
      Iterable<
        CopyWith$Subscription$ChatChange$chatChange$dm$participants<
          Subscription$ChatChange$chatChange$dm$participants
        >
      >,
    )
    _fn,
  ) => call(
    participants: _fn(
      _instance.participants.map(
        (e) => CopyWith$Subscription$ChatChange$chatChange$dm$participants(
          e,
          (i) => i,
        ),
      ),
    ).toList(),
  );

  CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage<TRes>
  get lastMessage {
    final local$lastMessage = _instance.lastMessage;
    return local$lastMessage == null
        ? CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage.stub(
            _then(_instance),
          )
        : CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage(
            local$lastMessage,
            (e) => call(lastMessage: e),
          );
  }
}

class _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm<TRes>
    implements CopyWith$Subscription$ChatChange$chatChange$dm<TRes> {
  _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm(this._res);

  TRes _res;

  call({
    String? id,
    Enum$ChatType? type,
    String? createdAt,
    String? updatedAt,
    Subscription$ChatChange$chatChange$dm$delivery? delivery,
    List<Subscription$ChatChange$chatChange$dm$participants>? participants,
    Subscription$ChatChange$chatChange$dm$lastMessage? lastMessage,
    String? $__typename,
  }) => _res;

  CopyWith$Subscription$ChatChange$chatChange$dm$delivery<TRes> get delivery =>
      CopyWith$Subscription$ChatChange$chatChange$dm$delivery.stub(_res);

  participants(_fn) => _res;

  CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage<TRes>
  get lastMessage =>
      CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage.stub(_res);
}

class Subscription$ChatChange$chatChange$dm$delivery {
  Subscription$ChatChange$chatChange$dm$delivery({
    required this.id,
    required this.deliveryId,
    required this.status,
    this.acceptedOffer,
    this.$__typename = 'Delivery',
  });

  factory Subscription$ChatChange$chatChange$dm$delivery.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$deliveryId = json['deliveryId'];
    final l$status = json['status'];
    final l$acceptedOffer = json['acceptedOffer'];
    final l$$__typename = json['__typename'];
    return Subscription$ChatChange$chatChange$dm$delivery(
      id: (l$id as String),
      deliveryId: (l$deliveryId as String),
      status: fromJson$Enum$DeliveryStatus((l$status as String)),
      acceptedOffer: l$acceptedOffer == null
          ? null
          : Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer.fromJson(
              (l$acceptedOffer as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String deliveryId;

  final Enum$DeliveryStatus status;

  final Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer?
  acceptedOffer;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$deliveryId = deliveryId;
    _resultData['deliveryId'] = l$deliveryId;
    final l$status = status;
    _resultData['status'] = toJson$Enum$DeliveryStatus(l$status);
    final l$acceptedOffer = acceptedOffer;
    _resultData['acceptedOffer'] = l$acceptedOffer?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$deliveryId = deliveryId;
    final l$status = status;
    final l$acceptedOffer = acceptedOffer;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$deliveryId,
      l$status,
      l$acceptedOffer,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$ChatChange$chatChange$dm$delivery ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$deliveryId = deliveryId;
    final lOther$deliveryId = other.deliveryId;
    if (l$deliveryId != lOther$deliveryId) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (l$status != lOther$status) {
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

extension UtilityExtension$Subscription$ChatChange$chatChange$dm$delivery
    on Subscription$ChatChange$chatChange$dm$delivery {
  CopyWith$Subscription$ChatChange$chatChange$dm$delivery<
    Subscription$ChatChange$chatChange$dm$delivery
  >
  get copyWith =>
      CopyWith$Subscription$ChatChange$chatChange$dm$delivery(this, (i) => i);
}

abstract class CopyWith$Subscription$ChatChange$chatChange$dm$delivery<TRes> {
  factory CopyWith$Subscription$ChatChange$chatChange$dm$delivery(
    Subscription$ChatChange$chatChange$dm$delivery instance,
    TRes Function(Subscription$ChatChange$chatChange$dm$delivery) then,
  ) = _CopyWithImpl$Subscription$ChatChange$chatChange$dm$delivery;

  factory CopyWith$Subscription$ChatChange$chatChange$dm$delivery.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$delivery;

  TRes call({
    String? id,
    String? deliveryId,
    Enum$DeliveryStatus? status,
    Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer? acceptedOffer,
    String? $__typename,
  });
  CopyWith$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer<TRes>
  get acceptedOffer;
}

class _CopyWithImpl$Subscription$ChatChange$chatChange$dm$delivery<TRes>
    implements CopyWith$Subscription$ChatChange$chatChange$dm$delivery<TRes> {
  _CopyWithImpl$Subscription$ChatChange$chatChange$dm$delivery(
    this._instance,
    this._then,
  );

  final Subscription$ChatChange$chatChange$dm$delivery _instance;

  final TRes Function(Subscription$ChatChange$chatChange$dm$delivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? deliveryId = _undefined,
    Object? status = _undefined,
    Object? acceptedOffer = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$ChatChange$chatChange$dm$delivery(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      deliveryId: deliveryId == _undefined || deliveryId == null
          ? _instance.deliveryId
          : (deliveryId as String),
      status: status == _undefined || status == null
          ? _instance.status
          : (status as Enum$DeliveryStatus),
      acceptedOffer: acceptedOffer == _undefined
          ? _instance.acceptedOffer
          : (acceptedOffer
                as Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer<TRes>
  get acceptedOffer {
    final local$acceptedOffer = _instance.acceptedOffer;
    return local$acceptedOffer == null
        ? CopyWith$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer.stub(
            _then(_instance),
          )
        : CopyWith$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer(
            local$acceptedOffer,
            (e) => call(acceptedOffer: e),
          );
  }
}

class _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$delivery<TRes>
    implements CopyWith$Subscription$ChatChange$chatChange$dm$delivery<TRes> {
  _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$delivery(this._res);

  TRes _res;

  call({
    String? id,
    String? deliveryId,
    Enum$DeliveryStatus? status,
    Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer? acceptedOffer,
    String? $__typename,
  }) => _res;

  CopyWith$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer<TRes>
  get acceptedOffer =>
      CopyWith$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer.stub(
        _res,
      );
}

class Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer {
  Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer({
    required this.id,
    required this.amount,
    this.$__typename = 'Offer',
  });

  factory Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$amount = json['amount'];
    final l$$__typename = json['__typename'];
    return Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer(
      id: (l$id as String),
      amount: (l$amount as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String amount;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$amount = amount;
    _resultData['amount'] = l$amount;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$amount = amount;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$amount, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer ||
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer
    on Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer {
  CopyWith$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer<
    Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer
  >
  get copyWith =>
      CopyWith$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer<
  TRes
> {
  factory CopyWith$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer(
    Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer instance,
    TRes Function(Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer)
    then,
  ) = _CopyWithImpl$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer;

  factory CopyWith$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer;

  TRes call({String? id, String? amount, String? $__typename});
}

class _CopyWithImpl$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer<
  TRes
>
    implements
        CopyWith$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer<
          TRes
        > {
  _CopyWithImpl$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer(
    this._instance,
    this._then,
  );

  final Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer _instance;

  final TRes Function(
    Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? amount = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      amount: amount == _undefined || amount == null
          ? _instance.amount
          : (amount as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer<
  TRes
>
    implements
        CopyWith$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer<
          TRes
        > {
  _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$delivery$acceptedOffer(
    this._res,
  );

  TRes _res;

  call({String? id, String? amount, String? $__typename}) => _res;
}

class Subscription$ChatChange$chatChange$dm$participants {
  Subscription$ChatChange$chatChange$dm$participants({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.$__typename = 'User',
  });

  factory Subscription$ChatChange$chatChange$dm$participants.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$email = json['email'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Subscription$ChatChange$chatChange$dm$participants(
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
    if (other is! Subscription$ChatChange$chatChange$dm$participants ||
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

extension UtilityExtension$Subscription$ChatChange$chatChange$dm$participants
    on Subscription$ChatChange$chatChange$dm$participants {
  CopyWith$Subscription$ChatChange$chatChange$dm$participants<
    Subscription$ChatChange$chatChange$dm$participants
  >
  get copyWith => CopyWith$Subscription$ChatChange$chatChange$dm$participants(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Subscription$ChatChange$chatChange$dm$participants<
  TRes
> {
  factory CopyWith$Subscription$ChatChange$chatChange$dm$participants(
    Subscription$ChatChange$chatChange$dm$participants instance,
    TRes Function(Subscription$ChatChange$chatChange$dm$participants) then,
  ) = _CopyWithImpl$Subscription$ChatChange$chatChange$dm$participants;

  factory CopyWith$Subscription$ChatChange$chatChange$dm$participants.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$participants;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$ChatChange$chatChange$dm$participants<TRes>
    implements
        CopyWith$Subscription$ChatChange$chatChange$dm$participants<TRes> {
  _CopyWithImpl$Subscription$ChatChange$chatChange$dm$participants(
    this._instance,
    this._then,
  );

  final Subscription$ChatChange$chatChange$dm$participants _instance;

  final TRes Function(Subscription$ChatChange$chatChange$dm$participants) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? email = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$ChatChange$chatChange$dm$participants(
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

class _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$participants<TRes>
    implements
        CopyWith$Subscription$ChatChange$chatChange$dm$participants<TRes> {
  _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$participants(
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

class Subscription$ChatChange$chatChange$dm$lastMessage {
  Subscription$ChatChange$chatChange$dm$lastMessage({
    required this.id,
    this.message,
    this.readIds,
    required this.createdAt,
    required this.updatedAt,
    this.attachment,
    required this.sender,
    this.$__typename = 'ChatMessage',
  });

  factory Subscription$ChatChange$chatChange$dm$lastMessage.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$message = json['message'];
    final l$readIds = json['readIds'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$attachment = json['attachment'];
    final l$sender = json['sender'];
    final l$$__typename = json['__typename'];
    return Subscription$ChatChange$chatChange$dm$lastMessage(
      id: (l$id as String),
      message: (l$message as String?),
      readIds: (l$readIds as List<dynamic>?)
          ?.map((e) => (e as String))
          .toList(),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      attachment: l$attachment == null
          ? null
          : Subscription$ChatChange$chatChange$dm$lastMessage$attachment.fromJson(
              (l$attachment as Map<String, dynamic>),
            ),
      sender: Subscription$ChatChange$chatChange$dm$lastMessage$sender.fromJson(
        (l$sender as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String? message;

  final List<String>? readIds;

  final String createdAt;

  final String updatedAt;

  final Subscription$ChatChange$chatChange$dm$lastMessage$attachment?
  attachment;

  final Subscription$ChatChange$chatChange$dm$lastMessage$sender sender;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$message = message;
    _resultData['message'] = l$message;
    final l$readIds = readIds;
    _resultData['readIds'] = l$readIds?.map((e) => e).toList();
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$attachment = attachment;
    _resultData['attachment'] = l$attachment?.toJson();
    final l$sender = sender;
    _resultData['sender'] = l$sender.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$message = message;
    final l$readIds = readIds;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$attachment = attachment;
    final l$sender = sender;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$message,
      l$readIds == null ? null : Object.hashAll(l$readIds.map((v) => v)),
      l$createdAt,
      l$updatedAt,
      l$attachment,
      l$sender,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$ChatChange$chatChange$dm$lastMessage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$readIds = readIds;
    final lOther$readIds = other.readIds;
    if (l$readIds != null && lOther$readIds != null) {
      if (l$readIds.length != lOther$readIds.length) {
        return false;
      }
      for (int i = 0; i < l$readIds.length; i++) {
        final l$readIds$entry = l$readIds[i];
        final lOther$readIds$entry = lOther$readIds[i];
        if (l$readIds$entry != lOther$readIds$entry) {
          return false;
        }
      }
    } else if (l$readIds != lOther$readIds) {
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
    final l$attachment = attachment;
    final lOther$attachment = other.attachment;
    if (l$attachment != lOther$attachment) {
      return false;
    }
    final l$sender = sender;
    final lOther$sender = other.sender;
    if (l$sender != lOther$sender) {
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

extension UtilityExtension$Subscription$ChatChange$chatChange$dm$lastMessage
    on Subscription$ChatChange$chatChange$dm$lastMessage {
  CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage<
    Subscription$ChatChange$chatChange$dm$lastMessage
  >
  get copyWith => CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage<
  TRes
> {
  factory CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage(
    Subscription$ChatChange$chatChange$dm$lastMessage instance,
    TRes Function(Subscription$ChatChange$chatChange$dm$lastMessage) then,
  ) = _CopyWithImpl$Subscription$ChatChange$chatChange$dm$lastMessage;

  factory CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$lastMessage;

  TRes call({
    String? id,
    String? message,
    List<String>? readIds,
    String? createdAt,
    String? updatedAt,
    Subscription$ChatChange$chatChange$dm$lastMessage$attachment? attachment,
    Subscription$ChatChange$chatChange$dm$lastMessage$sender? sender,
    String? $__typename,
  });
  CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$attachment<TRes>
  get attachment;
  CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$sender<TRes>
  get sender;
}

class _CopyWithImpl$Subscription$ChatChange$chatChange$dm$lastMessage<TRes>
    implements
        CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage<TRes> {
  _CopyWithImpl$Subscription$ChatChange$chatChange$dm$lastMessage(
    this._instance,
    this._then,
  );

  final Subscription$ChatChange$chatChange$dm$lastMessage _instance;

  final TRes Function(Subscription$ChatChange$chatChange$dm$lastMessage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? message = _undefined,
    Object? readIds = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? attachment = _undefined,
    Object? sender = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$ChatChange$chatChange$dm$lastMessage(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      message: message == _undefined ? _instance.message : (message as String?),
      readIds: readIds == _undefined
          ? _instance.readIds
          : (readIds as List<String>?),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      attachment: attachment == _undefined
          ? _instance.attachment
          : (attachment
                as Subscription$ChatChange$chatChange$dm$lastMessage$attachment?),
      sender: sender == _undefined || sender == null
          ? _instance.sender
          : (sender
                as Subscription$ChatChange$chatChange$dm$lastMessage$sender),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$attachment<TRes>
  get attachment {
    final local$attachment = _instance.attachment;
    return local$attachment == null
        ? CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$attachment.stub(
            _then(_instance),
          )
        : CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$attachment(
            local$attachment,
            (e) => call(attachment: e),
          );
  }

  CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$sender<TRes>
  get sender {
    final local$sender = _instance.sender;
    return CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$sender(
      local$sender,
      (e) => call(sender: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$lastMessage<TRes>
    implements
        CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage<TRes> {
  _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$lastMessage(
    this._res,
  );

  TRes _res;

  call({
    String? id,
    String? message,
    List<String>? readIds,
    String? createdAt,
    String? updatedAt,
    Subscription$ChatChange$chatChange$dm$lastMessage$attachment? attachment,
    Subscription$ChatChange$chatChange$dm$lastMessage$sender? sender,
    String? $__typename,
  }) => _res;

  CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$attachment<TRes>
  get attachment =>
      CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$attachment.stub(
        _res,
      );

  CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$sender<TRes>
  get sender =>
      CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$sender.stub(
        _res,
      );
}

class Subscription$ChatChange$chatChange$dm$lastMessage$attachment {
  Subscription$ChatChange$chatChange$dm$lastMessage$attachment({
    required this.fileUrl,
    required this.type,
    this.$__typename = 'Attachment',
  });

  factory Subscription$ChatChange$chatChange$dm$lastMessage$attachment.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$fileUrl = json['fileUrl'];
    final l$type = json['type'];
    final l$$__typename = json['__typename'];
    return Subscription$ChatChange$chatChange$dm$lastMessage$attachment(
      fileUrl: (l$fileUrl as List<dynamic>).map((e) => (e as String)).toList(),
      type: fromJson$Enum$ChatAttachmentType((l$type as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final List<String> fileUrl;

  final Enum$ChatAttachmentType type;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$fileUrl = fileUrl;
    _resultData['fileUrl'] = l$fileUrl.map((e) => e).toList();
    final l$type = type;
    _resultData['type'] = toJson$Enum$ChatAttachmentType(l$type);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$fileUrl = fileUrl;
    final l$type = type;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$fileUrl.map((v) => v)),
      l$type,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Subscription$ChatChange$chatChange$dm$lastMessage$attachment ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$fileUrl = fileUrl;
    final lOther$fileUrl = other.fileUrl;
    if (l$fileUrl.length != lOther$fileUrl.length) {
      return false;
    }
    for (int i = 0; i < l$fileUrl.length; i++) {
      final l$fileUrl$entry = l$fileUrl[i];
      final lOther$fileUrl$entry = lOther$fileUrl[i];
      if (l$fileUrl$entry != lOther$fileUrl$entry) {
        return false;
      }
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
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

extension UtilityExtension$Subscription$ChatChange$chatChange$dm$lastMessage$attachment
    on Subscription$ChatChange$chatChange$dm$lastMessage$attachment {
  CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$attachment<
    Subscription$ChatChange$chatChange$dm$lastMessage$attachment
  >
  get copyWith =>
      CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$attachment(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$attachment<
  TRes
> {
  factory CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$attachment(
    Subscription$ChatChange$chatChange$dm$lastMessage$attachment instance,
    TRes Function(Subscription$ChatChange$chatChange$dm$lastMessage$attachment)
    then,
  ) = _CopyWithImpl$Subscription$ChatChange$chatChange$dm$lastMessage$attachment;

  factory CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$attachment.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$lastMessage$attachment;

  TRes call({
    List<String>? fileUrl,
    Enum$ChatAttachmentType? type,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$ChatChange$chatChange$dm$lastMessage$attachment<
  TRes
>
    implements
        CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$attachment<
          TRes
        > {
  _CopyWithImpl$Subscription$ChatChange$chatChange$dm$lastMessage$attachment(
    this._instance,
    this._then,
  );

  final Subscription$ChatChange$chatChange$dm$lastMessage$attachment _instance;

  final TRes Function(
    Subscription$ChatChange$chatChange$dm$lastMessage$attachment,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? fileUrl = _undefined,
    Object? type = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$ChatChange$chatChange$dm$lastMessage$attachment(
      fileUrl: fileUrl == _undefined || fileUrl == null
          ? _instance.fileUrl
          : (fileUrl as List<String>),
      type: type == _undefined || type == null
          ? _instance.type
          : (type as Enum$ChatAttachmentType),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$lastMessage$attachment<
  TRes
>
    implements
        CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$attachment<
          TRes
        > {
  _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$lastMessage$attachment(
    this._res,
  );

  TRes _res;

  call({
    List<String>? fileUrl,
    Enum$ChatAttachmentType? type,
    String? $__typename,
  }) => _res;
}

class Subscription$ChatChange$chatChange$dm$lastMessage$sender {
  Subscription$ChatChange$chatChange$dm$lastMessage$sender({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.$__typename = 'User',
  });

  factory Subscription$ChatChange$chatChange$dm$lastMessage$sender.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$email = json['email'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Subscription$ChatChange$chatChange$dm$lastMessage$sender(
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
    if (other is! Subscription$ChatChange$chatChange$dm$lastMessage$sender ||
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

extension UtilityExtension$Subscription$ChatChange$chatChange$dm$lastMessage$sender
    on Subscription$ChatChange$chatChange$dm$lastMessage$sender {
  CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$sender<
    Subscription$ChatChange$chatChange$dm$lastMessage$sender
  >
  get copyWith =>
      CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$sender(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$sender<
  TRes
> {
  factory CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$sender(
    Subscription$ChatChange$chatChange$dm$lastMessage$sender instance,
    TRes Function(Subscription$ChatChange$chatChange$dm$lastMessage$sender)
    then,
  ) = _CopyWithImpl$Subscription$ChatChange$chatChange$dm$lastMessage$sender;

  factory CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$sender.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$lastMessage$sender;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$ChatChange$chatChange$dm$lastMessage$sender<
  TRes
>
    implements
        CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$sender<
          TRes
        > {
  _CopyWithImpl$Subscription$ChatChange$chatChange$dm$lastMessage$sender(
    this._instance,
    this._then,
  );

  final Subscription$ChatChange$chatChange$dm$lastMessage$sender _instance;

  final TRes Function(Subscription$ChatChange$chatChange$dm$lastMessage$sender)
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
    Subscription$ChatChange$chatChange$dm$lastMessage$sender(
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

class _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$lastMessage$sender<
  TRes
>
    implements
        CopyWith$Subscription$ChatChange$chatChange$dm$lastMessage$sender<
          TRes
        > {
  _CopyWithStubImpl$Subscription$ChatChange$chatChange$dm$lastMessage$sender(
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

class Subscription$ChatChange$chatChange$message {
  Subscription$ChatChange$chatChange$message({
    required this.id,
    this.message,
    this.readIds,
    required this.createdAt,
    required this.updatedAt,
    this.attachment,
    required this.sender,
    this.$__typename = 'ChatMessage',
  });

  factory Subscription$ChatChange$chatChange$message.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$message = json['message'];
    final l$readIds = json['readIds'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$attachment = json['attachment'];
    final l$sender = json['sender'];
    final l$$__typename = json['__typename'];
    return Subscription$ChatChange$chatChange$message(
      id: (l$id as String),
      message: (l$message as String?),
      readIds: (l$readIds as List<dynamic>?)
          ?.map((e) => (e as String))
          .toList(),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      attachment: l$attachment == null
          ? null
          : Subscription$ChatChange$chatChange$message$attachment.fromJson(
              (l$attachment as Map<String, dynamic>),
            ),
      sender: Subscription$ChatChange$chatChange$message$sender.fromJson(
        (l$sender as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String? message;

  final List<String>? readIds;

  final String createdAt;

  final String updatedAt;

  final Subscription$ChatChange$chatChange$message$attachment? attachment;

  final Subscription$ChatChange$chatChange$message$sender sender;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$message = message;
    _resultData['message'] = l$message;
    final l$readIds = readIds;
    _resultData['readIds'] = l$readIds?.map((e) => e).toList();
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$attachment = attachment;
    _resultData['attachment'] = l$attachment?.toJson();
    final l$sender = sender;
    _resultData['sender'] = l$sender.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$message = message;
    final l$readIds = readIds;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$attachment = attachment;
    final l$sender = sender;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$message,
      l$readIds == null ? null : Object.hashAll(l$readIds.map((v) => v)),
      l$createdAt,
      l$updatedAt,
      l$attachment,
      l$sender,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$ChatChange$chatChange$message ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (l$message != lOther$message) {
      return false;
    }
    final l$readIds = readIds;
    final lOther$readIds = other.readIds;
    if (l$readIds != null && lOther$readIds != null) {
      if (l$readIds.length != lOther$readIds.length) {
        return false;
      }
      for (int i = 0; i < l$readIds.length; i++) {
        final l$readIds$entry = l$readIds[i];
        final lOther$readIds$entry = lOther$readIds[i];
        if (l$readIds$entry != lOther$readIds$entry) {
          return false;
        }
      }
    } else if (l$readIds != lOther$readIds) {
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
    final l$attachment = attachment;
    final lOther$attachment = other.attachment;
    if (l$attachment != lOther$attachment) {
      return false;
    }
    final l$sender = sender;
    final lOther$sender = other.sender;
    if (l$sender != lOther$sender) {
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

extension UtilityExtension$Subscription$ChatChange$chatChange$message
    on Subscription$ChatChange$chatChange$message {
  CopyWith$Subscription$ChatChange$chatChange$message<
    Subscription$ChatChange$chatChange$message
  >
  get copyWith =>
      CopyWith$Subscription$ChatChange$chatChange$message(this, (i) => i);
}

abstract class CopyWith$Subscription$ChatChange$chatChange$message<TRes> {
  factory CopyWith$Subscription$ChatChange$chatChange$message(
    Subscription$ChatChange$chatChange$message instance,
    TRes Function(Subscription$ChatChange$chatChange$message) then,
  ) = _CopyWithImpl$Subscription$ChatChange$chatChange$message;

  factory CopyWith$Subscription$ChatChange$chatChange$message.stub(TRes res) =
      _CopyWithStubImpl$Subscription$ChatChange$chatChange$message;

  TRes call({
    String? id,
    String? message,
    List<String>? readIds,
    String? createdAt,
    String? updatedAt,
    Subscription$ChatChange$chatChange$message$attachment? attachment,
    Subscription$ChatChange$chatChange$message$sender? sender,
    String? $__typename,
  });
  CopyWith$Subscription$ChatChange$chatChange$message$attachment<TRes>
  get attachment;
  CopyWith$Subscription$ChatChange$chatChange$message$sender<TRes> get sender;
}

class _CopyWithImpl$Subscription$ChatChange$chatChange$message<TRes>
    implements CopyWith$Subscription$ChatChange$chatChange$message<TRes> {
  _CopyWithImpl$Subscription$ChatChange$chatChange$message(
    this._instance,
    this._then,
  );

  final Subscription$ChatChange$chatChange$message _instance;

  final TRes Function(Subscription$ChatChange$chatChange$message) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? message = _undefined,
    Object? readIds = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? attachment = _undefined,
    Object? sender = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$ChatChange$chatChange$message(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      message: message == _undefined ? _instance.message : (message as String?),
      readIds: readIds == _undefined
          ? _instance.readIds
          : (readIds as List<String>?),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      attachment: attachment == _undefined
          ? _instance.attachment
          : (attachment
                as Subscription$ChatChange$chatChange$message$attachment?),
      sender: sender == _undefined || sender == null
          ? _instance.sender
          : (sender as Subscription$ChatChange$chatChange$message$sender),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Subscription$ChatChange$chatChange$message$attachment<TRes>
  get attachment {
    final local$attachment = _instance.attachment;
    return local$attachment == null
        ? CopyWith$Subscription$ChatChange$chatChange$message$attachment.stub(
            _then(_instance),
          )
        : CopyWith$Subscription$ChatChange$chatChange$message$attachment(
            local$attachment,
            (e) => call(attachment: e),
          );
  }

  CopyWith$Subscription$ChatChange$chatChange$message$sender<TRes> get sender {
    final local$sender = _instance.sender;
    return CopyWith$Subscription$ChatChange$chatChange$message$sender(
      local$sender,
      (e) => call(sender: e),
    );
  }
}

class _CopyWithStubImpl$Subscription$ChatChange$chatChange$message<TRes>
    implements CopyWith$Subscription$ChatChange$chatChange$message<TRes> {
  _CopyWithStubImpl$Subscription$ChatChange$chatChange$message(this._res);

  TRes _res;

  call({
    String? id,
    String? message,
    List<String>? readIds,
    String? createdAt,
    String? updatedAt,
    Subscription$ChatChange$chatChange$message$attachment? attachment,
    Subscription$ChatChange$chatChange$message$sender? sender,
    String? $__typename,
  }) => _res;

  CopyWith$Subscription$ChatChange$chatChange$message$attachment<TRes>
  get attachment =>
      CopyWith$Subscription$ChatChange$chatChange$message$attachment.stub(_res);

  CopyWith$Subscription$ChatChange$chatChange$message$sender<TRes> get sender =>
      CopyWith$Subscription$ChatChange$chatChange$message$sender.stub(_res);
}

class Subscription$ChatChange$chatChange$message$attachment {
  Subscription$ChatChange$chatChange$message$attachment({
    required this.fileUrl,
    required this.type,
    this.$__typename = 'Attachment',
  });

  factory Subscription$ChatChange$chatChange$message$attachment.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$fileUrl = json['fileUrl'];
    final l$type = json['type'];
    final l$$__typename = json['__typename'];
    return Subscription$ChatChange$chatChange$message$attachment(
      fileUrl: (l$fileUrl as List<dynamic>).map((e) => (e as String)).toList(),
      type: fromJson$Enum$ChatAttachmentType((l$type as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final List<String> fileUrl;

  final Enum$ChatAttachmentType type;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$fileUrl = fileUrl;
    _resultData['fileUrl'] = l$fileUrl.map((e) => e).toList();
    final l$type = type;
    _resultData['type'] = toJson$Enum$ChatAttachmentType(l$type);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$fileUrl = fileUrl;
    final l$type = type;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$fileUrl.map((v) => v)),
      l$type,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Subscription$ChatChange$chatChange$message$attachment ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$fileUrl = fileUrl;
    final lOther$fileUrl = other.fileUrl;
    if (l$fileUrl.length != lOther$fileUrl.length) {
      return false;
    }
    for (int i = 0; i < l$fileUrl.length; i++) {
      final l$fileUrl$entry = l$fileUrl[i];
      final lOther$fileUrl$entry = lOther$fileUrl[i];
      if (l$fileUrl$entry != lOther$fileUrl$entry) {
        return false;
      }
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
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

extension UtilityExtension$Subscription$ChatChange$chatChange$message$attachment
    on Subscription$ChatChange$chatChange$message$attachment {
  CopyWith$Subscription$ChatChange$chatChange$message$attachment<
    Subscription$ChatChange$chatChange$message$attachment
  >
  get copyWith =>
      CopyWith$Subscription$ChatChange$chatChange$message$attachment(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Subscription$ChatChange$chatChange$message$attachment<
  TRes
> {
  factory CopyWith$Subscription$ChatChange$chatChange$message$attachment(
    Subscription$ChatChange$chatChange$message$attachment instance,
    TRes Function(Subscription$ChatChange$chatChange$message$attachment) then,
  ) = _CopyWithImpl$Subscription$ChatChange$chatChange$message$attachment;

  factory CopyWith$Subscription$ChatChange$chatChange$message$attachment.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$ChatChange$chatChange$message$attachment;

  TRes call({
    List<String>? fileUrl,
    Enum$ChatAttachmentType? type,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$ChatChange$chatChange$message$attachment<TRes>
    implements
        CopyWith$Subscription$ChatChange$chatChange$message$attachment<TRes> {
  _CopyWithImpl$Subscription$ChatChange$chatChange$message$attachment(
    this._instance,
    this._then,
  );

  final Subscription$ChatChange$chatChange$message$attachment _instance;

  final TRes Function(Subscription$ChatChange$chatChange$message$attachment)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? fileUrl = _undefined,
    Object? type = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$ChatChange$chatChange$message$attachment(
      fileUrl: fileUrl == _undefined || fileUrl == null
          ? _instance.fileUrl
          : (fileUrl as List<String>),
      type: type == _undefined || type == null
          ? _instance.type
          : (type as Enum$ChatAttachmentType),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Subscription$ChatChange$chatChange$message$attachment<
  TRes
>
    implements
        CopyWith$Subscription$ChatChange$chatChange$message$attachment<TRes> {
  _CopyWithStubImpl$Subscription$ChatChange$chatChange$message$attachment(
    this._res,
  );

  TRes _res;

  call({
    List<String>? fileUrl,
    Enum$ChatAttachmentType? type,
    String? $__typename,
  }) => _res;
}

class Subscription$ChatChange$chatChange$message$sender {
  Subscription$ChatChange$chatChange$message$sender({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.$__typename = 'User',
  });

  factory Subscription$ChatChange$chatChange$message$sender.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$email = json['email'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Subscription$ChatChange$chatChange$message$sender(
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
    if (other is! Subscription$ChatChange$chatChange$message$sender ||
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

extension UtilityExtension$Subscription$ChatChange$chatChange$message$sender
    on Subscription$ChatChange$chatChange$message$sender {
  CopyWith$Subscription$ChatChange$chatChange$message$sender<
    Subscription$ChatChange$chatChange$message$sender
  >
  get copyWith => CopyWith$Subscription$ChatChange$chatChange$message$sender(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Subscription$ChatChange$chatChange$message$sender<
  TRes
> {
  factory CopyWith$Subscription$ChatChange$chatChange$message$sender(
    Subscription$ChatChange$chatChange$message$sender instance,
    TRes Function(Subscription$ChatChange$chatChange$message$sender) then,
  ) = _CopyWithImpl$Subscription$ChatChange$chatChange$message$sender;

  factory CopyWith$Subscription$ChatChange$chatChange$message$sender.stub(
    TRes res,
  ) = _CopyWithStubImpl$Subscription$ChatChange$chatChange$message$sender;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? $__typename,
  });
}

class _CopyWithImpl$Subscription$ChatChange$chatChange$message$sender<TRes>
    implements
        CopyWith$Subscription$ChatChange$chatChange$message$sender<TRes> {
  _CopyWithImpl$Subscription$ChatChange$chatChange$message$sender(
    this._instance,
    this._then,
  );

  final Subscription$ChatChange$chatChange$message$sender _instance;

  final TRes Function(Subscription$ChatChange$chatChange$message$sender) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? email = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Subscription$ChatChange$chatChange$message$sender(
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

class _CopyWithStubImpl$Subscription$ChatChange$chatChange$message$sender<TRes>
    implements
        CopyWith$Subscription$ChatChange$chatChange$message$sender<TRes> {
  _CopyWithStubImpl$Subscription$ChatChange$chatChange$message$sender(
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
