import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$CreateKyc {
  factory Variables$Mutation$CreateKyc({
    required Input$CreateKycInput createKycInput,
  }) => Variables$Mutation$CreateKyc._({r'createKycInput': createKycInput});

  Variables$Mutation$CreateKyc._(this._$data);

  factory Variables$Mutation$CreateKyc.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$createKycInput = data['createKycInput'];
    result$data['createKycInput'] = Input$CreateKycInput.fromJson(
      (l$createKycInput as Map<String, dynamic>),
    );
    return Variables$Mutation$CreateKyc._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CreateKycInput get createKycInput =>
      (_$data['createKycInput'] as Input$CreateKycInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$createKycInput = createKycInput;
    result$data['createKycInput'] = l$createKycInput.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$CreateKyc<Variables$Mutation$CreateKyc>
  get copyWith => CopyWith$Variables$Mutation$CreateKyc(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$CreateKyc ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createKycInput = createKycInput;
    final lOther$createKycInput = other.createKycInput;
    if (l$createKycInput != lOther$createKycInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$createKycInput = createKycInput;
    return Object.hashAll([l$createKycInput]);
  }
}

abstract class CopyWith$Variables$Mutation$CreateKyc<TRes> {
  factory CopyWith$Variables$Mutation$CreateKyc(
    Variables$Mutation$CreateKyc instance,
    TRes Function(Variables$Mutation$CreateKyc) then,
  ) = _CopyWithImpl$Variables$Mutation$CreateKyc;

  factory CopyWith$Variables$Mutation$CreateKyc.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CreateKyc;

  TRes call({Input$CreateKycInput? createKycInput});
}

class _CopyWithImpl$Variables$Mutation$CreateKyc<TRes>
    implements CopyWith$Variables$Mutation$CreateKyc<TRes> {
  _CopyWithImpl$Variables$Mutation$CreateKyc(this._instance, this._then);

  final Variables$Mutation$CreateKyc _instance;

  final TRes Function(Variables$Mutation$CreateKyc) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? createKycInput = _undefined}) => _then(
    Variables$Mutation$CreateKyc._({
      ..._instance._$data,
      if (createKycInput != _undefined && createKycInput != null)
        'createKycInput': (createKycInput as Input$CreateKycInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$CreateKyc<TRes>
    implements CopyWith$Variables$Mutation$CreateKyc<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CreateKyc(this._res);

  TRes _res;

  call({Input$CreateKycInput? createKycInput}) => _res;
}

class Mutation$CreateKyc {
  Mutation$CreateKyc({required this.createKyc, this.$__typename = 'Mutation'});

  factory Mutation$CreateKyc.fromJson(Map<String, dynamic> json) {
    final l$createKyc = json['createKyc'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateKyc(
      createKyc: Mutation$CreateKyc$createKyc.fromJson(
        (l$createKyc as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$CreateKyc$createKyc createKyc;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createKyc = createKyc;
    _resultData['createKyc'] = l$createKyc.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createKyc = createKyc;
    final l$$__typename = $__typename;
    return Object.hashAll([l$createKyc, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreateKyc || runtimeType != other.runtimeType) {
      return false;
    }
    final l$createKyc = createKyc;
    final lOther$createKyc = other.createKyc;
    if (l$createKyc != lOther$createKyc) {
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

extension UtilityExtension$Mutation$CreateKyc on Mutation$CreateKyc {
  CopyWith$Mutation$CreateKyc<Mutation$CreateKyc> get copyWith =>
      CopyWith$Mutation$CreateKyc(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateKyc<TRes> {
  factory CopyWith$Mutation$CreateKyc(
    Mutation$CreateKyc instance,
    TRes Function(Mutation$CreateKyc) then,
  ) = _CopyWithImpl$Mutation$CreateKyc;

  factory CopyWith$Mutation$CreateKyc.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateKyc;

  TRes call({Mutation$CreateKyc$createKyc? createKyc, String? $__typename});
  CopyWith$Mutation$CreateKyc$createKyc<TRes> get createKyc;
}

class _CopyWithImpl$Mutation$CreateKyc<TRes>
    implements CopyWith$Mutation$CreateKyc<TRes> {
  _CopyWithImpl$Mutation$CreateKyc(this._instance, this._then);

  final Mutation$CreateKyc _instance;

  final TRes Function(Mutation$CreateKyc) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createKyc = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateKyc(
      createKyc: createKyc == _undefined || createKyc == null
          ? _instance.createKyc
          : (createKyc as Mutation$CreateKyc$createKyc),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreateKyc$createKyc<TRes> get createKyc {
    final local$createKyc = _instance.createKyc;
    return CopyWith$Mutation$CreateKyc$createKyc(
      local$createKyc,
      (e) => call(createKyc: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$CreateKyc<TRes>
    implements CopyWith$Mutation$CreateKyc<TRes> {
  _CopyWithStubImpl$Mutation$CreateKyc(this._res);

  TRes _res;

  call({Mutation$CreateKyc$createKyc? createKyc, String? $__typename}) => _res;

  CopyWith$Mutation$CreateKyc$createKyc<TRes> get createKyc =>
      CopyWith$Mutation$CreateKyc$createKyc.stub(_res);
}

const documentNodeMutationCreateKyc = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'CreateKyc'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'createKycInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'CreateKycInput'),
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
            name: NameNode(value: 'createKyc'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'createKycInput'),
                value: VariableNode(name: NameNode(value: 'createKycInput')),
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
Mutation$CreateKyc _parserFn$Mutation$CreateKyc(Map<String, dynamic> data) =>
    Mutation$CreateKyc.fromJson(data);
typedef OnMutationCompleted$Mutation$CreateKyc =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$CreateKyc?);

class Options$Mutation$CreateKyc
    extends graphql.MutationOptions<Mutation$CreateKyc> {
  Options$Mutation$CreateKyc({
    String? operationName,
    required Variables$Mutation$CreateKyc variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateKyc? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateKyc? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateKyc>? update,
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
                 data == null ? null : _parserFn$Mutation$CreateKyc(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateKyc,
         parserFn: _parserFn$Mutation$CreateKyc,
       );

  final OnMutationCompleted$Mutation$CreateKyc? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$CreateKyc
    extends graphql.WatchQueryOptions<Mutation$CreateKyc> {
  WatchOptions$Mutation$CreateKyc({
    String? operationName,
    required Variables$Mutation$CreateKyc variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateKyc? typedOptimisticResult,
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
         document: documentNodeMutationCreateKyc,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$CreateKyc,
       );
}

extension ClientExtension$Mutation$CreateKyc on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CreateKyc>> mutate$CreateKyc(
    Options$Mutation$CreateKyc options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$CreateKyc> watchMutation$CreateKyc(
    WatchOptions$Mutation$CreateKyc options,
  ) => this.watchMutation(options);
}

class Mutation$CreateKyc$HookResult {
  Mutation$CreateKyc$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$CreateKyc runMutation;

  final graphql.QueryResult<Mutation$CreateKyc> result;
}

Mutation$CreateKyc$HookResult useMutation$CreateKyc([
  WidgetOptions$Mutation$CreateKyc? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$CreateKyc(),
  );
  return Mutation$CreateKyc$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CreateKyc> useWatchMutation$CreateKyc(
  WatchOptions$Mutation$CreateKyc options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CreateKyc
    extends graphql.MutationOptions<Mutation$CreateKyc> {
  WidgetOptions$Mutation$CreateKyc({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateKyc? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateKyc? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateKyc>? update,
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
                 data == null ? null : _parserFn$Mutation$CreateKyc(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateKyc,
         parserFn: _parserFn$Mutation$CreateKyc,
       );

  final OnMutationCompleted$Mutation$CreateKyc? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$CreateKyc =
    graphql.MultiSourceResult<Mutation$CreateKyc> Function(
      Variables$Mutation$CreateKyc, {
      Object? optimisticResult,
      Mutation$CreateKyc? typedOptimisticResult,
    });
typedef Builder$Mutation$CreateKyc =
    widgets.Widget Function(
      RunMutation$Mutation$CreateKyc,
      graphql.QueryResult<Mutation$CreateKyc>?,
    );

class Mutation$CreateKyc$Widget
    extends graphql_flutter.Mutation<Mutation$CreateKyc> {
  Mutation$CreateKyc$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CreateKyc? options,
    required Builder$Mutation$CreateKyc builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$CreateKyc(),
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

class Mutation$CreateKyc$createKyc {
  Mutation$CreateKyc$createKyc({required this.id, this.$__typename = 'KYC'});

  factory Mutation$CreateKyc$createKyc.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateKyc$createKyc(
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
    if (other is! Mutation$CreateKyc$createKyc ||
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

extension UtilityExtension$Mutation$CreateKyc$createKyc
    on Mutation$CreateKyc$createKyc {
  CopyWith$Mutation$CreateKyc$createKyc<Mutation$CreateKyc$createKyc>
  get copyWith => CopyWith$Mutation$CreateKyc$createKyc(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateKyc$createKyc<TRes> {
  factory CopyWith$Mutation$CreateKyc$createKyc(
    Mutation$CreateKyc$createKyc instance,
    TRes Function(Mutation$CreateKyc$createKyc) then,
  ) = _CopyWithImpl$Mutation$CreateKyc$createKyc;

  factory CopyWith$Mutation$CreateKyc$createKyc.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateKyc$createKyc;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$CreateKyc$createKyc<TRes>
    implements CopyWith$Mutation$CreateKyc$createKyc<TRes> {
  _CopyWithImpl$Mutation$CreateKyc$createKyc(this._instance, this._then);

  final Mutation$CreateKyc$createKyc _instance;

  final TRes Function(Mutation$CreateKyc$createKyc) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$CreateKyc$createKyc(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$CreateKyc$createKyc<TRes>
    implements CopyWith$Mutation$CreateKyc$createKyc<TRes> {
  _CopyWithStubImpl$Mutation$CreateKyc$createKyc(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$UpdateKyc {
  factory Variables$Mutation$UpdateKyc({
    required Input$UpdateKycInput updateKycInput,
  }) => Variables$Mutation$UpdateKyc._({r'updateKycInput': updateKycInput});

  Variables$Mutation$UpdateKyc._(this._$data);

  factory Variables$Mutation$UpdateKyc.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$updateKycInput = data['updateKycInput'];
    result$data['updateKycInput'] = Input$UpdateKycInput.fromJson(
      (l$updateKycInput as Map<String, dynamic>),
    );
    return Variables$Mutation$UpdateKyc._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$UpdateKycInput get updateKycInput =>
      (_$data['updateKycInput'] as Input$UpdateKycInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$updateKycInput = updateKycInput;
    result$data['updateKycInput'] = l$updateKycInput.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$UpdateKyc<Variables$Mutation$UpdateKyc>
  get copyWith => CopyWith$Variables$Mutation$UpdateKyc(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UpdateKyc ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateKycInput = updateKycInput;
    final lOther$updateKycInput = other.updateKycInput;
    if (l$updateKycInput != lOther$updateKycInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$updateKycInput = updateKycInput;
    return Object.hashAll([l$updateKycInput]);
  }
}

abstract class CopyWith$Variables$Mutation$UpdateKyc<TRes> {
  factory CopyWith$Variables$Mutation$UpdateKyc(
    Variables$Mutation$UpdateKyc instance,
    TRes Function(Variables$Mutation$UpdateKyc) then,
  ) = _CopyWithImpl$Variables$Mutation$UpdateKyc;

  factory CopyWith$Variables$Mutation$UpdateKyc.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UpdateKyc;

  TRes call({Input$UpdateKycInput? updateKycInput});
}

class _CopyWithImpl$Variables$Mutation$UpdateKyc<TRes>
    implements CopyWith$Variables$Mutation$UpdateKyc<TRes> {
  _CopyWithImpl$Variables$Mutation$UpdateKyc(this._instance, this._then);

  final Variables$Mutation$UpdateKyc _instance;

  final TRes Function(Variables$Mutation$UpdateKyc) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? updateKycInput = _undefined}) => _then(
    Variables$Mutation$UpdateKyc._({
      ..._instance._$data,
      if (updateKycInput != _undefined && updateKycInput != null)
        'updateKycInput': (updateKycInput as Input$UpdateKycInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UpdateKyc<TRes>
    implements CopyWith$Variables$Mutation$UpdateKyc<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UpdateKyc(this._res);

  TRes _res;

  call({Input$UpdateKycInput? updateKycInput}) => _res;
}

class Mutation$UpdateKyc {
  Mutation$UpdateKyc({required this.updateKyc, this.$__typename = 'Mutation'});

  factory Mutation$UpdateKyc.fromJson(Map<String, dynamic> json) {
    final l$updateKyc = json['updateKyc'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateKyc(
      updateKyc: Mutation$UpdateKyc$updateKyc.fromJson(
        (l$updateKyc as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$UpdateKyc$updateKyc updateKyc;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$updateKyc = updateKyc;
    _resultData['updateKyc'] = l$updateKyc.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$updateKyc = updateKyc;
    final l$$__typename = $__typename;
    return Object.hashAll([l$updateKyc, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateKyc || runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateKyc = updateKyc;
    final lOther$updateKyc = other.updateKyc;
    if (l$updateKyc != lOther$updateKyc) {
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

extension UtilityExtension$Mutation$UpdateKyc on Mutation$UpdateKyc {
  CopyWith$Mutation$UpdateKyc<Mutation$UpdateKyc> get copyWith =>
      CopyWith$Mutation$UpdateKyc(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateKyc<TRes> {
  factory CopyWith$Mutation$UpdateKyc(
    Mutation$UpdateKyc instance,
    TRes Function(Mutation$UpdateKyc) then,
  ) = _CopyWithImpl$Mutation$UpdateKyc;

  factory CopyWith$Mutation$UpdateKyc.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateKyc;

  TRes call({Mutation$UpdateKyc$updateKyc? updateKyc, String? $__typename});
  CopyWith$Mutation$UpdateKyc$updateKyc<TRes> get updateKyc;
}

class _CopyWithImpl$Mutation$UpdateKyc<TRes>
    implements CopyWith$Mutation$UpdateKyc<TRes> {
  _CopyWithImpl$Mutation$UpdateKyc(this._instance, this._then);

  final Mutation$UpdateKyc _instance;

  final TRes Function(Mutation$UpdateKyc) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateKyc = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateKyc(
      updateKyc: updateKyc == _undefined || updateKyc == null
          ? _instance.updateKyc
          : (updateKyc as Mutation$UpdateKyc$updateKyc),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdateKyc$updateKyc<TRes> get updateKyc {
    final local$updateKyc = _instance.updateKyc;
    return CopyWith$Mutation$UpdateKyc$updateKyc(
      local$updateKyc,
      (e) => call(updateKyc: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$UpdateKyc<TRes>
    implements CopyWith$Mutation$UpdateKyc<TRes> {
  _CopyWithStubImpl$Mutation$UpdateKyc(this._res);

  TRes _res;

  call({Mutation$UpdateKyc$updateKyc? updateKyc, String? $__typename}) => _res;

  CopyWith$Mutation$UpdateKyc$updateKyc<TRes> get updateKyc =>
      CopyWith$Mutation$UpdateKyc$updateKyc.stub(_res);
}

const documentNodeMutationUpdateKyc = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UpdateKyc'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'updateKycInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'UpdateKycInput'),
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
            name: NameNode(value: 'updateKyc'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'updateKycInput'),
                value: VariableNode(name: NameNode(value: 'updateKycInput')),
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
Mutation$UpdateKyc _parserFn$Mutation$UpdateKyc(Map<String, dynamic> data) =>
    Mutation$UpdateKyc.fromJson(data);
typedef OnMutationCompleted$Mutation$UpdateKyc =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$UpdateKyc?);

class Options$Mutation$UpdateKyc
    extends graphql.MutationOptions<Mutation$UpdateKyc> {
  Options$Mutation$UpdateKyc({
    String? operationName,
    required Variables$Mutation$UpdateKyc variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateKyc? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateKyc? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateKyc>? update,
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
                 data == null ? null : _parserFn$Mutation$UpdateKyc(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateKyc,
         parserFn: _parserFn$Mutation$UpdateKyc,
       );

  final OnMutationCompleted$Mutation$UpdateKyc? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$UpdateKyc
    extends graphql.WatchQueryOptions<Mutation$UpdateKyc> {
  WatchOptions$Mutation$UpdateKyc({
    String? operationName,
    required Variables$Mutation$UpdateKyc variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateKyc? typedOptimisticResult,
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
         document: documentNodeMutationUpdateKyc,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$UpdateKyc,
       );
}

extension ClientExtension$Mutation$UpdateKyc on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$UpdateKyc>> mutate$UpdateKyc(
    Options$Mutation$UpdateKyc options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$UpdateKyc> watchMutation$UpdateKyc(
    WatchOptions$Mutation$UpdateKyc options,
  ) => this.watchMutation(options);
}

class Mutation$UpdateKyc$HookResult {
  Mutation$UpdateKyc$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$UpdateKyc runMutation;

  final graphql.QueryResult<Mutation$UpdateKyc> result;
}

Mutation$UpdateKyc$HookResult useMutation$UpdateKyc([
  WidgetOptions$Mutation$UpdateKyc? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$UpdateKyc(),
  );
  return Mutation$UpdateKyc$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$UpdateKyc> useWatchMutation$UpdateKyc(
  WatchOptions$Mutation$UpdateKyc options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$UpdateKyc
    extends graphql.MutationOptions<Mutation$UpdateKyc> {
  WidgetOptions$Mutation$UpdateKyc({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateKyc? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateKyc? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateKyc>? update,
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
                 data == null ? null : _parserFn$Mutation$UpdateKyc(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateKyc,
         parserFn: _parserFn$Mutation$UpdateKyc,
       );

  final OnMutationCompleted$Mutation$UpdateKyc? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$UpdateKyc =
    graphql.MultiSourceResult<Mutation$UpdateKyc> Function(
      Variables$Mutation$UpdateKyc, {
      Object? optimisticResult,
      Mutation$UpdateKyc? typedOptimisticResult,
    });
typedef Builder$Mutation$UpdateKyc =
    widgets.Widget Function(
      RunMutation$Mutation$UpdateKyc,
      graphql.QueryResult<Mutation$UpdateKyc>?,
    );

class Mutation$UpdateKyc$Widget
    extends graphql_flutter.Mutation<Mutation$UpdateKyc> {
  Mutation$UpdateKyc$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$UpdateKyc? options,
    required Builder$Mutation$UpdateKyc builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$UpdateKyc(),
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

class Mutation$UpdateKyc$updateKyc {
  Mutation$UpdateKyc$updateKyc({required this.id, this.$__typename = 'KYC'});

  factory Mutation$UpdateKyc$updateKyc.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateKyc$updateKyc(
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
    if (other is! Mutation$UpdateKyc$updateKyc ||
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

extension UtilityExtension$Mutation$UpdateKyc$updateKyc
    on Mutation$UpdateKyc$updateKyc {
  CopyWith$Mutation$UpdateKyc$updateKyc<Mutation$UpdateKyc$updateKyc>
  get copyWith => CopyWith$Mutation$UpdateKyc$updateKyc(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateKyc$updateKyc<TRes> {
  factory CopyWith$Mutation$UpdateKyc$updateKyc(
    Mutation$UpdateKyc$updateKyc instance,
    TRes Function(Mutation$UpdateKyc$updateKyc) then,
  ) = _CopyWithImpl$Mutation$UpdateKyc$updateKyc;

  factory CopyWith$Mutation$UpdateKyc$updateKyc.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateKyc$updateKyc;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$UpdateKyc$updateKyc<TRes>
    implements CopyWith$Mutation$UpdateKyc$updateKyc<TRes> {
  _CopyWithImpl$Mutation$UpdateKyc$updateKyc(this._instance, this._then);

  final Mutation$UpdateKyc$updateKyc _instance;

  final TRes Function(Mutation$UpdateKyc$updateKyc) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$UpdateKyc$updateKyc(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$UpdateKyc$updateKyc<TRes>
    implements CopyWith$Mutation$UpdateKyc$updateKyc<TRes> {
  _CopyWithStubImpl$Mutation$UpdateKyc$updateKyc(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}
