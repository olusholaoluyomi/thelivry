import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$UpdatePartnerDetail {
  factory Variables$Mutation$UpdatePartnerDetail({
    required Input$UpdatePartnerDetailInput updatePartnerDetailInput,
  }) => Variables$Mutation$UpdatePartnerDetail._({
    r'updatePartnerDetailInput': updatePartnerDetailInput,
  });

  Variables$Mutation$UpdatePartnerDetail._(this._$data);

  factory Variables$Mutation$UpdatePartnerDetail.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$updatePartnerDetailInput = data['updatePartnerDetailInput'];
    result$data['updatePartnerDetailInput'] =
        Input$UpdatePartnerDetailInput.fromJson(
          (l$updatePartnerDetailInput as Map<String, dynamic>),
        );
    return Variables$Mutation$UpdatePartnerDetail._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$UpdatePartnerDetailInput get updatePartnerDetailInput =>
      (_$data['updatePartnerDetailInput'] as Input$UpdatePartnerDetailInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$updatePartnerDetailInput = updatePartnerDetailInput;
    result$data['updatePartnerDetailInput'] = l$updatePartnerDetailInput
        .toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$UpdatePartnerDetail<
    Variables$Mutation$UpdatePartnerDetail
  >
  get copyWith =>
      CopyWith$Variables$Mutation$UpdatePartnerDetail(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UpdatePartnerDetail ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updatePartnerDetailInput = updatePartnerDetailInput;
    final lOther$updatePartnerDetailInput = other.updatePartnerDetailInput;
    if (l$updatePartnerDetailInput != lOther$updatePartnerDetailInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$updatePartnerDetailInput = updatePartnerDetailInput;
    return Object.hashAll([l$updatePartnerDetailInput]);
  }
}

abstract class CopyWith$Variables$Mutation$UpdatePartnerDetail<TRes> {
  factory CopyWith$Variables$Mutation$UpdatePartnerDetail(
    Variables$Mutation$UpdatePartnerDetail instance,
    TRes Function(Variables$Mutation$UpdatePartnerDetail) then,
  ) = _CopyWithImpl$Variables$Mutation$UpdatePartnerDetail;

  factory CopyWith$Variables$Mutation$UpdatePartnerDetail.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UpdatePartnerDetail;

  TRes call({Input$UpdatePartnerDetailInput? updatePartnerDetailInput});
}

class _CopyWithImpl$Variables$Mutation$UpdatePartnerDetail<TRes>
    implements CopyWith$Variables$Mutation$UpdatePartnerDetail<TRes> {
  _CopyWithImpl$Variables$Mutation$UpdatePartnerDetail(
    this._instance,
    this._then,
  );

  final Variables$Mutation$UpdatePartnerDetail _instance;

  final TRes Function(Variables$Mutation$UpdatePartnerDetail) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? updatePartnerDetailInput = _undefined}) => _then(
    Variables$Mutation$UpdatePartnerDetail._({
      ..._instance._$data,
      if (updatePartnerDetailInput != _undefined &&
          updatePartnerDetailInput != null)
        'updatePartnerDetailInput':
            (updatePartnerDetailInput as Input$UpdatePartnerDetailInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UpdatePartnerDetail<TRes>
    implements CopyWith$Variables$Mutation$UpdatePartnerDetail<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UpdatePartnerDetail(this._res);

  TRes _res;

  call({Input$UpdatePartnerDetailInput? updatePartnerDetailInput}) => _res;
}

class Mutation$UpdatePartnerDetail {
  Mutation$UpdatePartnerDetail({
    required this.updatePartnerDetail,
    this.$__typename = 'Mutation',
  });

  factory Mutation$UpdatePartnerDetail.fromJson(Map<String, dynamic> json) {
    final l$updatePartnerDetail = json['updatePartnerDetail'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdatePartnerDetail(
      updatePartnerDetail:
          Mutation$UpdatePartnerDetail$updatePartnerDetail.fromJson(
            (l$updatePartnerDetail as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$UpdatePartnerDetail$updatePartnerDetail updatePartnerDetail;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$updatePartnerDetail = updatePartnerDetail;
    _resultData['updatePartnerDetail'] = l$updatePartnerDetail.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$updatePartnerDetail = updatePartnerDetail;
    final l$$__typename = $__typename;
    return Object.hashAll([l$updatePartnerDetail, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdatePartnerDetail ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updatePartnerDetail = updatePartnerDetail;
    final lOther$updatePartnerDetail = other.updatePartnerDetail;
    if (l$updatePartnerDetail != lOther$updatePartnerDetail) {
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

extension UtilityExtension$Mutation$UpdatePartnerDetail
    on Mutation$UpdatePartnerDetail {
  CopyWith$Mutation$UpdatePartnerDetail<Mutation$UpdatePartnerDetail>
  get copyWith => CopyWith$Mutation$UpdatePartnerDetail(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdatePartnerDetail<TRes> {
  factory CopyWith$Mutation$UpdatePartnerDetail(
    Mutation$UpdatePartnerDetail instance,
    TRes Function(Mutation$UpdatePartnerDetail) then,
  ) = _CopyWithImpl$Mutation$UpdatePartnerDetail;

  factory CopyWith$Mutation$UpdatePartnerDetail.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdatePartnerDetail;

  TRes call({
    Mutation$UpdatePartnerDetail$updatePartnerDetail? updatePartnerDetail,
    String? $__typename,
  });
  CopyWith$Mutation$UpdatePartnerDetail$updatePartnerDetail<TRes>
  get updatePartnerDetail;
}

class _CopyWithImpl$Mutation$UpdatePartnerDetail<TRes>
    implements CopyWith$Mutation$UpdatePartnerDetail<TRes> {
  _CopyWithImpl$Mutation$UpdatePartnerDetail(this._instance, this._then);

  final Mutation$UpdatePartnerDetail _instance;

  final TRes Function(Mutation$UpdatePartnerDetail) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updatePartnerDetail = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdatePartnerDetail(
      updatePartnerDetail:
          updatePartnerDetail == _undefined || updatePartnerDetail == null
          ? _instance.updatePartnerDetail
          : (updatePartnerDetail
                as Mutation$UpdatePartnerDetail$updatePartnerDetail),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdatePartnerDetail$updatePartnerDetail<TRes>
  get updatePartnerDetail {
    final local$updatePartnerDetail = _instance.updatePartnerDetail;
    return CopyWith$Mutation$UpdatePartnerDetail$updatePartnerDetail(
      local$updatePartnerDetail,
      (e) => call(updatePartnerDetail: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$UpdatePartnerDetail<TRes>
    implements CopyWith$Mutation$UpdatePartnerDetail<TRes> {
  _CopyWithStubImpl$Mutation$UpdatePartnerDetail(this._res);

  TRes _res;

  call({
    Mutation$UpdatePartnerDetail$updatePartnerDetail? updatePartnerDetail,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$UpdatePartnerDetail$updatePartnerDetail<TRes>
  get updatePartnerDetail =>
      CopyWith$Mutation$UpdatePartnerDetail$updatePartnerDetail.stub(_res);
}

const documentNodeMutationUpdatePartnerDetail = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UpdatePartnerDetail'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(
            name: NameNode(value: 'updatePartnerDetailInput'),
          ),
          type: NamedTypeNode(
            name: NameNode(value: 'UpdatePartnerDetailInput'),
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
            name: NameNode(value: 'updatePartnerDetail'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'updatePartnerDetailInput'),
                value: VariableNode(
                  name: NameNode(value: 'updatePartnerDetailInput'),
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
Mutation$UpdatePartnerDetail _parserFn$Mutation$UpdatePartnerDetail(
  Map<String, dynamic> data,
) => Mutation$UpdatePartnerDetail.fromJson(data);
typedef OnMutationCompleted$Mutation$UpdatePartnerDetail =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$UpdatePartnerDetail?,
    );

class Options$Mutation$UpdatePartnerDetail
    extends graphql.MutationOptions<Mutation$UpdatePartnerDetail> {
  Options$Mutation$UpdatePartnerDetail({
    String? operationName,
    required Variables$Mutation$UpdatePartnerDetail variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdatePartnerDetail? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdatePartnerDetail? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdatePartnerDetail>? update,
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
                     : _parserFn$Mutation$UpdatePartnerDetail(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdatePartnerDetail,
         parserFn: _parserFn$Mutation$UpdatePartnerDetail,
       );

  final OnMutationCompleted$Mutation$UpdatePartnerDetail? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$UpdatePartnerDetail
    extends graphql.WatchQueryOptions<Mutation$UpdatePartnerDetail> {
  WatchOptions$Mutation$UpdatePartnerDetail({
    String? operationName,
    required Variables$Mutation$UpdatePartnerDetail variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdatePartnerDetail? typedOptimisticResult,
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
         document: documentNodeMutationUpdatePartnerDetail,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$UpdatePartnerDetail,
       );
}

extension ClientExtension$Mutation$UpdatePartnerDetail
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$UpdatePartnerDetail>>
  mutate$UpdatePartnerDetail(
    Options$Mutation$UpdatePartnerDetail options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$UpdatePartnerDetail>
  watchMutation$UpdatePartnerDetail(
    WatchOptions$Mutation$UpdatePartnerDetail options,
  ) => this.watchMutation(options);
}

class Mutation$UpdatePartnerDetail$HookResult {
  Mutation$UpdatePartnerDetail$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$UpdatePartnerDetail runMutation;

  final graphql.QueryResult<Mutation$UpdatePartnerDetail> result;
}

Mutation$UpdatePartnerDetail$HookResult useMutation$UpdatePartnerDetail([
  WidgetOptions$Mutation$UpdatePartnerDetail? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$UpdatePartnerDetail(),
  );
  return Mutation$UpdatePartnerDetail$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$UpdatePartnerDetail>
useWatchMutation$UpdatePartnerDetail(
  WatchOptions$Mutation$UpdatePartnerDetail options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$UpdatePartnerDetail
    extends graphql.MutationOptions<Mutation$UpdatePartnerDetail> {
  WidgetOptions$Mutation$UpdatePartnerDetail({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdatePartnerDetail? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdatePartnerDetail? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdatePartnerDetail>? update,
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
                     : _parserFn$Mutation$UpdatePartnerDetail(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdatePartnerDetail,
         parserFn: _parserFn$Mutation$UpdatePartnerDetail,
       );

  final OnMutationCompleted$Mutation$UpdatePartnerDetail? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$UpdatePartnerDetail =
    graphql.MultiSourceResult<Mutation$UpdatePartnerDetail> Function(
      Variables$Mutation$UpdatePartnerDetail, {
      Object? optimisticResult,
      Mutation$UpdatePartnerDetail? typedOptimisticResult,
    });
typedef Builder$Mutation$UpdatePartnerDetail =
    widgets.Widget Function(
      RunMutation$Mutation$UpdatePartnerDetail,
      graphql.QueryResult<Mutation$UpdatePartnerDetail>?,
    );

class Mutation$UpdatePartnerDetail$Widget
    extends graphql_flutter.Mutation<Mutation$UpdatePartnerDetail> {
  Mutation$UpdatePartnerDetail$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$UpdatePartnerDetail? options,
    required Builder$Mutation$UpdatePartnerDetail builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$UpdatePartnerDetail(),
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

class Mutation$UpdatePartnerDetail$updatePartnerDetail {
  Mutation$UpdatePartnerDetail$updatePartnerDetail({
    required this.id,
    this.$__typename = 'PartnerDetails',
  });

  factory Mutation$UpdatePartnerDetail$updatePartnerDetail.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdatePartnerDetail$updatePartnerDetail(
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
    if (other is! Mutation$UpdatePartnerDetail$updatePartnerDetail ||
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

extension UtilityExtension$Mutation$UpdatePartnerDetail$updatePartnerDetail
    on Mutation$UpdatePartnerDetail$updatePartnerDetail {
  CopyWith$Mutation$UpdatePartnerDetail$updatePartnerDetail<
    Mutation$UpdatePartnerDetail$updatePartnerDetail
  >
  get copyWith =>
      CopyWith$Mutation$UpdatePartnerDetail$updatePartnerDetail(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdatePartnerDetail$updatePartnerDetail<TRes> {
  factory CopyWith$Mutation$UpdatePartnerDetail$updatePartnerDetail(
    Mutation$UpdatePartnerDetail$updatePartnerDetail instance,
    TRes Function(Mutation$UpdatePartnerDetail$updatePartnerDetail) then,
  ) = _CopyWithImpl$Mutation$UpdatePartnerDetail$updatePartnerDetail;

  factory CopyWith$Mutation$UpdatePartnerDetail$updatePartnerDetail.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$UpdatePartnerDetail$updatePartnerDetail;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$UpdatePartnerDetail$updatePartnerDetail<TRes>
    implements CopyWith$Mutation$UpdatePartnerDetail$updatePartnerDetail<TRes> {
  _CopyWithImpl$Mutation$UpdatePartnerDetail$updatePartnerDetail(
    this._instance,
    this._then,
  );

  final Mutation$UpdatePartnerDetail$updatePartnerDetail _instance;

  final TRes Function(Mutation$UpdatePartnerDetail$updatePartnerDetail) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$UpdatePartnerDetail$updatePartnerDetail(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$UpdatePartnerDetail$updatePartnerDetail<TRes>
    implements CopyWith$Mutation$UpdatePartnerDetail$updatePartnerDetail<TRes> {
  _CopyWithStubImpl$Mutation$UpdatePartnerDetail$updatePartnerDetail(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}
