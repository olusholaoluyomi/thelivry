import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetMessageByDm {
  factory Variables$Query$GetMessageByDm({required String dmId}) =>
      Variables$Query$GetMessageByDm._({r'dmId': dmId});

  Variables$Query$GetMessageByDm._(this._$data);

  factory Variables$Query$GetMessageByDm.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$dmId = data['dmId'];
    result$data['dmId'] = (l$dmId as String);
    return Variables$Query$GetMessageByDm._(result$data);
  }

  Map<String, dynamic> _$data;

  String get dmId => (_$data['dmId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$dmId = dmId;
    result$data['dmId'] = l$dmId;
    return result$data;
  }

  CopyWith$Variables$Query$GetMessageByDm<Variables$Query$GetMessageByDm>
  get copyWith => CopyWith$Variables$Query$GetMessageByDm(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetMessageByDm ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$dmId = dmId;
    final lOther$dmId = other.dmId;
    if (l$dmId != lOther$dmId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$dmId = dmId;
    return Object.hashAll([l$dmId]);
  }
}

abstract class CopyWith$Variables$Query$GetMessageByDm<TRes> {
  factory CopyWith$Variables$Query$GetMessageByDm(
    Variables$Query$GetMessageByDm instance,
    TRes Function(Variables$Query$GetMessageByDm) then,
  ) = _CopyWithImpl$Variables$Query$GetMessageByDm;

  factory CopyWith$Variables$Query$GetMessageByDm.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetMessageByDm;

  TRes call({String? dmId});
}

class _CopyWithImpl$Variables$Query$GetMessageByDm<TRes>
    implements CopyWith$Variables$Query$GetMessageByDm<TRes> {
  _CopyWithImpl$Variables$Query$GetMessageByDm(this._instance, this._then);

  final Variables$Query$GetMessageByDm _instance;

  final TRes Function(Variables$Query$GetMessageByDm) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? dmId = _undefined}) => _then(
    Variables$Query$GetMessageByDm._({
      ..._instance._$data,
      if (dmId != _undefined && dmId != null) 'dmId': (dmId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetMessageByDm<TRes>
    implements CopyWith$Variables$Query$GetMessageByDm<TRes> {
  _CopyWithStubImpl$Variables$Query$GetMessageByDm(this._res);

  TRes _res;

  call({String? dmId}) => _res;
}

class Query$GetMessageByDm {
  Query$GetMessageByDm({
    required this.getMessageByDm,
    this.$__typename = 'Query',
  });

  factory Query$GetMessageByDm.fromJson(Map<String, dynamic> json) {
    final l$getMessageByDm = json['getMessageByDm'];
    final l$$__typename = json['__typename'];
    return Query$GetMessageByDm(
      getMessageByDm: (l$getMessageByDm as List<dynamic>)
          .map(
            (e) => Query$GetMessageByDm$getMessageByDm.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetMessageByDm$getMessageByDm> getMessageByDm;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getMessageByDm = getMessageByDm;
    _resultData['getMessageByDm'] = l$getMessageByDm
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getMessageByDm = getMessageByDm;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$getMessageByDm.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMessageByDm || runtimeType != other.runtimeType) {
      return false;
    }
    final l$getMessageByDm = getMessageByDm;
    final lOther$getMessageByDm = other.getMessageByDm;
    if (l$getMessageByDm.length != lOther$getMessageByDm.length) {
      return false;
    }
    for (int i = 0; i < l$getMessageByDm.length; i++) {
      final l$getMessageByDm$entry = l$getMessageByDm[i];
      final lOther$getMessageByDm$entry = lOther$getMessageByDm[i];
      if (l$getMessageByDm$entry != lOther$getMessageByDm$entry) {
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

extension UtilityExtension$Query$GetMessageByDm on Query$GetMessageByDm {
  CopyWith$Query$GetMessageByDm<Query$GetMessageByDm> get copyWith =>
      CopyWith$Query$GetMessageByDm(this, (i) => i);
}

abstract class CopyWith$Query$GetMessageByDm<TRes> {
  factory CopyWith$Query$GetMessageByDm(
    Query$GetMessageByDm instance,
    TRes Function(Query$GetMessageByDm) then,
  ) = _CopyWithImpl$Query$GetMessageByDm;

  factory CopyWith$Query$GetMessageByDm.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMessageByDm;

  TRes call({
    List<Query$GetMessageByDm$getMessageByDm>? getMessageByDm,
    String? $__typename,
  });
  TRes getMessageByDm(
    Iterable<Query$GetMessageByDm$getMessageByDm> Function(
      Iterable<
        CopyWith$Query$GetMessageByDm$getMessageByDm<
          Query$GetMessageByDm$getMessageByDm
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$GetMessageByDm<TRes>
    implements CopyWith$Query$GetMessageByDm<TRes> {
  _CopyWithImpl$Query$GetMessageByDm(this._instance, this._then);

  final Query$GetMessageByDm _instance;

  final TRes Function(Query$GetMessageByDm) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getMessageByDm = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMessageByDm(
      getMessageByDm: getMessageByDm == _undefined || getMessageByDm == null
          ? _instance.getMessageByDm
          : (getMessageByDm as List<Query$GetMessageByDm$getMessageByDm>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes getMessageByDm(
    Iterable<Query$GetMessageByDm$getMessageByDm> Function(
      Iterable<
        CopyWith$Query$GetMessageByDm$getMessageByDm<
          Query$GetMessageByDm$getMessageByDm
        >
      >,
    )
    _fn,
  ) => call(
    getMessageByDm: _fn(
      _instance.getMessageByDm.map(
        (e) => CopyWith$Query$GetMessageByDm$getMessageByDm(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetMessageByDm<TRes>
    implements CopyWith$Query$GetMessageByDm<TRes> {
  _CopyWithStubImpl$Query$GetMessageByDm(this._res);

  TRes _res;

  call({
    List<Query$GetMessageByDm$getMessageByDm>? getMessageByDm,
    String? $__typename,
  }) => _res;

  getMessageByDm(_fn) => _res;
}

const documentNodeQueryGetMessageByDm = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetMessageByDm'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'dmId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getMessageByDm'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'dmId'),
                value: VariableNode(name: NameNode(value: 'dmId')),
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
);
Query$GetMessageByDm _parserFn$Query$GetMessageByDm(
  Map<String, dynamic> data,
) => Query$GetMessageByDm.fromJson(data);
typedef OnQueryComplete$Query$GetMessageByDm =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetMessageByDm?);

class Options$Query$GetMessageByDm
    extends graphql.QueryOptions<Query$GetMessageByDm> {
  Options$Query$GetMessageByDm({
    String? operationName,
    required Variables$Query$GetMessageByDm variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetMessageByDm? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetMessageByDm? onComplete,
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
                 data == null ? null : _parserFn$Query$GetMessageByDm(data),
               ),
         onError: onError,
         document: documentNodeQueryGetMessageByDm,
         parserFn: _parserFn$Query$GetMessageByDm,
       );

  final OnQueryComplete$Query$GetMessageByDm? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetMessageByDm
    extends graphql.WatchQueryOptions<Query$GetMessageByDm> {
  WatchOptions$Query$GetMessageByDm({
    String? operationName,
    required Variables$Query$GetMessageByDm variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetMessageByDm? typedOptimisticResult,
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
         document: documentNodeQueryGetMessageByDm,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetMessageByDm,
       );
}

class FetchMoreOptions$Query$GetMessageByDm extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetMessageByDm({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetMessageByDm variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeQueryGetMessageByDm,
       );
}

extension ClientExtension$Query$GetMessageByDm on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetMessageByDm>> query$GetMessageByDm(
    Options$Query$GetMessageByDm options,
  ) async => await this.query(options);

  graphql.ObservableQuery<Query$GetMessageByDm> watchQuery$GetMessageByDm(
    WatchOptions$Query$GetMessageByDm options,
  ) => this.watchQuery(options);

  void writeQuery$GetMessageByDm({
    required Query$GetMessageByDm data,
    required Variables$Query$GetMessageByDm variables,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryGetMessageByDm),
      variables: variables.toJson(),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetMessageByDm? readQuery$GetMessageByDm({
    required Variables$Query$GetMessageByDm variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryGetMessageByDm),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetMessageByDm.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetMessageByDm> useQuery$GetMessageByDm(
  Options$Query$GetMessageByDm options,
) => graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetMessageByDm> useWatchQuery$GetMessageByDm(
  WatchOptions$Query$GetMessageByDm options,
) => graphql_flutter.useWatchQuery(options);

class Query$GetMessageByDm$Widget
    extends graphql_flutter.Query<Query$GetMessageByDm> {
  Query$GetMessageByDm$Widget({
    widgets.Key? key,
    required Options$Query$GetMessageByDm options,
    required graphql_flutter.QueryBuilder<Query$GetMessageByDm> builder,
  }) : super(key: key, options: options, builder: builder);
}

class Query$GetMessageByDm$getMessageByDm {
  Query$GetMessageByDm$getMessageByDm({
    required this.id,
    this.message,
    this.readIds,
    required this.createdAt,
    required this.updatedAt,
    this.attachment,
    required this.sender,
    this.$__typename = 'ChatMessage',
  });

  factory Query$GetMessageByDm$getMessageByDm.fromJson(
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
    return Query$GetMessageByDm$getMessageByDm(
      id: (l$id as String),
      message: (l$message as String?),
      readIds: (l$readIds as List<dynamic>?)
          ?.map((e) => (e as String))
          .toList(),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      attachment: l$attachment == null
          ? null
          : Query$GetMessageByDm$getMessageByDm$attachment.fromJson(
              (l$attachment as Map<String, dynamic>),
            ),
      sender: Query$GetMessageByDm$getMessageByDm$sender.fromJson(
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

  final Query$GetMessageByDm$getMessageByDm$attachment? attachment;

  final Query$GetMessageByDm$getMessageByDm$sender sender;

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
    if (other is! Query$GetMessageByDm$getMessageByDm ||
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

extension UtilityExtension$Query$GetMessageByDm$getMessageByDm
    on Query$GetMessageByDm$getMessageByDm {
  CopyWith$Query$GetMessageByDm$getMessageByDm<
    Query$GetMessageByDm$getMessageByDm
  >
  get copyWith => CopyWith$Query$GetMessageByDm$getMessageByDm(this, (i) => i);
}

abstract class CopyWith$Query$GetMessageByDm$getMessageByDm<TRes> {
  factory CopyWith$Query$GetMessageByDm$getMessageByDm(
    Query$GetMessageByDm$getMessageByDm instance,
    TRes Function(Query$GetMessageByDm$getMessageByDm) then,
  ) = _CopyWithImpl$Query$GetMessageByDm$getMessageByDm;

  factory CopyWith$Query$GetMessageByDm$getMessageByDm.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMessageByDm$getMessageByDm;

  TRes call({
    String? id,
    String? message,
    List<String>? readIds,
    String? createdAt,
    String? updatedAt,
    Query$GetMessageByDm$getMessageByDm$attachment? attachment,
    Query$GetMessageByDm$getMessageByDm$sender? sender,
    String? $__typename,
  });
  CopyWith$Query$GetMessageByDm$getMessageByDm$attachment<TRes> get attachment;
  CopyWith$Query$GetMessageByDm$getMessageByDm$sender<TRes> get sender;
}

class _CopyWithImpl$Query$GetMessageByDm$getMessageByDm<TRes>
    implements CopyWith$Query$GetMessageByDm$getMessageByDm<TRes> {
  _CopyWithImpl$Query$GetMessageByDm$getMessageByDm(this._instance, this._then);

  final Query$GetMessageByDm$getMessageByDm _instance;

  final TRes Function(Query$GetMessageByDm$getMessageByDm) _then;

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
    Query$GetMessageByDm$getMessageByDm(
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
          : (attachment as Query$GetMessageByDm$getMessageByDm$attachment?),
      sender: sender == _undefined || sender == null
          ? _instance.sender
          : (sender as Query$GetMessageByDm$getMessageByDm$sender),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetMessageByDm$getMessageByDm$attachment<TRes> get attachment {
    final local$attachment = _instance.attachment;
    return local$attachment == null
        ? CopyWith$Query$GetMessageByDm$getMessageByDm$attachment.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetMessageByDm$getMessageByDm$attachment(
            local$attachment,
            (e) => call(attachment: e),
          );
  }

  CopyWith$Query$GetMessageByDm$getMessageByDm$sender<TRes> get sender {
    final local$sender = _instance.sender;
    return CopyWith$Query$GetMessageByDm$getMessageByDm$sender(
      local$sender,
      (e) => call(sender: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetMessageByDm$getMessageByDm<TRes>
    implements CopyWith$Query$GetMessageByDm$getMessageByDm<TRes> {
  _CopyWithStubImpl$Query$GetMessageByDm$getMessageByDm(this._res);

  TRes _res;

  call({
    String? id,
    String? message,
    List<String>? readIds,
    String? createdAt,
    String? updatedAt,
    Query$GetMessageByDm$getMessageByDm$attachment? attachment,
    Query$GetMessageByDm$getMessageByDm$sender? sender,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetMessageByDm$getMessageByDm$attachment<TRes>
  get attachment =>
      CopyWith$Query$GetMessageByDm$getMessageByDm$attachment.stub(_res);

  CopyWith$Query$GetMessageByDm$getMessageByDm$sender<TRes> get sender =>
      CopyWith$Query$GetMessageByDm$getMessageByDm$sender.stub(_res);
}

class Query$GetMessageByDm$getMessageByDm$attachment {
  Query$GetMessageByDm$getMessageByDm$attachment({
    required this.fileUrl,
    required this.type,
    this.$__typename = 'Attachment',
  });

  factory Query$GetMessageByDm$getMessageByDm$attachment.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$fileUrl = json['fileUrl'];
    final l$type = json['type'];
    final l$$__typename = json['__typename'];
    return Query$GetMessageByDm$getMessageByDm$attachment(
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
    if (other is! Query$GetMessageByDm$getMessageByDm$attachment ||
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

extension UtilityExtension$Query$GetMessageByDm$getMessageByDm$attachment
    on Query$GetMessageByDm$getMessageByDm$attachment {
  CopyWith$Query$GetMessageByDm$getMessageByDm$attachment<
    Query$GetMessageByDm$getMessageByDm$attachment
  >
  get copyWith =>
      CopyWith$Query$GetMessageByDm$getMessageByDm$attachment(this, (i) => i);
}

abstract class CopyWith$Query$GetMessageByDm$getMessageByDm$attachment<TRes> {
  factory CopyWith$Query$GetMessageByDm$getMessageByDm$attachment(
    Query$GetMessageByDm$getMessageByDm$attachment instance,
    TRes Function(Query$GetMessageByDm$getMessageByDm$attachment) then,
  ) = _CopyWithImpl$Query$GetMessageByDm$getMessageByDm$attachment;

  factory CopyWith$Query$GetMessageByDm$getMessageByDm$attachment.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetMessageByDm$getMessageByDm$attachment;

  TRes call({
    List<String>? fileUrl,
    Enum$ChatAttachmentType? type,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetMessageByDm$getMessageByDm$attachment<TRes>
    implements CopyWith$Query$GetMessageByDm$getMessageByDm$attachment<TRes> {
  _CopyWithImpl$Query$GetMessageByDm$getMessageByDm$attachment(
    this._instance,
    this._then,
  );

  final Query$GetMessageByDm$getMessageByDm$attachment _instance;

  final TRes Function(Query$GetMessageByDm$getMessageByDm$attachment) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? fileUrl = _undefined,
    Object? type = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMessageByDm$getMessageByDm$attachment(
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

class _CopyWithStubImpl$Query$GetMessageByDm$getMessageByDm$attachment<TRes>
    implements CopyWith$Query$GetMessageByDm$getMessageByDm$attachment<TRes> {
  _CopyWithStubImpl$Query$GetMessageByDm$getMessageByDm$attachment(this._res);

  TRes _res;

  call({
    List<String>? fileUrl,
    Enum$ChatAttachmentType? type,
    String? $__typename,
  }) => _res;
}

class Query$GetMessageByDm$getMessageByDm$sender {
  Query$GetMessageByDm$getMessageByDm$sender({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    this.$__typename = 'User',
  });

  factory Query$GetMessageByDm$getMessageByDm$sender.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Query$GetMessageByDm$getMessageByDm$sender(
      id: (l$id as String),
      email: (l$email as String),
      firstName: (l$firstName as String),
      lastName: (l$lastName as String),
      phoneNumber: (l$phoneNumber as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String email;

  final String firstName;

  final String lastName;

  final String? phoneNumber;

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
    final l$phoneNumber = phoneNumber;
    _resultData['phoneNumber'] = l$phoneNumber;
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
    final l$phoneNumber = phoneNumber;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$email,
      l$firstName,
      l$lastName,
      l$phoneNumber,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMessageByDm$getMessageByDm$sender ||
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

extension UtilityExtension$Query$GetMessageByDm$getMessageByDm$sender
    on Query$GetMessageByDm$getMessageByDm$sender {
  CopyWith$Query$GetMessageByDm$getMessageByDm$sender<
    Query$GetMessageByDm$getMessageByDm$sender
  >
  get copyWith =>
      CopyWith$Query$GetMessageByDm$getMessageByDm$sender(this, (i) => i);
}

abstract class CopyWith$Query$GetMessageByDm$getMessageByDm$sender<TRes> {
  factory CopyWith$Query$GetMessageByDm$getMessageByDm$sender(
    Query$GetMessageByDm$getMessageByDm$sender instance,
    TRes Function(Query$GetMessageByDm$getMessageByDm$sender) then,
  ) = _CopyWithImpl$Query$GetMessageByDm$getMessageByDm$sender;

  factory CopyWith$Query$GetMessageByDm$getMessageByDm$sender.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMessageByDm$getMessageByDm$sender;

  TRes call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetMessageByDm$getMessageByDm$sender<TRes>
    implements CopyWith$Query$GetMessageByDm$getMessageByDm$sender<TRes> {
  _CopyWithImpl$Query$GetMessageByDm$getMessageByDm$sender(
    this._instance,
    this._then,
  );

  final Query$GetMessageByDm$getMessageByDm$sender _instance;

  final TRes Function(Query$GetMessageByDm$getMessageByDm$sender) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMessageByDm$getMessageByDm$sender(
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
      phoneNumber: phoneNumber == _undefined
          ? _instance.phoneNumber
          : (phoneNumber as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetMessageByDm$getMessageByDm$sender<TRes>
    implements CopyWith$Query$GetMessageByDm$getMessageByDm$sender<TRes> {
  _CopyWithStubImpl$Query$GetMessageByDm$getMessageByDm$sender(this._res);

  TRes _res;

  call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? $__typename,
  }) => _res;
}

class Query$GetUserDeliveryDms {
  Query$GetUserDeliveryDms({
    required this.getUserDeliveryDms,
    this.$__typename = 'Query',
  });

  factory Query$GetUserDeliveryDms.fromJson(Map<String, dynamic> json) {
    final l$getUserDeliveryDms = json['getUserDeliveryDms'];
    final l$$__typename = json['__typename'];
    return Query$GetUserDeliveryDms(
      getUserDeliveryDms: (l$getUserDeliveryDms as List<dynamic>)
          .map(
            (e) => Query$GetUserDeliveryDms$getUserDeliveryDms.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetUserDeliveryDms$getUserDeliveryDms> getUserDeliveryDms;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getUserDeliveryDms = getUserDeliveryDms;
    _resultData['getUserDeliveryDms'] = l$getUserDeliveryDms
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getUserDeliveryDms = getUserDeliveryDms;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$getUserDeliveryDms.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetUserDeliveryDms ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getUserDeliveryDms = getUserDeliveryDms;
    final lOther$getUserDeliveryDms = other.getUserDeliveryDms;
    if (l$getUserDeliveryDms.length != lOther$getUserDeliveryDms.length) {
      return false;
    }
    for (int i = 0; i < l$getUserDeliveryDms.length; i++) {
      final l$getUserDeliveryDms$entry = l$getUserDeliveryDms[i];
      final lOther$getUserDeliveryDms$entry = lOther$getUserDeliveryDms[i];
      if (l$getUserDeliveryDms$entry != lOther$getUserDeliveryDms$entry) {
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

extension UtilityExtension$Query$GetUserDeliveryDms
    on Query$GetUserDeliveryDms {
  CopyWith$Query$GetUserDeliveryDms<Query$GetUserDeliveryDms> get copyWith =>
      CopyWith$Query$GetUserDeliveryDms(this, (i) => i);
}

abstract class CopyWith$Query$GetUserDeliveryDms<TRes> {
  factory CopyWith$Query$GetUserDeliveryDms(
    Query$GetUserDeliveryDms instance,
    TRes Function(Query$GetUserDeliveryDms) then,
  ) = _CopyWithImpl$Query$GetUserDeliveryDms;

  factory CopyWith$Query$GetUserDeliveryDms.stub(TRes res) =
      _CopyWithStubImpl$Query$GetUserDeliveryDms;

  TRes call({
    List<Query$GetUserDeliveryDms$getUserDeliveryDms>? getUserDeliveryDms,
    String? $__typename,
  });
  TRes getUserDeliveryDms(
    Iterable<Query$GetUserDeliveryDms$getUserDeliveryDms> Function(
      Iterable<
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms<
          Query$GetUserDeliveryDms$getUserDeliveryDms
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$GetUserDeliveryDms<TRes>
    implements CopyWith$Query$GetUserDeliveryDms<TRes> {
  _CopyWithImpl$Query$GetUserDeliveryDms(this._instance, this._then);

  final Query$GetUserDeliveryDms _instance;

  final TRes Function(Query$GetUserDeliveryDms) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getUserDeliveryDms = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetUserDeliveryDms(
      getUserDeliveryDms:
          getUserDeliveryDms == _undefined || getUserDeliveryDms == null
          ? _instance.getUserDeliveryDms
          : (getUserDeliveryDms
                as List<Query$GetUserDeliveryDms$getUserDeliveryDms>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes getUserDeliveryDms(
    Iterable<Query$GetUserDeliveryDms$getUserDeliveryDms> Function(
      Iterable<
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms<
          Query$GetUserDeliveryDms$getUserDeliveryDms
        >
      >,
    )
    _fn,
  ) => call(
    getUserDeliveryDms: _fn(
      _instance.getUserDeliveryDms.map(
        (e) =>
            CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetUserDeliveryDms<TRes>
    implements CopyWith$Query$GetUserDeliveryDms<TRes> {
  _CopyWithStubImpl$Query$GetUserDeliveryDms(this._res);

  TRes _res;

  call({
    List<Query$GetUserDeliveryDms$getUserDeliveryDms>? getUserDeliveryDms,
    String? $__typename,
  }) => _res;

  getUserDeliveryDms(_fn) => _res;
}

const documentNodeQueryGetUserDeliveryDms = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetUserDeliveryDms'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getUserDeliveryDms'),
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
Query$GetUserDeliveryDms _parserFn$Query$GetUserDeliveryDms(
  Map<String, dynamic> data,
) => Query$GetUserDeliveryDms.fromJson(data);
typedef OnQueryComplete$Query$GetUserDeliveryDms =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetUserDeliveryDms?);

class Options$Query$GetUserDeliveryDms
    extends graphql.QueryOptions<Query$GetUserDeliveryDms> {
  Options$Query$GetUserDeliveryDms({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetUserDeliveryDms? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetUserDeliveryDms? onComplete,
    graphql.OnQueryError? onError,
  }) : onCompleteWithParsed = onComplete,
       super(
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
                 data == null ? null : _parserFn$Query$GetUserDeliveryDms(data),
               ),
         onError: onError,
         document: documentNodeQueryGetUserDeliveryDms,
         parserFn: _parserFn$Query$GetUserDeliveryDms,
       );

  final OnQueryComplete$Query$GetUserDeliveryDms? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetUserDeliveryDms
    extends graphql.WatchQueryOptions<Query$GetUserDeliveryDms> {
  WatchOptions$Query$GetUserDeliveryDms({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetUserDeliveryDms? typedOptimisticResult,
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
         document: documentNodeQueryGetUserDeliveryDms,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetUserDeliveryDms,
       );
}

class FetchMoreOptions$Query$GetUserDeliveryDms
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetUserDeliveryDms({
    required graphql.UpdateQuery updateQuery,
  }) : super(
         updateQuery: updateQuery,
         document: documentNodeQueryGetUserDeliveryDms,
       );
}

extension ClientExtension$Query$GetUserDeliveryDms on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetUserDeliveryDms>>
  query$GetUserDeliveryDms([Options$Query$GetUserDeliveryDms? options]) async =>
      await this.query(options ?? Options$Query$GetUserDeliveryDms());

  graphql.ObservableQuery<Query$GetUserDeliveryDms>
  watchQuery$GetUserDeliveryDms([
    WatchOptions$Query$GetUserDeliveryDms? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$GetUserDeliveryDms());

  void writeQuery$GetUserDeliveryDms({
    required Query$GetUserDeliveryDms data,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetUserDeliveryDms,
      ),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetUserDeliveryDms? readQuery$GetUserDeliveryDms({
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetUserDeliveryDms,
        ),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetUserDeliveryDms.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetUserDeliveryDms>
useQuery$GetUserDeliveryDms([Options$Query$GetUserDeliveryDms? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetUserDeliveryDms());
graphql.ObservableQuery<Query$GetUserDeliveryDms>
useWatchQuery$GetUserDeliveryDms([
  WatchOptions$Query$GetUserDeliveryDms? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetUserDeliveryDms(),
);

class Query$GetUserDeliveryDms$Widget
    extends graphql_flutter.Query<Query$GetUserDeliveryDms> {
  Query$GetUserDeliveryDms$Widget({
    widgets.Key? key,
    Options$Query$GetUserDeliveryDms? options,
    required graphql_flutter.QueryBuilder<Query$GetUserDeliveryDms> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetUserDeliveryDms(),
         builder: builder,
       );
}

class Query$GetUserDeliveryDms$getUserDeliveryDms {
  Query$GetUserDeliveryDms$getUserDeliveryDms({
    required this.id,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
    this.delivery,
    required this.participants,
    this.lastMessage,
    this.$__typename = 'ChatDM',
  });

  factory Query$GetUserDeliveryDms$getUserDeliveryDms.fromJson(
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
    return Query$GetUserDeliveryDms$getUserDeliveryDms(
      id: (l$id as String),
      type: fromJson$Enum$ChatType((l$type as String)),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      delivery: l$delivery == null
          ? null
          : Query$GetUserDeliveryDms$getUserDeliveryDms$delivery.fromJson(
              (l$delivery as Map<String, dynamic>),
            ),
      participants: (l$participants as List<dynamic>)
          .map(
            (e) =>
                Query$GetUserDeliveryDms$getUserDeliveryDms$participants.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      lastMessage: l$lastMessage == null
          ? null
          : Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage.fromJson(
              (l$lastMessage as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Enum$ChatType type;

  final String createdAt;

  final String updatedAt;

  final Query$GetUserDeliveryDms$getUserDeliveryDms$delivery? delivery;

  final List<Query$GetUserDeliveryDms$getUserDeliveryDms$participants>
  participants;

  final Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage? lastMessage;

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
    if (other is! Query$GetUserDeliveryDms$getUserDeliveryDms ||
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

extension UtilityExtension$Query$GetUserDeliveryDms$getUserDeliveryDms
    on Query$GetUserDeliveryDms$getUserDeliveryDms {
  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms<
    Query$GetUserDeliveryDms$getUserDeliveryDms
  >
  get copyWith =>
      CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms(this, (i) => i);
}

abstract class CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms<TRes> {
  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms(
    Query$GetUserDeliveryDms$getUserDeliveryDms instance,
    TRes Function(Query$GetUserDeliveryDms$getUserDeliveryDms) then,
  ) = _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms;

  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms.stub(TRes res) =
      _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms;

  TRes call({
    String? id,
    Enum$ChatType? type,
    String? createdAt,
    String? updatedAt,
    Query$GetUserDeliveryDms$getUserDeliveryDms$delivery? delivery,
    List<Query$GetUserDeliveryDms$getUserDeliveryDms$participants>?
    participants,
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage? lastMessage,
    String? $__typename,
  });
  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery<TRes>
  get delivery;
  TRes participants(
    Iterable<Query$GetUserDeliveryDms$getUserDeliveryDms$participants> Function(
      Iterable<
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$participants<
          Query$GetUserDeliveryDms$getUserDeliveryDms$participants
        >
      >,
    )
    _fn,
  );
  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage<TRes>
  get lastMessage;
}

class _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms<TRes>
    implements CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms<TRes> {
  _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms(
    this._instance,
    this._then,
  );

  final Query$GetUserDeliveryDms$getUserDeliveryDms _instance;

  final TRes Function(Query$GetUserDeliveryDms$getUserDeliveryDms) _then;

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
    Query$GetUserDeliveryDms$getUserDeliveryDms(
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
          : (delivery as Query$GetUserDeliveryDms$getUserDeliveryDms$delivery?),
      participants: participants == _undefined || participants == null
          ? _instance.participants
          : (participants
                as List<
                  Query$GetUserDeliveryDms$getUserDeliveryDms$participants
                >),
      lastMessage: lastMessage == _undefined
          ? _instance.lastMessage
          : (lastMessage
                as Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery<TRes>
  get delivery {
    final local$delivery = _instance.delivery;
    return local$delivery == null
        ? CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery(
            local$delivery,
            (e) => call(delivery: e),
          );
  }

  TRes participants(
    Iterable<Query$GetUserDeliveryDms$getUserDeliveryDms$participants> Function(
      Iterable<
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$participants<
          Query$GetUserDeliveryDms$getUserDeliveryDms$participants
        >
      >,
    )
    _fn,
  ) => call(
    participants: _fn(
      _instance.participants.map(
        (e) =>
            CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$participants(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );

  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage<TRes>
  get lastMessage {
    final local$lastMessage = _instance.lastMessage;
    return local$lastMessage == null
        ? CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage(
            local$lastMessage,
            (e) => call(lastMessage: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms<TRes>
    implements CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms<TRes> {
  _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms(this._res);

  TRes _res;

  call({
    String? id,
    Enum$ChatType? type,
    String? createdAt,
    String? updatedAt,
    Query$GetUserDeliveryDms$getUserDeliveryDms$delivery? delivery,
    List<Query$GetUserDeliveryDms$getUserDeliveryDms$participants>?
    participants,
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage? lastMessage,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery<TRes>
  get delivery =>
      CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery.stub(_res);

  participants(_fn) => _res;

  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage<TRes>
  get lastMessage =>
      CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage.stub(
        _res,
      );
}

class Query$GetUserDeliveryDms$getUserDeliveryDms$delivery {
  Query$GetUserDeliveryDms$getUserDeliveryDms$delivery({
    required this.id,
    required this.deliveryId,
    required this.status,
    this.acceptedOffer,
    this.$__typename = 'Delivery',
  });

  factory Query$GetUserDeliveryDms$getUserDeliveryDms$delivery.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$deliveryId = json['deliveryId'];
    final l$status = json['status'];
    final l$acceptedOffer = json['acceptedOffer'];
    final l$$__typename = json['__typename'];
    return Query$GetUserDeliveryDms$getUserDeliveryDms$delivery(
      id: (l$id as String),
      deliveryId: (l$deliveryId as String),
      status: fromJson$Enum$DeliveryStatus((l$status as String)),
      acceptedOffer: l$acceptedOffer == null
          ? null
          : Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer.fromJson(
              (l$acceptedOffer as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String deliveryId;

  final Enum$DeliveryStatus status;

  final Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer?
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
    if (other is! Query$GetUserDeliveryDms$getUserDeliveryDms$delivery ||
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

extension UtilityExtension$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery
    on Query$GetUserDeliveryDms$getUserDeliveryDms$delivery {
  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery<
    Query$GetUserDeliveryDms$getUserDeliveryDms$delivery
  >
  get copyWith => CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery<
  TRes
> {
  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery(
    Query$GetUserDeliveryDms$getUserDeliveryDms$delivery instance,
    TRes Function(Query$GetUserDeliveryDms$getUserDeliveryDms$delivery) then,
  ) = _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery;

  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery;

  TRes call({
    String? id,
    String? deliveryId,
    Enum$DeliveryStatus? status,
    Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer?
    acceptedOffer,
    String? $__typename,
  });
  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer<
    TRes
  >
  get acceptedOffer;
}

class _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery<TRes>
    implements
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery<TRes> {
  _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery(
    this._instance,
    this._then,
  );

  final Query$GetUserDeliveryDms$getUserDeliveryDms$delivery _instance;

  final TRes Function(Query$GetUserDeliveryDms$getUserDeliveryDms$delivery)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? deliveryId = _undefined,
    Object? status = _undefined,
    Object? acceptedOffer = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetUserDeliveryDms$getUserDeliveryDms$delivery(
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
                as Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer<
    TRes
  >
  get acceptedOffer {
    final local$acceptedOffer = _instance.acceptedOffer;
    return local$acceptedOffer == null
        ? CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer(
            local$acceptedOffer,
            (e) => call(acceptedOffer: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery<
  TRes
>
    implements
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery<TRes> {
  _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery(
    this._res,
  );

  TRes _res;

  call({
    String? id,
    String? deliveryId,
    Enum$DeliveryStatus? status,
    Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer?
    acceptedOffer,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer<
    TRes
  >
  get acceptedOffer =>
      CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer.stub(
        _res,
      );
}

class Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer {
  Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer({
    required this.id,
    required this.amount,
    this.$__typename = 'Offer',
  });

  factory Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$amount = json['amount'];
    final l$$__typename = json['__typename'];
    return Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer(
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
            is! Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer ||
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

extension UtilityExtension$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer
    on Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer {
  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer<
    Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer
  >
  get copyWith =>
      CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer<
  TRes
> {
  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer(
    Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer instance,
    TRes Function(
      Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer,
    )
    then,
  ) = _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer;

  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer;

  TRes call({String? id, String? amount, String? $__typename});
}

class _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer<
  TRes
>
    implements
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer<
          TRes
        > {
  _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer(
    this._instance,
    this._then,
  );

  final Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer
  _instance;

  final TRes Function(
    Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? amount = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer(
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

class _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer<
  TRes
>
    implements
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer<
          TRes
        > {
  _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$delivery$acceptedOffer(
    this._res,
  );

  TRes _res;

  call({String? id, String? amount, String? $__typename}) => _res;
}

class Query$GetUserDeliveryDms$getUserDeliveryDms$participants {
  Query$GetUserDeliveryDms$getUserDeliveryDms$participants({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    this.$__typename = 'User',
  });

  factory Query$GetUserDeliveryDms$getUserDeliveryDms$participants.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Query$GetUserDeliveryDms$getUserDeliveryDms$participants(
      id: (l$id as String),
      email: (l$email as String),
      firstName: (l$firstName as String),
      lastName: (l$lastName as String),
      phoneNumber: (l$phoneNumber as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String email;

  final String firstName;

  final String lastName;

  final String? phoneNumber;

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
    final l$phoneNumber = phoneNumber;
    _resultData['phoneNumber'] = l$phoneNumber;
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
    final l$phoneNumber = phoneNumber;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$email,
      l$firstName,
      l$lastName,
      l$phoneNumber,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetUserDeliveryDms$getUserDeliveryDms$participants ||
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

extension UtilityExtension$Query$GetUserDeliveryDms$getUserDeliveryDms$participants
    on Query$GetUserDeliveryDms$getUserDeliveryDms$participants {
  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$participants<
    Query$GetUserDeliveryDms$getUserDeliveryDms$participants
  >
  get copyWith =>
      CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$participants(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$participants<
  TRes
> {
  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$participants(
    Query$GetUserDeliveryDms$getUserDeliveryDms$participants instance,
    TRes Function(Query$GetUserDeliveryDms$getUserDeliveryDms$participants)
    then,
  ) = _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$participants;

  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$participants.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$participants;

  TRes call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$participants<
  TRes
>
    implements
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$participants<
          TRes
        > {
  _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$participants(
    this._instance,
    this._then,
  );

  final Query$GetUserDeliveryDms$getUserDeliveryDms$participants _instance;

  final TRes Function(Query$GetUserDeliveryDms$getUserDeliveryDms$participants)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetUserDeliveryDms$getUserDeliveryDms$participants(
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
      phoneNumber: phoneNumber == _undefined
          ? _instance.phoneNumber
          : (phoneNumber as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$participants<
  TRes
>
    implements
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$participants<
          TRes
        > {
  _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$participants(
    this._res,
  );

  TRes _res;

  call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? $__typename,
  }) => _res;
}

class Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage {
  Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage({
    required this.id,
    this.message,
    this.readIds,
    required this.createdAt,
    required this.updatedAt,
    this.attachment,
    required this.sender,
    this.$__typename = 'ChatMessage',
  });

  factory Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage.fromJson(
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
    return Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage(
      id: (l$id as String),
      message: (l$message as String?),
      readIds: (l$readIds as List<dynamic>?)
          ?.map((e) => (e as String))
          .toList(),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      attachment: l$attachment == null
          ? null
          : Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment.fromJson(
              (l$attachment as Map<String, dynamic>),
            ),
      sender:
          Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender.fromJson(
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

  final Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment?
  attachment;

  final Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender sender;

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
    if (other is! Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage ||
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

extension UtilityExtension$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage
    on Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage {
  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage<
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage
  >
  get copyWith =>
      CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage<
  TRes
> {
  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage(
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage instance,
    TRes Function(Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage) then,
  ) = _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage;

  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage;

  TRes call({
    String? id,
    String? message,
    List<String>? readIds,
    String? createdAt,
    String? updatedAt,
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment?
    attachment,
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender? sender,
    String? $__typename,
  });
  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment<
    TRes
  >
  get attachment;
  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender<TRes>
  get sender;
}

class _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage<
  TRes
>
    implements
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage<TRes> {
  _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage(
    this._instance,
    this._then,
  );

  final Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage _instance;

  final TRes Function(Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage)
  _then;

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
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage(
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
                as Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment?),
      sender: sender == _undefined || sender == null
          ? _instance.sender
          : (sender
                as Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment<
    TRes
  >
  get attachment {
    final local$attachment = _instance.attachment;
    return local$attachment == null
        ? CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment(
            local$attachment,
            (e) => call(attachment: e),
          );
  }

  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender<TRes>
  get sender {
    final local$sender = _instance.sender;
    return CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender(
      local$sender,
      (e) => call(sender: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage<
  TRes
>
    implements
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage<TRes> {
  _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage(
    this._res,
  );

  TRes _res;

  call({
    String? id,
    String? message,
    List<String>? readIds,
    String? createdAt,
    String? updatedAt,
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment?
    attachment,
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender? sender,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment<
    TRes
  >
  get attachment =>
      CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment.stub(
        _res,
      );

  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender<TRes>
  get sender =>
      CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender.stub(
        _res,
      );
}

class Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment {
  Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment({
    required this.fileUrl,
    required this.type,
    this.$__typename = 'Attachment',
  });

  factory Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$fileUrl = json['fileUrl'];
    final l$type = json['type'];
    final l$$__typename = json['__typename'];
    return Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment(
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
            is! Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment ||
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

extension UtilityExtension$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment
    on Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment {
  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment<
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment
  >
  get copyWith =>
      CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment<
  TRes
> {
  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment(
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment instance,
    TRes Function(
      Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment,
    )
    then,
  ) = _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment;

  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment;

  TRes call({
    List<String>? fileUrl,
    Enum$ChatAttachmentType? type,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment<
  TRes
>
    implements
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment<
          TRes
        > {
  _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment(
    this._instance,
    this._then,
  );

  final Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment
  _instance;

  final TRes Function(
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? fileUrl = _undefined,
    Object? type = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment(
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

class _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment<
  TRes
>
    implements
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment<
          TRes
        > {
  _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$attachment(
    this._res,
  );

  TRes _res;

  call({
    List<String>? fileUrl,
    Enum$ChatAttachmentType? type,
    String? $__typename,
  }) => _res;
}

class Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender {
  Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    this.$__typename = 'User',
  });

  factory Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender(
      id: (l$id as String),
      email: (l$email as String),
      firstName: (l$firstName as String),
      lastName: (l$lastName as String),
      phoneNumber: (l$phoneNumber as String?),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String email;

  final String firstName;

  final String lastName;

  final String? phoneNumber;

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
    final l$phoneNumber = phoneNumber;
    _resultData['phoneNumber'] = l$phoneNumber;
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
    final l$phoneNumber = phoneNumber;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$email,
      l$firstName,
      l$lastName,
      l$phoneNumber,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender ||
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

extension UtilityExtension$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender
    on Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender {
  CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender<
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender
  >
  get copyWith =>
      CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender<
  TRes
> {
  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender(
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender instance,
    TRes Function(
      Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender,
    )
    then,
  ) = _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender;

  factory CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender;

  TRes call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender<
  TRes
>
    implements
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender<
          TRes
        > {
  _CopyWithImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender(
    this._instance,
    this._then,
  );

  final Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender
  _instance;

  final TRes Function(
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender(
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
      phoneNumber: phoneNumber == _undefined
          ? _instance.phoneNumber
          : (phoneNumber as String?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender<
  TRes
>
    implements
        CopyWith$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender<
          TRes
        > {
  _CopyWithStubImpl$Query$GetUserDeliveryDms$getUserDeliveryDms$lastMessage$sender(
    this._res,
  );

  TRes _res;

  call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? $__typename,
  }) => _res;
}
