import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$GetAllUserKyc {
  Query$GetAllUserKyc({
    required this.getAllUserKyc,
    this.$__typename = 'Query',
  });

  factory Query$GetAllUserKyc.fromJson(Map<String, dynamic> json) {
    final l$getAllUserKyc = json['getAllUserKyc'];
    final l$$__typename = json['__typename'];
    return Query$GetAllUserKyc(
      getAllUserKyc: (l$getAllUserKyc as List<dynamic>)
          .map(
            (e) => Query$GetAllUserKyc$getAllUserKyc.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetAllUserKyc$getAllUserKyc> getAllUserKyc;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getAllUserKyc = getAllUserKyc;
    _resultData['getAllUserKyc'] = l$getAllUserKyc
        .map((e) => e.toJson())
        .toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getAllUserKyc = getAllUserKyc;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$getAllUserKyc.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllUserKyc || runtimeType != other.runtimeType) {
      return false;
    }
    final l$getAllUserKyc = getAllUserKyc;
    final lOther$getAllUserKyc = other.getAllUserKyc;
    if (l$getAllUserKyc.length != lOther$getAllUserKyc.length) {
      return false;
    }
    for (int i = 0; i < l$getAllUserKyc.length; i++) {
      final l$getAllUserKyc$entry = l$getAllUserKyc[i];
      final lOther$getAllUserKyc$entry = lOther$getAllUserKyc[i];
      if (l$getAllUserKyc$entry != lOther$getAllUserKyc$entry) {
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

extension UtilityExtension$Query$GetAllUserKyc on Query$GetAllUserKyc {
  CopyWith$Query$GetAllUserKyc<Query$GetAllUserKyc> get copyWith =>
      CopyWith$Query$GetAllUserKyc(this, (i) => i);
}

abstract class CopyWith$Query$GetAllUserKyc<TRes> {
  factory CopyWith$Query$GetAllUserKyc(
    Query$GetAllUserKyc instance,
    TRes Function(Query$GetAllUserKyc) then,
  ) = _CopyWithImpl$Query$GetAllUserKyc;

  factory CopyWith$Query$GetAllUserKyc.stub(TRes res) =
      _CopyWithStubImpl$Query$GetAllUserKyc;

  TRes call({
    List<Query$GetAllUserKyc$getAllUserKyc>? getAllUserKyc,
    String? $__typename,
  });
  TRes getAllUserKyc(
    Iterable<Query$GetAllUserKyc$getAllUserKyc> Function(
      Iterable<
        CopyWith$Query$GetAllUserKyc$getAllUserKyc<
          Query$GetAllUserKyc$getAllUserKyc
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$GetAllUserKyc<TRes>
    implements CopyWith$Query$GetAllUserKyc<TRes> {
  _CopyWithImpl$Query$GetAllUserKyc(this._instance, this._then);

  final Query$GetAllUserKyc _instance;

  final TRes Function(Query$GetAllUserKyc) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getAllUserKyc = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllUserKyc(
      getAllUserKyc: getAllUserKyc == _undefined || getAllUserKyc == null
          ? _instance.getAllUserKyc
          : (getAllUserKyc as List<Query$GetAllUserKyc$getAllUserKyc>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes getAllUserKyc(
    Iterable<Query$GetAllUserKyc$getAllUserKyc> Function(
      Iterable<
        CopyWith$Query$GetAllUserKyc$getAllUserKyc<
          Query$GetAllUserKyc$getAllUserKyc
        >
      >,
    )
    _fn,
  ) => call(
    getAllUserKyc: _fn(
      _instance.getAllUserKyc.map(
        (e) => CopyWith$Query$GetAllUserKyc$getAllUserKyc(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetAllUserKyc<TRes>
    implements CopyWith$Query$GetAllUserKyc<TRes> {
  _CopyWithStubImpl$Query$GetAllUserKyc(this._res);

  TRes _res;

  call({
    List<Query$GetAllUserKyc$getAllUserKyc>? getAllUserKyc,
    String? $__typename,
  }) => _res;

  getAllUserKyc(_fn) => _res;
}

const documentNodeQueryGetAllUserKyc = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetAllUserKyc'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getAllUserKyc'),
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
                  name: NameNode(value: 'createdAt'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'expiryDate'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'idNumber'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'isVerified'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'issueDate'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'photoUrl'),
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
                  name: NameNode(value: 'updatedAt'),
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
Query$GetAllUserKyc _parserFn$Query$GetAllUserKyc(Map<String, dynamic> data) =>
    Query$GetAllUserKyc.fromJson(data);
typedef OnQueryComplete$Query$GetAllUserKyc =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetAllUserKyc?);

class Options$Query$GetAllUserKyc
    extends graphql.QueryOptions<Query$GetAllUserKyc> {
  Options$Query$GetAllUserKyc({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetAllUserKyc? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetAllUserKyc? onComplete,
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
                 data == null ? null : _parserFn$Query$GetAllUserKyc(data),
               ),
         onError: onError,
         document: documentNodeQueryGetAllUserKyc,
         parserFn: _parserFn$Query$GetAllUserKyc,
       );

  final OnQueryComplete$Query$GetAllUserKyc? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetAllUserKyc
    extends graphql.WatchQueryOptions<Query$GetAllUserKyc> {
  WatchOptions$Query$GetAllUserKyc({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetAllUserKyc? typedOptimisticResult,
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
         document: documentNodeQueryGetAllUserKyc,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetAllUserKyc,
       );
}

class FetchMoreOptions$Query$GetAllUserKyc extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetAllUserKyc({
    required graphql.UpdateQuery updateQuery,
  }) : super(
         updateQuery: updateQuery,
         document: documentNodeQueryGetAllUserKyc,
       );
}

extension ClientExtension$Query$GetAllUserKyc on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetAllUserKyc>> query$GetAllUserKyc([
    Options$Query$GetAllUserKyc? options,
  ]) async => await this.query(options ?? Options$Query$GetAllUserKyc());

  graphql.ObservableQuery<Query$GetAllUserKyc> watchQuery$GetAllUserKyc([
    WatchOptions$Query$GetAllUserKyc? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$GetAllUserKyc());

  void writeQuery$GetAllUserKyc({
    required Query$GetAllUserKyc data,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryGetAllUserKyc),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetAllUserKyc? readQuery$GetAllUserKyc({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryGetAllUserKyc),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetAllUserKyc.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetAllUserKyc> useQuery$GetAllUserKyc([
  Options$Query$GetAllUserKyc? options,
]) => graphql_flutter.useQuery(options ?? Options$Query$GetAllUserKyc());
graphql.ObservableQuery<Query$GetAllUserKyc> useWatchQuery$GetAllUserKyc([
  WatchOptions$Query$GetAllUserKyc? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetAllUserKyc(),
);

class Query$GetAllUserKyc$Widget
    extends graphql_flutter.Query<Query$GetAllUserKyc> {
  Query$GetAllUserKyc$Widget({
    widgets.Key? key,
    Options$Query$GetAllUserKyc? options,
    required graphql_flutter.QueryBuilder<Query$GetAllUserKyc> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetAllUserKyc(),
         builder: builder,
       );
}

class Query$GetAllUserKyc$getAllUserKyc {
  Query$GetAllUserKyc$getAllUserKyc({
    required this.id,
    required this.createdAt,
    required this.expiryDate,
    this.idNumber,
    required this.isVerified,
    required this.issueDate,
    required this.photoUrl,
    required this.type,
    required this.updatedAt,
    this.$__typename = 'KYC',
  });

  factory Query$GetAllUserKyc$getAllUserKyc.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$createdAt = json['createdAt'];
    final l$expiryDate = json['expiryDate'];
    final l$idNumber = json['idNumber'];
    final l$isVerified = json['isVerified'];
    final l$issueDate = json['issueDate'];
    final l$photoUrl = json['photoUrl'];
    final l$type = json['type'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$GetAllUserKyc$getAllUserKyc(
      id: (l$id as String),
      createdAt: (l$createdAt as String),
      expiryDate: (l$expiryDate as String),
      idNumber: (l$idNumber as String?),
      isVerified: (l$isVerified as bool),
      issueDate: (l$issueDate as String),
      photoUrl: (l$photoUrl as List<dynamic>)
          .map((e) => (e as String))
          .toList(),
      type: fromJson$Enum$IDType((l$type as String)),
      updatedAt: (l$updatedAt as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String createdAt;

  final String expiryDate;

  final String? idNumber;

  final bool isVerified;

  final String issueDate;

  final List<String> photoUrl;

  final Enum$IDType type;

  final String updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$createdAt = createdAt;
    _resultData['createdAt'] = l$createdAt;
    final l$expiryDate = expiryDate;
    _resultData['expiryDate'] = l$expiryDate;
    final l$idNumber = idNumber;
    _resultData['idNumber'] = l$idNumber;
    final l$isVerified = isVerified;
    _resultData['isVerified'] = l$isVerified;
    final l$issueDate = issueDate;
    _resultData['issueDate'] = l$issueDate;
    final l$photoUrl = photoUrl;
    _resultData['photoUrl'] = l$photoUrl.map((e) => e).toList();
    final l$type = type;
    _resultData['type'] = toJson$Enum$IDType(l$type);
    final l$updatedAt = updatedAt;
    _resultData['updatedAt'] = l$updatedAt;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$createdAt = createdAt;
    final l$expiryDate = expiryDate;
    final l$idNumber = idNumber;
    final l$isVerified = isVerified;
    final l$issueDate = issueDate;
    final l$photoUrl = photoUrl;
    final l$type = type;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$createdAt,
      l$expiryDate,
      l$idNumber,
      l$isVerified,
      l$issueDate,
      Object.hashAll(l$photoUrl.map((v) => v)),
      l$type,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllUserKyc$getAllUserKyc ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$createdAt = createdAt;
    final lOther$createdAt = other.createdAt;
    if (l$createdAt != lOther$createdAt) {
      return false;
    }
    final l$expiryDate = expiryDate;
    final lOther$expiryDate = other.expiryDate;
    if (l$expiryDate != lOther$expiryDate) {
      return false;
    }
    final l$idNumber = idNumber;
    final lOther$idNumber = other.idNumber;
    if (l$idNumber != lOther$idNumber) {
      return false;
    }
    final l$isVerified = isVerified;
    final lOther$isVerified = other.isVerified;
    if (l$isVerified != lOther$isVerified) {
      return false;
    }
    final l$issueDate = issueDate;
    final lOther$issueDate = other.issueDate;
    if (l$issueDate != lOther$issueDate) {
      return false;
    }
    final l$photoUrl = photoUrl;
    final lOther$photoUrl = other.photoUrl;
    if (l$photoUrl.length != lOther$photoUrl.length) {
      return false;
    }
    for (int i = 0; i < l$photoUrl.length; i++) {
      final l$photoUrl$entry = l$photoUrl[i];
      final lOther$photoUrl$entry = lOther$photoUrl[i];
      if (l$photoUrl$entry != lOther$photoUrl$entry) {
        return false;
      }
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$updatedAt = updatedAt;
    final lOther$updatedAt = other.updatedAt;
    if (l$updatedAt != lOther$updatedAt) {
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

extension UtilityExtension$Query$GetAllUserKyc$getAllUserKyc
    on Query$GetAllUserKyc$getAllUserKyc {
  CopyWith$Query$GetAllUserKyc$getAllUserKyc<Query$GetAllUserKyc$getAllUserKyc>
  get copyWith => CopyWith$Query$GetAllUserKyc$getAllUserKyc(this, (i) => i);
}

abstract class CopyWith$Query$GetAllUserKyc$getAllUserKyc<TRes> {
  factory CopyWith$Query$GetAllUserKyc$getAllUserKyc(
    Query$GetAllUserKyc$getAllUserKyc instance,
    TRes Function(Query$GetAllUserKyc$getAllUserKyc) then,
  ) = _CopyWithImpl$Query$GetAllUserKyc$getAllUserKyc;

  factory CopyWith$Query$GetAllUserKyc$getAllUserKyc.stub(TRes res) =
      _CopyWithStubImpl$Query$GetAllUserKyc$getAllUserKyc;

  TRes call({
    String? id,
    String? createdAt,
    String? expiryDate,
    String? idNumber,
    bool? isVerified,
    String? issueDate,
    List<String>? photoUrl,
    Enum$IDType? type,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetAllUserKyc$getAllUserKyc<TRes>
    implements CopyWith$Query$GetAllUserKyc$getAllUserKyc<TRes> {
  _CopyWithImpl$Query$GetAllUserKyc$getAllUserKyc(this._instance, this._then);

  final Query$GetAllUserKyc$getAllUserKyc _instance;

  final TRes Function(Query$GetAllUserKyc$getAllUserKyc) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? createdAt = _undefined,
    Object? expiryDate = _undefined,
    Object? idNumber = _undefined,
    Object? isVerified = _undefined,
    Object? issueDate = _undefined,
    Object? photoUrl = _undefined,
    Object? type = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllUserKyc$getAllUserKyc(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      expiryDate: expiryDate == _undefined || expiryDate == null
          ? _instance.expiryDate
          : (expiryDate as String),
      idNumber: idNumber == _undefined
          ? _instance.idNumber
          : (idNumber as String?),
      isVerified: isVerified == _undefined || isVerified == null
          ? _instance.isVerified
          : (isVerified as bool),
      issueDate: issueDate == _undefined || issueDate == null
          ? _instance.issueDate
          : (issueDate as String),
      photoUrl: photoUrl == _undefined || photoUrl == null
          ? _instance.photoUrl
          : (photoUrl as List<String>),
      type: type == _undefined || type == null
          ? _instance.type
          : (type as Enum$IDType),
      updatedAt: updatedAt == _undefined || updatedAt == null
          ? _instance.updatedAt
          : (updatedAt as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetAllUserKyc$getAllUserKyc<TRes>
    implements CopyWith$Query$GetAllUserKyc$getAllUserKyc<TRes> {
  _CopyWithStubImpl$Query$GetAllUserKyc$getAllUserKyc(this._res);

  TRes _res;

  call({
    String? id,
    String? createdAt,
    String? expiryDate,
    String? idNumber,
    bool? isVerified,
    String? issueDate,
    List<String>? photoUrl,
    Enum$IDType? type,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}
