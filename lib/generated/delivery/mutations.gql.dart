import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$CreateDelivery {
  factory Variables$Mutation$CreateDelivery({
    required Input$CreateDeliveryInput createDeliveryInput,
  }) => Variables$Mutation$CreateDelivery._({
    r'createDeliveryInput': createDeliveryInput,
  });

  Variables$Mutation$CreateDelivery._(this._$data);

  factory Variables$Mutation$CreateDelivery.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$createDeliveryInput = data['createDeliveryInput'];
    result$data['createDeliveryInput'] = Input$CreateDeliveryInput.fromJson(
      (l$createDeliveryInput as Map<String, dynamic>),
    );
    return Variables$Mutation$CreateDelivery._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$CreateDeliveryInput get createDeliveryInput =>
      (_$data['createDeliveryInput'] as Input$CreateDeliveryInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$createDeliveryInput = createDeliveryInput;
    result$data['createDeliveryInput'] = l$createDeliveryInput.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$CreateDelivery<Variables$Mutation$CreateDelivery>
  get copyWith => CopyWith$Variables$Mutation$CreateDelivery(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$CreateDelivery ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$createDeliveryInput = createDeliveryInput;
    final lOther$createDeliveryInput = other.createDeliveryInput;
    if (l$createDeliveryInput != lOther$createDeliveryInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$createDeliveryInput = createDeliveryInput;
    return Object.hashAll([l$createDeliveryInput]);
  }
}

abstract class CopyWith$Variables$Mutation$CreateDelivery<TRes> {
  factory CopyWith$Variables$Mutation$CreateDelivery(
    Variables$Mutation$CreateDelivery instance,
    TRes Function(Variables$Mutation$CreateDelivery) then,
  ) = _CopyWithImpl$Variables$Mutation$CreateDelivery;

  factory CopyWith$Variables$Mutation$CreateDelivery.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CreateDelivery;

  TRes call({Input$CreateDeliveryInput? createDeliveryInput});
}

class _CopyWithImpl$Variables$Mutation$CreateDelivery<TRes>
    implements CopyWith$Variables$Mutation$CreateDelivery<TRes> {
  _CopyWithImpl$Variables$Mutation$CreateDelivery(this._instance, this._then);

  final Variables$Mutation$CreateDelivery _instance;

  final TRes Function(Variables$Mutation$CreateDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? createDeliveryInput = _undefined}) => _then(
    Variables$Mutation$CreateDelivery._({
      ..._instance._$data,
      if (createDeliveryInput != _undefined && createDeliveryInput != null)
        'createDeliveryInput':
            (createDeliveryInput as Input$CreateDeliveryInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$CreateDelivery<TRes>
    implements CopyWith$Variables$Mutation$CreateDelivery<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CreateDelivery(this._res);

  TRes _res;

  call({Input$CreateDeliveryInput? createDeliveryInput}) => _res;
}

class Mutation$CreateDelivery {
  Mutation$CreateDelivery({
    required this.createDelivery,
    this.$__typename = 'Mutation',
  });

  factory Mutation$CreateDelivery.fromJson(Map<String, dynamic> json) {
    final l$createDelivery = json['createDelivery'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateDelivery(
      createDelivery: Mutation$CreateDelivery$createDelivery.fromJson(
        (l$createDelivery as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$CreateDelivery$createDelivery createDelivery;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createDelivery = createDelivery;
    _resultData['createDelivery'] = l$createDelivery.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createDelivery = createDelivery;
    final l$$__typename = $__typename;
    return Object.hashAll([l$createDelivery, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreateDelivery || runtimeType != other.runtimeType) {
      return false;
    }
    final l$createDelivery = createDelivery;
    final lOther$createDelivery = other.createDelivery;
    if (l$createDelivery != lOther$createDelivery) {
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

extension UtilityExtension$Mutation$CreateDelivery on Mutation$CreateDelivery {
  CopyWith$Mutation$CreateDelivery<Mutation$CreateDelivery> get copyWith =>
      CopyWith$Mutation$CreateDelivery(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateDelivery<TRes> {
  factory CopyWith$Mutation$CreateDelivery(
    Mutation$CreateDelivery instance,
    TRes Function(Mutation$CreateDelivery) then,
  ) = _CopyWithImpl$Mutation$CreateDelivery;

  factory CopyWith$Mutation$CreateDelivery.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateDelivery;

  TRes call({
    Mutation$CreateDelivery$createDelivery? createDelivery,
    String? $__typename,
  });
  CopyWith$Mutation$CreateDelivery$createDelivery<TRes> get createDelivery;
}

class _CopyWithImpl$Mutation$CreateDelivery<TRes>
    implements CopyWith$Mutation$CreateDelivery<TRes> {
  _CopyWithImpl$Mutation$CreateDelivery(this._instance, this._then);

  final Mutation$CreateDelivery _instance;

  final TRes Function(Mutation$CreateDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createDelivery = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateDelivery(
      createDelivery: createDelivery == _undefined || createDelivery == null
          ? _instance.createDelivery
          : (createDelivery as Mutation$CreateDelivery$createDelivery),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreateDelivery$createDelivery<TRes> get createDelivery {
    final local$createDelivery = _instance.createDelivery;
    return CopyWith$Mutation$CreateDelivery$createDelivery(
      local$createDelivery,
      (e) => call(createDelivery: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$CreateDelivery<TRes>
    implements CopyWith$Mutation$CreateDelivery<TRes> {
  _CopyWithStubImpl$Mutation$CreateDelivery(this._res);

  TRes _res;

  call({
    Mutation$CreateDelivery$createDelivery? createDelivery,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CreateDelivery$createDelivery<TRes> get createDelivery =>
      CopyWith$Mutation$CreateDelivery$createDelivery.stub(_res);
}

const documentNodeMutationCreateDelivery = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'CreateDelivery'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'createDeliveryInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'CreateDeliveryInput'),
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
            name: NameNode(value: 'createDelivery'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'createDeliveryInput'),
                value: VariableNode(
                  name: NameNode(value: 'createDeliveryInput'),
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
                  name: NameNode(value: 'deliveryId'),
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
Mutation$CreateDelivery _parserFn$Mutation$CreateDelivery(
  Map<String, dynamic> data,
) => Mutation$CreateDelivery.fromJson(data);
typedef OnMutationCompleted$Mutation$CreateDelivery =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$CreateDelivery?);

class Options$Mutation$CreateDelivery
    extends graphql.MutationOptions<Mutation$CreateDelivery> {
  Options$Mutation$CreateDelivery({
    String? operationName,
    required Variables$Mutation$CreateDelivery variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateDelivery? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateDelivery? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateDelivery>? update,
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
                 data == null ? null : _parserFn$Mutation$CreateDelivery(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateDelivery,
         parserFn: _parserFn$Mutation$CreateDelivery,
       );

  final OnMutationCompleted$Mutation$CreateDelivery? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$CreateDelivery
    extends graphql.WatchQueryOptions<Mutation$CreateDelivery> {
  WatchOptions$Mutation$CreateDelivery({
    String? operationName,
    required Variables$Mutation$CreateDelivery variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateDelivery? typedOptimisticResult,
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
         document: documentNodeMutationCreateDelivery,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$CreateDelivery,
       );
}

extension ClientExtension$Mutation$CreateDelivery on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CreateDelivery>> mutate$CreateDelivery(
    Options$Mutation$CreateDelivery options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$CreateDelivery> watchMutation$CreateDelivery(
    WatchOptions$Mutation$CreateDelivery options,
  ) => this.watchMutation(options);
}

class Mutation$CreateDelivery$HookResult {
  Mutation$CreateDelivery$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$CreateDelivery runMutation;

  final graphql.QueryResult<Mutation$CreateDelivery> result;
}

Mutation$CreateDelivery$HookResult useMutation$CreateDelivery([
  WidgetOptions$Mutation$CreateDelivery? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$CreateDelivery(),
  );
  return Mutation$CreateDelivery$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CreateDelivery>
useWatchMutation$CreateDelivery(WatchOptions$Mutation$CreateDelivery options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CreateDelivery
    extends graphql.MutationOptions<Mutation$CreateDelivery> {
  WidgetOptions$Mutation$CreateDelivery({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateDelivery? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateDelivery? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateDelivery>? update,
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
                 data == null ? null : _parserFn$Mutation$CreateDelivery(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateDelivery,
         parserFn: _parserFn$Mutation$CreateDelivery,
       );

  final OnMutationCompleted$Mutation$CreateDelivery? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$CreateDelivery =
    graphql.MultiSourceResult<Mutation$CreateDelivery> Function(
      Variables$Mutation$CreateDelivery, {
      Object? optimisticResult,
      Mutation$CreateDelivery? typedOptimisticResult,
    });
typedef Builder$Mutation$CreateDelivery =
    widgets.Widget Function(
      RunMutation$Mutation$CreateDelivery,
      graphql.QueryResult<Mutation$CreateDelivery>?,
    );

class Mutation$CreateDelivery$Widget
    extends graphql_flutter.Mutation<Mutation$CreateDelivery> {
  Mutation$CreateDelivery$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CreateDelivery? options,
    required Builder$Mutation$CreateDelivery builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$CreateDelivery(),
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

class Mutation$CreateDelivery$createDelivery {
  Mutation$CreateDelivery$createDelivery({
    required this.id,
    required this.deliveryId,
    this.$__typename = 'Delivery',
  });

  factory Mutation$CreateDelivery$createDelivery.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$deliveryId = json['deliveryId'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateDelivery$createDelivery(
      id: (l$id as String),
      deliveryId: (l$deliveryId as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String deliveryId;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$deliveryId = deliveryId;
    _resultData['deliveryId'] = l$deliveryId;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$deliveryId = deliveryId;
    final l$$__typename = $__typename;
    return Object.hashAll([l$id, l$deliveryId, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreateDelivery$createDelivery ||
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$CreateDelivery$createDelivery
    on Mutation$CreateDelivery$createDelivery {
  CopyWith$Mutation$CreateDelivery$createDelivery<
    Mutation$CreateDelivery$createDelivery
  >
  get copyWith =>
      CopyWith$Mutation$CreateDelivery$createDelivery(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateDelivery$createDelivery<TRes> {
  factory CopyWith$Mutation$CreateDelivery$createDelivery(
    Mutation$CreateDelivery$createDelivery instance,
    TRes Function(Mutation$CreateDelivery$createDelivery) then,
  ) = _CopyWithImpl$Mutation$CreateDelivery$createDelivery;

  factory CopyWith$Mutation$CreateDelivery$createDelivery.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateDelivery$createDelivery;

  TRes call({String? id, String? deliveryId, String? $__typename});
}

class _CopyWithImpl$Mutation$CreateDelivery$createDelivery<TRes>
    implements CopyWith$Mutation$CreateDelivery$createDelivery<TRes> {
  _CopyWithImpl$Mutation$CreateDelivery$createDelivery(
    this._instance,
    this._then,
  );

  final Mutation$CreateDelivery$createDelivery _instance;

  final TRes Function(Mutation$CreateDelivery$createDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? deliveryId = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateDelivery$createDelivery(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      deliveryId: deliveryId == _undefined || deliveryId == null
          ? _instance.deliveryId
          : (deliveryId as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$CreateDelivery$createDelivery<TRes>
    implements CopyWith$Mutation$CreateDelivery$createDelivery<TRes> {
  _CopyWithStubImpl$Mutation$CreateDelivery$createDelivery(this._res);

  TRes _res;

  call({String? id, String? deliveryId, String? $__typename}) => _res;
}

class Variables$Mutation$UpdateDelivery {
  factory Variables$Mutation$UpdateDelivery({
    required Input$UpdateDeliveryInput updateDeliveryInput,
  }) => Variables$Mutation$UpdateDelivery._({
    r'updateDeliveryInput': updateDeliveryInput,
  });

  Variables$Mutation$UpdateDelivery._(this._$data);

  factory Variables$Mutation$UpdateDelivery.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$updateDeliveryInput = data['updateDeliveryInput'];
    result$data['updateDeliveryInput'] = Input$UpdateDeliveryInput.fromJson(
      (l$updateDeliveryInput as Map<String, dynamic>),
    );
    return Variables$Mutation$UpdateDelivery._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$UpdateDeliveryInput get updateDeliveryInput =>
      (_$data['updateDeliveryInput'] as Input$UpdateDeliveryInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$updateDeliveryInput = updateDeliveryInput;
    result$data['updateDeliveryInput'] = l$updateDeliveryInput.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$UpdateDelivery<Variables$Mutation$UpdateDelivery>
  get copyWith => CopyWith$Variables$Mutation$UpdateDelivery(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UpdateDelivery ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateDeliveryInput = updateDeliveryInput;
    final lOther$updateDeliveryInput = other.updateDeliveryInput;
    if (l$updateDeliveryInput != lOther$updateDeliveryInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$updateDeliveryInput = updateDeliveryInput;
    return Object.hashAll([l$updateDeliveryInput]);
  }
}

abstract class CopyWith$Variables$Mutation$UpdateDelivery<TRes> {
  factory CopyWith$Variables$Mutation$UpdateDelivery(
    Variables$Mutation$UpdateDelivery instance,
    TRes Function(Variables$Mutation$UpdateDelivery) then,
  ) = _CopyWithImpl$Variables$Mutation$UpdateDelivery;

  factory CopyWith$Variables$Mutation$UpdateDelivery.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UpdateDelivery;

  TRes call({Input$UpdateDeliveryInput? updateDeliveryInput});
}

class _CopyWithImpl$Variables$Mutation$UpdateDelivery<TRes>
    implements CopyWith$Variables$Mutation$UpdateDelivery<TRes> {
  _CopyWithImpl$Variables$Mutation$UpdateDelivery(this._instance, this._then);

  final Variables$Mutation$UpdateDelivery _instance;

  final TRes Function(Variables$Mutation$UpdateDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? updateDeliveryInput = _undefined}) => _then(
    Variables$Mutation$UpdateDelivery._({
      ..._instance._$data,
      if (updateDeliveryInput != _undefined && updateDeliveryInput != null)
        'updateDeliveryInput':
            (updateDeliveryInput as Input$UpdateDeliveryInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UpdateDelivery<TRes>
    implements CopyWith$Variables$Mutation$UpdateDelivery<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UpdateDelivery(this._res);

  TRes _res;

  call({Input$UpdateDeliveryInput? updateDeliveryInput}) => _res;
}

class Mutation$UpdateDelivery {
  Mutation$UpdateDelivery({
    required this.updateDelivery,
    this.$__typename = 'Mutation',
  });

  factory Mutation$UpdateDelivery.fromJson(Map<String, dynamic> json) {
    final l$updateDelivery = json['updateDelivery'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateDelivery(
      updateDelivery: Mutation$UpdateDelivery$updateDelivery.fromJson(
        (l$updateDelivery as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$UpdateDelivery$updateDelivery updateDelivery;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$updateDelivery = updateDelivery;
    _resultData['updateDelivery'] = l$updateDelivery.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$updateDelivery = updateDelivery;
    final l$$__typename = $__typename;
    return Object.hashAll([l$updateDelivery, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateDelivery || runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateDelivery = updateDelivery;
    final lOther$updateDelivery = other.updateDelivery;
    if (l$updateDelivery != lOther$updateDelivery) {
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

extension UtilityExtension$Mutation$UpdateDelivery on Mutation$UpdateDelivery {
  CopyWith$Mutation$UpdateDelivery<Mutation$UpdateDelivery> get copyWith =>
      CopyWith$Mutation$UpdateDelivery(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateDelivery<TRes> {
  factory CopyWith$Mutation$UpdateDelivery(
    Mutation$UpdateDelivery instance,
    TRes Function(Mutation$UpdateDelivery) then,
  ) = _CopyWithImpl$Mutation$UpdateDelivery;

  factory CopyWith$Mutation$UpdateDelivery.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateDelivery;

  TRes call({
    Mutation$UpdateDelivery$updateDelivery? updateDelivery,
    String? $__typename,
  });
  CopyWith$Mutation$UpdateDelivery$updateDelivery<TRes> get updateDelivery;
}

class _CopyWithImpl$Mutation$UpdateDelivery<TRes>
    implements CopyWith$Mutation$UpdateDelivery<TRes> {
  _CopyWithImpl$Mutation$UpdateDelivery(this._instance, this._then);

  final Mutation$UpdateDelivery _instance;

  final TRes Function(Mutation$UpdateDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateDelivery = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateDelivery(
      updateDelivery: updateDelivery == _undefined || updateDelivery == null
          ? _instance.updateDelivery
          : (updateDelivery as Mutation$UpdateDelivery$updateDelivery),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdateDelivery$updateDelivery<TRes> get updateDelivery {
    final local$updateDelivery = _instance.updateDelivery;
    return CopyWith$Mutation$UpdateDelivery$updateDelivery(
      local$updateDelivery,
      (e) => call(updateDelivery: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$UpdateDelivery<TRes>
    implements CopyWith$Mutation$UpdateDelivery<TRes> {
  _CopyWithStubImpl$Mutation$UpdateDelivery(this._res);

  TRes _res;

  call({
    Mutation$UpdateDelivery$updateDelivery? updateDelivery,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UpdateDelivery$updateDelivery<TRes> get updateDelivery =>
      CopyWith$Mutation$UpdateDelivery$updateDelivery.stub(_res);
}

const documentNodeMutationUpdateDelivery = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UpdateDelivery'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'updateDeliveryInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'UpdateDeliveryInput'),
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
            name: NameNode(value: 'updateDelivery'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'updateDeliveryInput'),
                value: VariableNode(
                  name: NameNode(value: 'updateDeliveryInput'),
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
Mutation$UpdateDelivery _parserFn$Mutation$UpdateDelivery(
  Map<String, dynamic> data,
) => Mutation$UpdateDelivery.fromJson(data);
typedef OnMutationCompleted$Mutation$UpdateDelivery =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$UpdateDelivery?);

class Options$Mutation$UpdateDelivery
    extends graphql.MutationOptions<Mutation$UpdateDelivery> {
  Options$Mutation$UpdateDelivery({
    String? operationName,
    required Variables$Mutation$UpdateDelivery variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateDelivery? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateDelivery? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateDelivery>? update,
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
                 data == null ? null : _parserFn$Mutation$UpdateDelivery(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateDelivery,
         parserFn: _parserFn$Mutation$UpdateDelivery,
       );

  final OnMutationCompleted$Mutation$UpdateDelivery? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$UpdateDelivery
    extends graphql.WatchQueryOptions<Mutation$UpdateDelivery> {
  WatchOptions$Mutation$UpdateDelivery({
    String? operationName,
    required Variables$Mutation$UpdateDelivery variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateDelivery? typedOptimisticResult,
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
         document: documentNodeMutationUpdateDelivery,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$UpdateDelivery,
       );
}

extension ClientExtension$Mutation$UpdateDelivery on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$UpdateDelivery>> mutate$UpdateDelivery(
    Options$Mutation$UpdateDelivery options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$UpdateDelivery> watchMutation$UpdateDelivery(
    WatchOptions$Mutation$UpdateDelivery options,
  ) => this.watchMutation(options);
}

class Mutation$UpdateDelivery$HookResult {
  Mutation$UpdateDelivery$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$UpdateDelivery runMutation;

  final graphql.QueryResult<Mutation$UpdateDelivery> result;
}

Mutation$UpdateDelivery$HookResult useMutation$UpdateDelivery([
  WidgetOptions$Mutation$UpdateDelivery? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$UpdateDelivery(),
  );
  return Mutation$UpdateDelivery$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$UpdateDelivery>
useWatchMutation$UpdateDelivery(WatchOptions$Mutation$UpdateDelivery options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$UpdateDelivery
    extends graphql.MutationOptions<Mutation$UpdateDelivery> {
  WidgetOptions$Mutation$UpdateDelivery({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateDelivery? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateDelivery? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateDelivery>? update,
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
                 data == null ? null : _parserFn$Mutation$UpdateDelivery(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateDelivery,
         parserFn: _parserFn$Mutation$UpdateDelivery,
       );

  final OnMutationCompleted$Mutation$UpdateDelivery? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$UpdateDelivery =
    graphql.MultiSourceResult<Mutation$UpdateDelivery> Function(
      Variables$Mutation$UpdateDelivery, {
      Object? optimisticResult,
      Mutation$UpdateDelivery? typedOptimisticResult,
    });
typedef Builder$Mutation$UpdateDelivery =
    widgets.Widget Function(
      RunMutation$Mutation$UpdateDelivery,
      graphql.QueryResult<Mutation$UpdateDelivery>?,
    );

class Mutation$UpdateDelivery$Widget
    extends graphql_flutter.Mutation<Mutation$UpdateDelivery> {
  Mutation$UpdateDelivery$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$UpdateDelivery? options,
    required Builder$Mutation$UpdateDelivery builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$UpdateDelivery(),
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

class Mutation$UpdateDelivery$updateDelivery {
  Mutation$UpdateDelivery$updateDelivery({
    required this.id,
    this.$__typename = 'Delivery',
  });

  factory Mutation$UpdateDelivery$updateDelivery.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateDelivery$updateDelivery(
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
    if (other is! Mutation$UpdateDelivery$updateDelivery ||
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

extension UtilityExtension$Mutation$UpdateDelivery$updateDelivery
    on Mutation$UpdateDelivery$updateDelivery {
  CopyWith$Mutation$UpdateDelivery$updateDelivery<
    Mutation$UpdateDelivery$updateDelivery
  >
  get copyWith =>
      CopyWith$Mutation$UpdateDelivery$updateDelivery(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateDelivery$updateDelivery<TRes> {
  factory CopyWith$Mutation$UpdateDelivery$updateDelivery(
    Mutation$UpdateDelivery$updateDelivery instance,
    TRes Function(Mutation$UpdateDelivery$updateDelivery) then,
  ) = _CopyWithImpl$Mutation$UpdateDelivery$updateDelivery;

  factory CopyWith$Mutation$UpdateDelivery$updateDelivery.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateDelivery$updateDelivery;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$UpdateDelivery$updateDelivery<TRes>
    implements CopyWith$Mutation$UpdateDelivery$updateDelivery<TRes> {
  _CopyWithImpl$Mutation$UpdateDelivery$updateDelivery(
    this._instance,
    this._then,
  );

  final Mutation$UpdateDelivery$updateDelivery _instance;

  final TRes Function(Mutation$UpdateDelivery$updateDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$UpdateDelivery$updateDelivery(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$UpdateDelivery$updateDelivery<TRes>
    implements CopyWith$Mutation$UpdateDelivery$updateDelivery<TRes> {
  _CopyWithStubImpl$Mutation$UpdateDelivery$updateDelivery(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$CancelDelivery {
  factory Variables$Mutation$CancelDelivery({required String deliveryId}) =>
      Variables$Mutation$CancelDelivery._({r'deliveryId': deliveryId});

  Variables$Mutation$CancelDelivery._(this._$data);

  factory Variables$Mutation$CancelDelivery.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$deliveryId = data['deliveryId'];
    result$data['deliveryId'] = (l$deliveryId as String);
    return Variables$Mutation$CancelDelivery._(result$data);
  }

  Map<String, dynamic> _$data;

  String get deliveryId => (_$data['deliveryId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$deliveryId = deliveryId;
    result$data['deliveryId'] = l$deliveryId;
    return result$data;
  }

  CopyWith$Variables$Mutation$CancelDelivery<Variables$Mutation$CancelDelivery>
  get copyWith => CopyWith$Variables$Mutation$CancelDelivery(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$CancelDelivery ||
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

abstract class CopyWith$Variables$Mutation$CancelDelivery<TRes> {
  factory CopyWith$Variables$Mutation$CancelDelivery(
    Variables$Mutation$CancelDelivery instance,
    TRes Function(Variables$Mutation$CancelDelivery) then,
  ) = _CopyWithImpl$Variables$Mutation$CancelDelivery;

  factory CopyWith$Variables$Mutation$CancelDelivery.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CancelDelivery;

  TRes call({String? deliveryId});
}

class _CopyWithImpl$Variables$Mutation$CancelDelivery<TRes>
    implements CopyWith$Variables$Mutation$CancelDelivery<TRes> {
  _CopyWithImpl$Variables$Mutation$CancelDelivery(this._instance, this._then);

  final Variables$Mutation$CancelDelivery _instance;

  final TRes Function(Variables$Mutation$CancelDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? deliveryId = _undefined}) => _then(
    Variables$Mutation$CancelDelivery._({
      ..._instance._$data,
      if (deliveryId != _undefined && deliveryId != null)
        'deliveryId': (deliveryId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$CancelDelivery<TRes>
    implements CopyWith$Variables$Mutation$CancelDelivery<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CancelDelivery(this._res);

  TRes _res;

  call({String? deliveryId}) => _res;
}

class Mutation$CancelDelivery {
  Mutation$CancelDelivery({
    required this.cancelDelivery,
    this.$__typename = 'Mutation',
  });

  factory Mutation$CancelDelivery.fromJson(Map<String, dynamic> json) {
    final l$cancelDelivery = json['cancelDelivery'];
    final l$$__typename = json['__typename'];
    return Mutation$CancelDelivery(
      cancelDelivery: Mutation$CancelDelivery$cancelDelivery.fromJson(
        (l$cancelDelivery as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$CancelDelivery$cancelDelivery cancelDelivery;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$cancelDelivery = cancelDelivery;
    _resultData['cancelDelivery'] = l$cancelDelivery.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$cancelDelivery = cancelDelivery;
    final l$$__typename = $__typename;
    return Object.hashAll([l$cancelDelivery, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CancelDelivery || runtimeType != other.runtimeType) {
      return false;
    }
    final l$cancelDelivery = cancelDelivery;
    final lOther$cancelDelivery = other.cancelDelivery;
    if (l$cancelDelivery != lOther$cancelDelivery) {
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

extension UtilityExtension$Mutation$CancelDelivery on Mutation$CancelDelivery {
  CopyWith$Mutation$CancelDelivery<Mutation$CancelDelivery> get copyWith =>
      CopyWith$Mutation$CancelDelivery(this, (i) => i);
}

abstract class CopyWith$Mutation$CancelDelivery<TRes> {
  factory CopyWith$Mutation$CancelDelivery(
    Mutation$CancelDelivery instance,
    TRes Function(Mutation$CancelDelivery) then,
  ) = _CopyWithImpl$Mutation$CancelDelivery;

  factory CopyWith$Mutation$CancelDelivery.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CancelDelivery;

  TRes call({
    Mutation$CancelDelivery$cancelDelivery? cancelDelivery,
    String? $__typename,
  });
  CopyWith$Mutation$CancelDelivery$cancelDelivery<TRes> get cancelDelivery;
}

class _CopyWithImpl$Mutation$CancelDelivery<TRes>
    implements CopyWith$Mutation$CancelDelivery<TRes> {
  _CopyWithImpl$Mutation$CancelDelivery(this._instance, this._then);

  final Mutation$CancelDelivery _instance;

  final TRes Function(Mutation$CancelDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? cancelDelivery = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CancelDelivery(
      cancelDelivery: cancelDelivery == _undefined || cancelDelivery == null
          ? _instance.cancelDelivery
          : (cancelDelivery as Mutation$CancelDelivery$cancelDelivery),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CancelDelivery$cancelDelivery<TRes> get cancelDelivery {
    final local$cancelDelivery = _instance.cancelDelivery;
    return CopyWith$Mutation$CancelDelivery$cancelDelivery(
      local$cancelDelivery,
      (e) => call(cancelDelivery: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$CancelDelivery<TRes>
    implements CopyWith$Mutation$CancelDelivery<TRes> {
  _CopyWithStubImpl$Mutation$CancelDelivery(this._res);

  TRes _res;

  call({
    Mutation$CancelDelivery$cancelDelivery? cancelDelivery,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CancelDelivery$cancelDelivery<TRes> get cancelDelivery =>
      CopyWith$Mutation$CancelDelivery$cancelDelivery.stub(_res);
}

const documentNodeMutationCancelDelivery = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'CancelDelivery'),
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
            name: NameNode(value: 'cancelDelivery'),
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
Mutation$CancelDelivery _parserFn$Mutation$CancelDelivery(
  Map<String, dynamic> data,
) => Mutation$CancelDelivery.fromJson(data);
typedef OnMutationCompleted$Mutation$CancelDelivery =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$CancelDelivery?);

class Options$Mutation$CancelDelivery
    extends graphql.MutationOptions<Mutation$CancelDelivery> {
  Options$Mutation$CancelDelivery({
    String? operationName,
    required Variables$Mutation$CancelDelivery variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CancelDelivery? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CancelDelivery? onCompleted,
    graphql.OnMutationUpdate<Mutation$CancelDelivery>? update,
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
                 data == null ? null : _parserFn$Mutation$CancelDelivery(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCancelDelivery,
         parserFn: _parserFn$Mutation$CancelDelivery,
       );

  final OnMutationCompleted$Mutation$CancelDelivery? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$CancelDelivery
    extends graphql.WatchQueryOptions<Mutation$CancelDelivery> {
  WatchOptions$Mutation$CancelDelivery({
    String? operationName,
    required Variables$Mutation$CancelDelivery variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CancelDelivery? typedOptimisticResult,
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
         document: documentNodeMutationCancelDelivery,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$CancelDelivery,
       );
}

extension ClientExtension$Mutation$CancelDelivery on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CancelDelivery>> mutate$CancelDelivery(
    Options$Mutation$CancelDelivery options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$CancelDelivery> watchMutation$CancelDelivery(
    WatchOptions$Mutation$CancelDelivery options,
  ) => this.watchMutation(options);
}

class Mutation$CancelDelivery$HookResult {
  Mutation$CancelDelivery$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$CancelDelivery runMutation;

  final graphql.QueryResult<Mutation$CancelDelivery> result;
}

Mutation$CancelDelivery$HookResult useMutation$CancelDelivery([
  WidgetOptions$Mutation$CancelDelivery? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$CancelDelivery(),
  );
  return Mutation$CancelDelivery$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CancelDelivery>
useWatchMutation$CancelDelivery(WatchOptions$Mutation$CancelDelivery options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CancelDelivery
    extends graphql.MutationOptions<Mutation$CancelDelivery> {
  WidgetOptions$Mutation$CancelDelivery({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CancelDelivery? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CancelDelivery? onCompleted,
    graphql.OnMutationUpdate<Mutation$CancelDelivery>? update,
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
                 data == null ? null : _parserFn$Mutation$CancelDelivery(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCancelDelivery,
         parserFn: _parserFn$Mutation$CancelDelivery,
       );

  final OnMutationCompleted$Mutation$CancelDelivery? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$CancelDelivery =
    graphql.MultiSourceResult<Mutation$CancelDelivery> Function(
      Variables$Mutation$CancelDelivery, {
      Object? optimisticResult,
      Mutation$CancelDelivery? typedOptimisticResult,
    });
typedef Builder$Mutation$CancelDelivery =
    widgets.Widget Function(
      RunMutation$Mutation$CancelDelivery,
      graphql.QueryResult<Mutation$CancelDelivery>?,
    );

class Mutation$CancelDelivery$Widget
    extends graphql_flutter.Mutation<Mutation$CancelDelivery> {
  Mutation$CancelDelivery$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CancelDelivery? options,
    required Builder$Mutation$CancelDelivery builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$CancelDelivery(),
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

class Mutation$CancelDelivery$cancelDelivery {
  Mutation$CancelDelivery$cancelDelivery({
    required this.id,
    this.$__typename = 'Delivery',
  });

  factory Mutation$CancelDelivery$cancelDelivery.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$CancelDelivery$cancelDelivery(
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
    if (other is! Mutation$CancelDelivery$cancelDelivery ||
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

extension UtilityExtension$Mutation$CancelDelivery$cancelDelivery
    on Mutation$CancelDelivery$cancelDelivery {
  CopyWith$Mutation$CancelDelivery$cancelDelivery<
    Mutation$CancelDelivery$cancelDelivery
  >
  get copyWith =>
      CopyWith$Mutation$CancelDelivery$cancelDelivery(this, (i) => i);
}

abstract class CopyWith$Mutation$CancelDelivery$cancelDelivery<TRes> {
  factory CopyWith$Mutation$CancelDelivery$cancelDelivery(
    Mutation$CancelDelivery$cancelDelivery instance,
    TRes Function(Mutation$CancelDelivery$cancelDelivery) then,
  ) = _CopyWithImpl$Mutation$CancelDelivery$cancelDelivery;

  factory CopyWith$Mutation$CancelDelivery$cancelDelivery.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CancelDelivery$cancelDelivery;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$CancelDelivery$cancelDelivery<TRes>
    implements CopyWith$Mutation$CancelDelivery$cancelDelivery<TRes> {
  _CopyWithImpl$Mutation$CancelDelivery$cancelDelivery(
    this._instance,
    this._then,
  );

  final Mutation$CancelDelivery$cancelDelivery _instance;

  final TRes Function(Mutation$CancelDelivery$cancelDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$CancelDelivery$cancelDelivery(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$CancelDelivery$cancelDelivery<TRes>
    implements CopyWith$Mutation$CancelDelivery$cancelDelivery<TRes> {
  _CopyWithStubImpl$Mutation$CancelDelivery$cancelDelivery(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$GeneratePaymentDetails {
  factory Variables$Mutation$GeneratePaymentDetails({
    required String deliveryId,
  }) =>
      Variables$Mutation$GeneratePaymentDetails._({r'deliveryId': deliveryId});

  Variables$Mutation$GeneratePaymentDetails._(this._$data);

  factory Variables$Mutation$GeneratePaymentDetails.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$deliveryId = data['deliveryId'];
    result$data['deliveryId'] = (l$deliveryId as String);
    return Variables$Mutation$GeneratePaymentDetails._(result$data);
  }

  Map<String, dynamic> _$data;

  String get deliveryId => (_$data['deliveryId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$deliveryId = deliveryId;
    result$data['deliveryId'] = l$deliveryId;
    return result$data;
  }

  CopyWith$Variables$Mutation$GeneratePaymentDetails<
    Variables$Mutation$GeneratePaymentDetails
  >
  get copyWith =>
      CopyWith$Variables$Mutation$GeneratePaymentDetails(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$GeneratePaymentDetails ||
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

abstract class CopyWith$Variables$Mutation$GeneratePaymentDetails<TRes> {
  factory CopyWith$Variables$Mutation$GeneratePaymentDetails(
    Variables$Mutation$GeneratePaymentDetails instance,
    TRes Function(Variables$Mutation$GeneratePaymentDetails) then,
  ) = _CopyWithImpl$Variables$Mutation$GeneratePaymentDetails;

  factory CopyWith$Variables$Mutation$GeneratePaymentDetails.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$GeneratePaymentDetails;

  TRes call({String? deliveryId});
}

class _CopyWithImpl$Variables$Mutation$GeneratePaymentDetails<TRes>
    implements CopyWith$Variables$Mutation$GeneratePaymentDetails<TRes> {
  _CopyWithImpl$Variables$Mutation$GeneratePaymentDetails(
    this._instance,
    this._then,
  );

  final Variables$Mutation$GeneratePaymentDetails _instance;

  final TRes Function(Variables$Mutation$GeneratePaymentDetails) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? deliveryId = _undefined}) => _then(
    Variables$Mutation$GeneratePaymentDetails._({
      ..._instance._$data,
      if (deliveryId != _undefined && deliveryId != null)
        'deliveryId': (deliveryId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$GeneratePaymentDetails<TRes>
    implements CopyWith$Variables$Mutation$GeneratePaymentDetails<TRes> {
  _CopyWithStubImpl$Variables$Mutation$GeneratePaymentDetails(this._res);

  TRes _res;

  call({String? deliveryId}) => _res;
}

class Mutation$GeneratePaymentDetails {
  Mutation$GeneratePaymentDetails({
    required this.generatePaymentDetails,
    this.$__typename = 'Mutation',
  });

  factory Mutation$GeneratePaymentDetails.fromJson(Map<String, dynamic> json) {
    final l$generatePaymentDetails = json['generatePaymentDetails'];
    final l$$__typename = json['__typename'];
    return Mutation$GeneratePaymentDetails(
      generatePaymentDetails:
          Mutation$GeneratePaymentDetails$generatePaymentDetails.fromJson(
            (l$generatePaymentDetails as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$GeneratePaymentDetails$generatePaymentDetails
  generatePaymentDetails;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$generatePaymentDetails = generatePaymentDetails;
    _resultData['generatePaymentDetails'] = l$generatePaymentDetails.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$generatePaymentDetails = generatePaymentDetails;
    final l$$__typename = $__typename;
    return Object.hashAll([l$generatePaymentDetails, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$GeneratePaymentDetails ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$generatePaymentDetails = generatePaymentDetails;
    final lOther$generatePaymentDetails = other.generatePaymentDetails;
    if (l$generatePaymentDetails != lOther$generatePaymentDetails) {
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

extension UtilityExtension$Mutation$GeneratePaymentDetails
    on Mutation$GeneratePaymentDetails {
  CopyWith$Mutation$GeneratePaymentDetails<Mutation$GeneratePaymentDetails>
  get copyWith => CopyWith$Mutation$GeneratePaymentDetails(this, (i) => i);
}

abstract class CopyWith$Mutation$GeneratePaymentDetails<TRes> {
  factory CopyWith$Mutation$GeneratePaymentDetails(
    Mutation$GeneratePaymentDetails instance,
    TRes Function(Mutation$GeneratePaymentDetails) then,
  ) = _CopyWithImpl$Mutation$GeneratePaymentDetails;

  factory CopyWith$Mutation$GeneratePaymentDetails.stub(TRes res) =
      _CopyWithStubImpl$Mutation$GeneratePaymentDetails;

  TRes call({
    Mutation$GeneratePaymentDetails$generatePaymentDetails?
    generatePaymentDetails,
    String? $__typename,
  });
  CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails<TRes>
  get generatePaymentDetails;
}

class _CopyWithImpl$Mutation$GeneratePaymentDetails<TRes>
    implements CopyWith$Mutation$GeneratePaymentDetails<TRes> {
  _CopyWithImpl$Mutation$GeneratePaymentDetails(this._instance, this._then);

  final Mutation$GeneratePaymentDetails _instance;

  final TRes Function(Mutation$GeneratePaymentDetails) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? generatePaymentDetails = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$GeneratePaymentDetails(
      generatePaymentDetails:
          generatePaymentDetails == _undefined || generatePaymentDetails == null
          ? _instance.generatePaymentDetails
          : (generatePaymentDetails
                as Mutation$GeneratePaymentDetails$generatePaymentDetails),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails<TRes>
  get generatePaymentDetails {
    final local$generatePaymentDetails = _instance.generatePaymentDetails;
    return CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails(
      local$generatePaymentDetails,
      (e) => call(generatePaymentDetails: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$GeneratePaymentDetails<TRes>
    implements CopyWith$Mutation$GeneratePaymentDetails<TRes> {
  _CopyWithStubImpl$Mutation$GeneratePaymentDetails(this._res);

  TRes _res;

  call({
    Mutation$GeneratePaymentDetails$generatePaymentDetails?
    generatePaymentDetails,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails<TRes>
  get generatePaymentDetails =>
      CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails.stub(
        _res,
      );
}

const documentNodeMutationGeneratePaymentDetails = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'GeneratePaymentDetails'),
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
            name: NameNode(value: 'generatePaymentDetails'),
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
Mutation$GeneratePaymentDetails _parserFn$Mutation$GeneratePaymentDetails(
  Map<String, dynamic> data,
) => Mutation$GeneratePaymentDetails.fromJson(data);
typedef OnMutationCompleted$Mutation$GeneratePaymentDetails =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$GeneratePaymentDetails?,
    );

class Options$Mutation$GeneratePaymentDetails
    extends graphql.MutationOptions<Mutation$GeneratePaymentDetails> {
  Options$Mutation$GeneratePaymentDetails({
    String? operationName,
    required Variables$Mutation$GeneratePaymentDetails variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$GeneratePaymentDetails? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$GeneratePaymentDetails? onCompleted,
    graphql.OnMutationUpdate<Mutation$GeneratePaymentDetails>? update,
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
                     : _parserFn$Mutation$GeneratePaymentDetails(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationGeneratePaymentDetails,
         parserFn: _parserFn$Mutation$GeneratePaymentDetails,
       );

  final OnMutationCompleted$Mutation$GeneratePaymentDetails?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$GeneratePaymentDetails
    extends graphql.WatchQueryOptions<Mutation$GeneratePaymentDetails> {
  WatchOptions$Mutation$GeneratePaymentDetails({
    String? operationName,
    required Variables$Mutation$GeneratePaymentDetails variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$GeneratePaymentDetails? typedOptimisticResult,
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
         document: documentNodeMutationGeneratePaymentDetails,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$GeneratePaymentDetails,
       );
}

extension ClientExtension$Mutation$GeneratePaymentDetails
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$GeneratePaymentDetails>>
  mutate$GeneratePaymentDetails(
    Options$Mutation$GeneratePaymentDetails options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$GeneratePaymentDetails>
  watchMutation$GeneratePaymentDetails(
    WatchOptions$Mutation$GeneratePaymentDetails options,
  ) => this.watchMutation(options);
}

class Mutation$GeneratePaymentDetails$HookResult {
  Mutation$GeneratePaymentDetails$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$GeneratePaymentDetails runMutation;

  final graphql.QueryResult<Mutation$GeneratePaymentDetails> result;
}

Mutation$GeneratePaymentDetails$HookResult useMutation$GeneratePaymentDetails([
  WidgetOptions$Mutation$GeneratePaymentDetails? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$GeneratePaymentDetails(),
  );
  return Mutation$GeneratePaymentDetails$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$GeneratePaymentDetails>
useWatchMutation$GeneratePaymentDetails(
  WatchOptions$Mutation$GeneratePaymentDetails options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$GeneratePaymentDetails
    extends graphql.MutationOptions<Mutation$GeneratePaymentDetails> {
  WidgetOptions$Mutation$GeneratePaymentDetails({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$GeneratePaymentDetails? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$GeneratePaymentDetails? onCompleted,
    graphql.OnMutationUpdate<Mutation$GeneratePaymentDetails>? update,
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
                     : _parserFn$Mutation$GeneratePaymentDetails(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationGeneratePaymentDetails,
         parserFn: _parserFn$Mutation$GeneratePaymentDetails,
       );

  final OnMutationCompleted$Mutation$GeneratePaymentDetails?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$GeneratePaymentDetails =
    graphql.MultiSourceResult<Mutation$GeneratePaymentDetails> Function(
      Variables$Mutation$GeneratePaymentDetails, {
      Object? optimisticResult,
      Mutation$GeneratePaymentDetails? typedOptimisticResult,
    });
typedef Builder$Mutation$GeneratePaymentDetails =
    widgets.Widget Function(
      RunMutation$Mutation$GeneratePaymentDetails,
      graphql.QueryResult<Mutation$GeneratePaymentDetails>?,
    );

class Mutation$GeneratePaymentDetails$Widget
    extends graphql_flutter.Mutation<Mutation$GeneratePaymentDetails> {
  Mutation$GeneratePaymentDetails$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$GeneratePaymentDetails? options,
    required Builder$Mutation$GeneratePaymentDetails builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$GeneratePaymentDetails(),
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

class Mutation$GeneratePaymentDetails$generatePaymentDetails {
  Mutation$GeneratePaymentDetails$generatePaymentDetails({
    required this.id,
    this.accounts,
    this.$__typename = 'Delivery',
  });

  factory Mutation$GeneratePaymentDetails$generatePaymentDetails.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$accounts = json['accounts'];
    final l$$__typename = json['__typename'];
    return Mutation$GeneratePaymentDetails$generatePaymentDetails(
      id: (l$id as String),
      accounts: (l$accounts as List<dynamic>?)
          ?.map(
            (e) =>
                Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final List<Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts>?
  accounts;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$accounts = accounts;
    _resultData['accounts'] = l$accounts?.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$id = id;
    final l$accounts = accounts;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$accounts == null ? null : Object.hashAll(l$accounts.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$GeneratePaymentDetails$generatePaymentDetails ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$GeneratePaymentDetails$generatePaymentDetails
    on Mutation$GeneratePaymentDetails$generatePaymentDetails {
  CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails<
    Mutation$GeneratePaymentDetails$generatePaymentDetails
  >
  get copyWith =>
      CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails<
  TRes
> {
  factory CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails(
    Mutation$GeneratePaymentDetails$generatePaymentDetails instance,
    TRes Function(Mutation$GeneratePaymentDetails$generatePaymentDetails) then,
  ) = _CopyWithImpl$Mutation$GeneratePaymentDetails$generatePaymentDetails;

  factory CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$GeneratePaymentDetails$generatePaymentDetails;

  TRes call({
    String? id,
    List<Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts>?
    accounts,
    String? $__typename,
  });
  TRes accounts(
    Iterable<Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts>?
    Function(
      Iterable<
        CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts<
          Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts
        >
      >?,
    )
    _fn,
  );
}

class _CopyWithImpl$Mutation$GeneratePaymentDetails$generatePaymentDetails<TRes>
    implements
        CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails<TRes> {
  _CopyWithImpl$Mutation$GeneratePaymentDetails$generatePaymentDetails(
    this._instance,
    this._then,
  );

  final Mutation$GeneratePaymentDetails$generatePaymentDetails _instance;

  final TRes Function(Mutation$GeneratePaymentDetails$generatePaymentDetails)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? accounts = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$GeneratePaymentDetails$generatePaymentDetails(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      accounts: accounts == _undefined
          ? _instance.accounts
          : (accounts
                as List<
                  Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts
                >?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes accounts(
    Iterable<Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts>?
    Function(
      Iterable<
        CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts<
          Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts
        >
      >?,
    )
    _fn,
  ) => call(
    accounts: _fn(
      _instance.accounts?.map(
        (e) =>
            CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts(
              e,
              (i) => i,
            ),
      ),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Mutation$GeneratePaymentDetails$generatePaymentDetails<
  TRes
>
    implements
        CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails<TRes> {
  _CopyWithStubImpl$Mutation$GeneratePaymentDetails$generatePaymentDetails(
    this._res,
  );

  TRes _res;

  call({
    String? id,
    List<Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts>?
    accounts,
    String? $__typename,
  }) => _res;

  accounts(_fn) => _res;
}

class Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts {
  Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts({
    required this.accountName,
    required this.accountNumber,
    required this.bankName,
    required this.externalReference,
    required this.status,
    required this.createdAt,
    required this.expiresAt,
    this.$__typename = 'Account',
  });

  factory Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts.fromJson(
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
    return Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts(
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
    if (other
            is! Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts ||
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

extension UtilityExtension$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts
    on Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts {
  CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts<
    Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts
  >
  get copyWith =>
      CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts<
  TRes
> {
  factory CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts(
    Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts instance,
    TRes Function(
      Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts,
    )
    then,
  ) = _CopyWithImpl$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts;

  factory CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts;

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

class _CopyWithImpl$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts<
  TRes
>
    implements
        CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts<
          TRes
        > {
  _CopyWithImpl$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts(
    this._instance,
    this._then,
  );

  final Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts
  _instance;

  final TRes Function(
    Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts,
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
    Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts(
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

class _CopyWithStubImpl$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts<
  TRes
>
    implements
        CopyWith$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts<
          TRes
        > {
  _CopyWithStubImpl$Mutation$GeneratePaymentDetails$generatePaymentDetails$accounts(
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
