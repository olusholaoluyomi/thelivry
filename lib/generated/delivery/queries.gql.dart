import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Query$GetAllDeliveries {
  factory Variables$Query$GetAllDeliveries({
    Input$FilterDeliveryInput? filterDeliveryInput,
    int? limit,
    int? page,
  }) => Variables$Query$GetAllDeliveries._({
    if (filterDeliveryInput != null)
      r'filterDeliveryInput': filterDeliveryInput,
    if (limit != null) r'limit': limit,
    if (page != null) r'page': page,
  });

  Variables$Query$GetAllDeliveries._(this._$data);

  factory Variables$Query$GetAllDeliveries.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filterDeliveryInput')) {
      final l$filterDeliveryInput = data['filterDeliveryInput'];
      result$data['filterDeliveryInput'] = l$filterDeliveryInput == null
          ? null
          : Input$FilterDeliveryInput.fromJson(
              (l$filterDeliveryInput as Map<String, dynamic>),
            );
    }
    if (data.containsKey('limit')) {
      final l$limit = data['limit'];
      result$data['limit'] = (l$limit as int?);
    }
    if (data.containsKey('page')) {
      final l$page = data['page'];
      result$data['page'] = (l$page as int?);
    }
    return Variables$Query$GetAllDeliveries._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$FilterDeliveryInput? get filterDeliveryInput =>
      (_$data['filterDeliveryInput'] as Input$FilterDeliveryInput?);

  int? get limit => (_$data['limit'] as int?);

  int? get page => (_$data['page'] as int?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filterDeliveryInput')) {
      final l$filterDeliveryInput = filterDeliveryInput;
      result$data['filterDeliveryInput'] = l$filterDeliveryInput?.toJson();
    }
    if (_$data.containsKey('limit')) {
      final l$limit = limit;
      result$data['limit'] = l$limit;
    }
    if (_$data.containsKey('page')) {
      final l$page = page;
      result$data['page'] = l$page;
    }
    return result$data;
  }

  CopyWith$Variables$Query$GetAllDeliveries<Variables$Query$GetAllDeliveries>
  get copyWith => CopyWith$Variables$Query$GetAllDeliveries(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetAllDeliveries ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filterDeliveryInput = filterDeliveryInput;
    final lOther$filterDeliveryInput = other.filterDeliveryInput;
    if (_$data.containsKey('filterDeliveryInput') !=
        other._$data.containsKey('filterDeliveryInput')) {
      return false;
    }
    if (l$filterDeliveryInput != lOther$filterDeliveryInput) {
      return false;
    }
    final l$limit = limit;
    final lOther$limit = other.limit;
    if (_$data.containsKey('limit') != other._$data.containsKey('limit')) {
      return false;
    }
    if (l$limit != lOther$limit) {
      return false;
    }
    final l$page = page;
    final lOther$page = other.page;
    if (_$data.containsKey('page') != other._$data.containsKey('page')) {
      return false;
    }
    if (l$page != lOther$page) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filterDeliveryInput = filterDeliveryInput;
    final l$limit = limit;
    final l$page = page;
    return Object.hashAll([
      _$data.containsKey('filterDeliveryInput')
          ? l$filterDeliveryInput
          : const {},
      _$data.containsKey('limit') ? l$limit : const {},
      _$data.containsKey('page') ? l$page : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$GetAllDeliveries<TRes> {
  factory CopyWith$Variables$Query$GetAllDeliveries(
    Variables$Query$GetAllDeliveries instance,
    TRes Function(Variables$Query$GetAllDeliveries) then,
  ) = _CopyWithImpl$Variables$Query$GetAllDeliveries;

  factory CopyWith$Variables$Query$GetAllDeliveries.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetAllDeliveries;

  TRes call({
    Input$FilterDeliveryInput? filterDeliveryInput,
    int? limit,
    int? page,
  });
}

class _CopyWithImpl$Variables$Query$GetAllDeliveries<TRes>
    implements CopyWith$Variables$Query$GetAllDeliveries<TRes> {
  _CopyWithImpl$Variables$Query$GetAllDeliveries(this._instance, this._then);

  final Variables$Query$GetAllDeliveries _instance;

  final TRes Function(Variables$Query$GetAllDeliveries) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? filterDeliveryInput = _undefined,
    Object? limit = _undefined,
    Object? page = _undefined,
  }) => _then(
    Variables$Query$GetAllDeliveries._({
      ..._instance._$data,
      if (filterDeliveryInput != _undefined)
        'filterDeliveryInput':
            (filterDeliveryInput as Input$FilterDeliveryInput?),
      if (limit != _undefined) 'limit': (limit as int?),
      if (page != _undefined) 'page': (page as int?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetAllDeliveries<TRes>
    implements CopyWith$Variables$Query$GetAllDeliveries<TRes> {
  _CopyWithStubImpl$Variables$Query$GetAllDeliveries(this._res);

  TRes _res;

  call({
    Input$FilterDeliveryInput? filterDeliveryInput,
    int? limit,
    int? page,
  }) => _res;
}

class Query$GetAllDeliveries {
  Query$GetAllDeliveries({
    required this.getAllDeliveries,
    this.$__typename = 'Query',
  });

  factory Query$GetAllDeliveries.fromJson(Map<String, dynamic> json) {
    final l$getAllDeliveries = json['getAllDeliveries'];
    final l$$__typename = json['__typename'];
    return Query$GetAllDeliveries(
      getAllDeliveries: Query$GetAllDeliveries$getAllDeliveries.fromJson(
        (l$getAllDeliveries as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetAllDeliveries$getAllDeliveries getAllDeliveries;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getAllDeliveries = getAllDeliveries;
    _resultData['getAllDeliveries'] = l$getAllDeliveries.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getAllDeliveries = getAllDeliveries;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getAllDeliveries, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllDeliveries || runtimeType != other.runtimeType) {
      return false;
    }
    final l$getAllDeliveries = getAllDeliveries;
    final lOther$getAllDeliveries = other.getAllDeliveries;
    if (l$getAllDeliveries != lOther$getAllDeliveries) {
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

extension UtilityExtension$Query$GetAllDeliveries on Query$GetAllDeliveries {
  CopyWith$Query$GetAllDeliveries<Query$GetAllDeliveries> get copyWith =>
      CopyWith$Query$GetAllDeliveries(this, (i) => i);
}

abstract class CopyWith$Query$GetAllDeliveries<TRes> {
  factory CopyWith$Query$GetAllDeliveries(
    Query$GetAllDeliveries instance,
    TRes Function(Query$GetAllDeliveries) then,
  ) = _CopyWithImpl$Query$GetAllDeliveries;

  factory CopyWith$Query$GetAllDeliveries.stub(TRes res) =
      _CopyWithStubImpl$Query$GetAllDeliveries;

  TRes call({
    Query$GetAllDeliveries$getAllDeliveries? getAllDeliveries,
    String? $__typename,
  });
  CopyWith$Query$GetAllDeliveries$getAllDeliveries<TRes> get getAllDeliveries;
}

class _CopyWithImpl$Query$GetAllDeliveries<TRes>
    implements CopyWith$Query$GetAllDeliveries<TRes> {
  _CopyWithImpl$Query$GetAllDeliveries(this._instance, this._then);

  final Query$GetAllDeliveries _instance;

  final TRes Function(Query$GetAllDeliveries) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getAllDeliveries = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllDeliveries(
      getAllDeliveries:
          getAllDeliveries == _undefined || getAllDeliveries == null
          ? _instance.getAllDeliveries
          : (getAllDeliveries as Query$GetAllDeliveries$getAllDeliveries),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetAllDeliveries$getAllDeliveries<TRes> get getAllDeliveries {
    final local$getAllDeliveries = _instance.getAllDeliveries;
    return CopyWith$Query$GetAllDeliveries$getAllDeliveries(
      local$getAllDeliveries,
      (e) => call(getAllDeliveries: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetAllDeliveries<TRes>
    implements CopyWith$Query$GetAllDeliveries<TRes> {
  _CopyWithStubImpl$Query$GetAllDeliveries(this._res);

  TRes _res;

  call({
    Query$GetAllDeliveries$getAllDeliveries? getAllDeliveries,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetAllDeliveries$getAllDeliveries<TRes> get getAllDeliveries =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries.stub(_res);
}

const documentNodeQueryGetAllDeliveries = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetAllDeliveries'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filterDeliveryInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'FilterDeliveryInput'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'limit')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'page')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getAllDeliveries'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filterDeliveryInput'),
                value: VariableNode(
                  name: NameNode(value: 'filterDeliveryInput'),
                ),
              ),
              ArgumentNode(
                name: NameNode(value: 'limit'),
                value: VariableNode(name: NameNode(value: 'limit')),
              ),
              ArgumentNode(
                name: NameNode(value: 'page'),
                value: VariableNode(name: NameNode(value: 'page')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'items'),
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
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'currentPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'itemCount'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'itemsPerPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'totalItems'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'totalPages'),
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
Query$GetAllDeliveries _parserFn$Query$GetAllDeliveries(
  Map<String, dynamic> data,
) => Query$GetAllDeliveries.fromJson(data);
typedef OnQueryComplete$Query$GetAllDeliveries =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetAllDeliveries?);

class Options$Query$GetAllDeliveries
    extends graphql.QueryOptions<Query$GetAllDeliveries> {
  Options$Query$GetAllDeliveries({
    String? operationName,
    Variables$Query$GetAllDeliveries? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetAllDeliveries? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetAllDeliveries? onComplete,
    graphql.OnQueryError? onError,
  }) : onCompleteWithParsed = onComplete,
       super(
         variables: variables?.toJson() ?? {},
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
                 data == null ? null : _parserFn$Query$GetAllDeliveries(data),
               ),
         onError: onError,
         document: documentNodeQueryGetAllDeliveries,
         parserFn: _parserFn$Query$GetAllDeliveries,
       );

  final OnQueryComplete$Query$GetAllDeliveries? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetAllDeliveries
    extends graphql.WatchQueryOptions<Query$GetAllDeliveries> {
  WatchOptions$Query$GetAllDeliveries({
    String? operationName,
    Variables$Query$GetAllDeliveries? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetAllDeliveries? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         variables: variables?.toJson() ?? {},
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeQueryGetAllDeliveries,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetAllDeliveries,
       );
}

class FetchMoreOptions$Query$GetAllDeliveries extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetAllDeliveries({
    required graphql.UpdateQuery updateQuery,
    Variables$Query$GetAllDeliveries? variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables?.toJson() ?? {},
         document: documentNodeQueryGetAllDeliveries,
       );
}

extension ClientExtension$Query$GetAllDeliveries on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetAllDeliveries>> query$GetAllDeliveries([
    Options$Query$GetAllDeliveries? options,
  ]) async => await this.query(options ?? Options$Query$GetAllDeliveries());

  graphql.ObservableQuery<Query$GetAllDeliveries> watchQuery$GetAllDeliveries([
    WatchOptions$Query$GetAllDeliveries? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$GetAllDeliveries());

  void writeQuery$GetAllDeliveries({
    required Query$GetAllDeliveries data,
    Variables$Query$GetAllDeliveries? variables,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryGetAllDeliveries),
      variables: variables?.toJson() ?? const {},
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetAllDeliveries? readQuery$GetAllDeliveries({
    Variables$Query$GetAllDeliveries? variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetAllDeliveries,
        ),
        variables: variables?.toJson() ?? const {},
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetAllDeliveries.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetAllDeliveries>
useQuery$GetAllDeliveries([Options$Query$GetAllDeliveries? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetAllDeliveries());
graphql.ObservableQuery<Query$GetAllDeliveries> useWatchQuery$GetAllDeliveries([
  WatchOptions$Query$GetAllDeliveries? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetAllDeliveries(),
);

class Query$GetAllDeliveries$Widget
    extends graphql_flutter.Query<Query$GetAllDeliveries> {
  Query$GetAllDeliveries$Widget({
    widgets.Key? key,
    Options$Query$GetAllDeliveries? options,
    required graphql_flutter.QueryBuilder<Query$GetAllDeliveries> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetAllDeliveries(),
         builder: builder,
       );
}

class Query$GetAllDeliveries$getAllDeliveries {
  Query$GetAllDeliveries$getAllDeliveries({
    this.items,
    this.pageInfo,
    this.$__typename = 'DeliveryPaginated',
  });

  factory Query$GetAllDeliveries$getAllDeliveries.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$items = json['items'];
    final l$pageInfo = json['pageInfo'];
    final l$$__typename = json['__typename'];
    return Query$GetAllDeliveries$getAllDeliveries(
      items: (l$items as List<dynamic>?)
          ?.map(
            (e) => Query$GetAllDeliveries$getAllDeliveries$items.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      pageInfo: l$pageInfo == null
          ? null
          : Query$GetAllDeliveries$getAllDeliveries$pageInfo.fromJson(
              (l$pageInfo as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetAllDeliveries$getAllDeliveries$items>? items;

  final Query$GetAllDeliveries$getAllDeliveries$pageInfo? pageInfo;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$items = items;
    _resultData['items'] = l$items?.map((e) => e.toJson()).toList();
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$items = items;
    final l$pageInfo = pageInfo;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$items == null ? null : Object.hashAll(l$items.map((v) => v)),
      l$pageInfo,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllDeliveries$getAllDeliveries ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$items = items;
    final lOther$items = other.items;
    if (l$items != null && lOther$items != null) {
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
    } else if (l$items != lOther$items) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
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

extension UtilityExtension$Query$GetAllDeliveries$getAllDeliveries
    on Query$GetAllDeliveries$getAllDeliveries {
  CopyWith$Query$GetAllDeliveries$getAllDeliveries<
    Query$GetAllDeliveries$getAllDeliveries
  >
  get copyWith =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries(this, (i) => i);
}

abstract class CopyWith$Query$GetAllDeliveries$getAllDeliveries<TRes> {
  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries(
    Query$GetAllDeliveries$getAllDeliveries instance,
    TRes Function(Query$GetAllDeliveries$getAllDeliveries) then,
  ) = _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries;

  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries.stub(TRes res) =
      _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries;

  TRes call({
    List<Query$GetAllDeliveries$getAllDeliveries$items>? items,
    Query$GetAllDeliveries$getAllDeliveries$pageInfo? pageInfo,
    String? $__typename,
  });
  TRes items(
    Iterable<Query$GetAllDeliveries$getAllDeliveries$items>? Function(
      Iterable<
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items<
          Query$GetAllDeliveries$getAllDeliveries$items
        >
      >?,
    )
    _fn,
  );
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$pageInfo<TRes> get pageInfo;
}

class _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries<TRes>
    implements CopyWith$Query$GetAllDeliveries$getAllDeliveries<TRes> {
  _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries(
    this._instance,
    this._then,
  );

  final Query$GetAllDeliveries$getAllDeliveries _instance;

  final TRes Function(Query$GetAllDeliveries$getAllDeliveries) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? items = _undefined,
    Object? pageInfo = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllDeliveries$getAllDeliveries(
      items: items == _undefined
          ? _instance.items
          : (items as List<Query$GetAllDeliveries$getAllDeliveries$items>?),
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo as Query$GetAllDeliveries$getAllDeliveries$pageInfo?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes items(
    Iterable<Query$GetAllDeliveries$getAllDeliveries$items>? Function(
      Iterable<
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items<
          Query$GetAllDeliveries$getAllDeliveries$items
        >
      >?,
    )
    _fn,
  ) => call(
    items: _fn(
      _instance.items?.map(
        (e) =>
            CopyWith$Query$GetAllDeliveries$getAllDeliveries$items(e, (i) => i),
      ),
    )?.toList(),
  );

  CopyWith$Query$GetAllDeliveries$getAllDeliveries$pageInfo<TRes> get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return local$pageInfo == null
        ? CopyWith$Query$GetAllDeliveries$getAllDeliveries$pageInfo.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetAllDeliveries$getAllDeliveries$pageInfo(
            local$pageInfo,
            (e) => call(pageInfo: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries<TRes>
    implements CopyWith$Query$GetAllDeliveries$getAllDeliveries<TRes> {
  _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries(this._res);

  TRes _res;

  call({
    List<Query$GetAllDeliveries$getAllDeliveries$items>? items,
    Query$GetAllDeliveries$getAllDeliveries$pageInfo? pageInfo,
    String? $__typename,
  }) => _res;

  items(_fn) => _res;

  CopyWith$Query$GetAllDeliveries$getAllDeliveries$pageInfo<TRes>
  get pageInfo =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries$pageInfo.stub(_res);
}

class Query$GetAllDeliveries$getAllDeliveries$items {
  Query$GetAllDeliveries$getAllDeliveries$items({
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

  factory Query$GetAllDeliveries$getAllDeliveries$items.fromJson(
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
    return Query$GetAllDeliveries$getAllDeliveries$items(
      id: (l$id as String),
      type: fromJson$Enum$DeliveryType((l$type as String)),
      status: fromJson$Enum$DeliveryStatus((l$status as String)),
      deliveryId: (l$deliveryId as String),
      estimatedTime: (l$estimatedTime as num).toDouble(),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      pickUp: l$pickUp == null
          ? null
          : Query$GetAllDeliveries$getAllDeliveries$items$pickUp.fromJson(
              (l$pickUp as Map<String, dynamic>),
            ),
      dropOff: Query$GetAllDeliveries$getAllDeliveries$items$dropOff.fromJson(
        (l$dropOff as Map<String, dynamic>),
      ),
      recipient: l$recipient == null
          ? null
          : Query$GetAllDeliveries$getAllDeliveries$items$recipient.fromJson(
              (l$recipient as Map<String, dynamic>),
            ),
      packages: (l$packages as List<dynamic>?)
          ?.map(
            (e) =>
                Query$GetAllDeliveries$getAllDeliveries$items$packages.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      stops: (l$stops as List<dynamic>?)
          ?.map(
            (e) => Query$GetAllDeliveries$getAllDeliveries$items$stops.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      user: Query$GetAllDeliveries$getAllDeliveries$items$user.fromJson(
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

  final Query$GetAllDeliveries$getAllDeliveries$items$pickUp? pickUp;

  final Query$GetAllDeliveries$getAllDeliveries$items$dropOff dropOff;

  final Query$GetAllDeliveries$getAllDeliveries$items$recipient? recipient;

  final List<Query$GetAllDeliveries$getAllDeliveries$items$packages>? packages;

  final List<Query$GetAllDeliveries$getAllDeliveries$items$stops>? stops;

  final Query$GetAllDeliveries$getAllDeliveries$items$user user;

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
    if (other is! Query$GetAllDeliveries$getAllDeliveries$items ||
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

extension UtilityExtension$Query$GetAllDeliveries$getAllDeliveries$items
    on Query$GetAllDeliveries$getAllDeliveries$items {
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items<
    Query$GetAllDeliveries$getAllDeliveries$items
  >
  get copyWith =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries$items(this, (i) => i);
}

abstract class CopyWith$Query$GetAllDeliveries$getAllDeliveries$items<TRes> {
  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items(
    Query$GetAllDeliveries$getAllDeliveries$items instance,
    TRes Function(Query$GetAllDeliveries$getAllDeliveries$items) then,
  ) = _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items;

  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items;

  TRes call({
    String? id,
    Enum$DeliveryType? type,
    Enum$DeliveryStatus? status,
    String? deliveryId,
    double? estimatedTime,
    String? createdAt,
    String? updatedAt,
    Query$GetAllDeliveries$getAllDeliveries$items$pickUp? pickUp,
    Query$GetAllDeliveries$getAllDeliveries$items$dropOff? dropOff,
    Query$GetAllDeliveries$getAllDeliveries$items$recipient? recipient,
    List<Query$GetAllDeliveries$getAllDeliveries$items$packages>? packages,
    List<Query$GetAllDeliveries$getAllDeliveries$items$stops>? stops,
    Query$GetAllDeliveries$getAllDeliveries$items$user? user,
    String? $__typename,
  });
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$pickUp<TRes>
  get pickUp;
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$dropOff<TRes>
  get dropOff;
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$recipient<TRes>
  get recipient;
  TRes packages(
    Iterable<Query$GetAllDeliveries$getAllDeliveries$items$packages>? Function(
      Iterable<
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$packages<
          Query$GetAllDeliveries$getAllDeliveries$items$packages
        >
      >?,
    )
    _fn,
  );
  TRes stops(
    Iterable<Query$GetAllDeliveries$getAllDeliveries$items$stops>? Function(
      Iterable<
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops<
          Query$GetAllDeliveries$getAllDeliveries$items$stops
        >
      >?,
    )
    _fn,
  );
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$user<TRes> get user;
}

class _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items<TRes>
    implements CopyWith$Query$GetAllDeliveries$getAllDeliveries$items<TRes> {
  _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items(
    this._instance,
    this._then,
  );

  final Query$GetAllDeliveries$getAllDeliveries$items _instance;

  final TRes Function(Query$GetAllDeliveries$getAllDeliveries$items) _then;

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
    Query$GetAllDeliveries$getAllDeliveries$items(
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
          : (pickUp as Query$GetAllDeliveries$getAllDeliveries$items$pickUp?),
      dropOff: dropOff == _undefined || dropOff == null
          ? _instance.dropOff
          : (dropOff as Query$GetAllDeliveries$getAllDeliveries$items$dropOff),
      recipient: recipient == _undefined
          ? _instance.recipient
          : (recipient
                as Query$GetAllDeliveries$getAllDeliveries$items$recipient?),
      packages: packages == _undefined
          ? _instance.packages
          : (packages
                as List<
                  Query$GetAllDeliveries$getAllDeliveries$items$packages
                >?),
      stops: stops == _undefined
          ? _instance.stops
          : (stops
                as List<Query$GetAllDeliveries$getAllDeliveries$items$stops>?),
      user: user == _undefined || user == null
          ? _instance.user
          : (user as Query$GetAllDeliveries$getAllDeliveries$items$user),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$pickUp<TRes>
  get pickUp {
    final local$pickUp = _instance.pickUp;
    return local$pickUp == null
        ? CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$pickUp.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$pickUp(
            local$pickUp,
            (e) => call(pickUp: e),
          );
  }

  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$dropOff<TRes>
  get dropOff {
    final local$dropOff = _instance.dropOff;
    return CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$dropOff(
      local$dropOff,
      (e) => call(dropOff: e),
    );
  }

  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$recipient<TRes>
  get recipient {
    final local$recipient = _instance.recipient;
    return local$recipient == null
        ? CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$recipient.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$recipient(
            local$recipient,
            (e) => call(recipient: e),
          );
  }

  TRes packages(
    Iterable<Query$GetAllDeliveries$getAllDeliveries$items$packages>? Function(
      Iterable<
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$packages<
          Query$GetAllDeliveries$getAllDeliveries$items$packages
        >
      >?,
    )
    _fn,
  ) => call(
    packages: _fn(
      _instance.packages?.map(
        (e) => CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$packages(
          e,
          (i) => i,
        ),
      ),
    )?.toList(),
  );

  TRes stops(
    Iterable<Query$GetAllDeliveries$getAllDeliveries$items$stops>? Function(
      Iterable<
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops<
          Query$GetAllDeliveries$getAllDeliveries$items$stops
        >
      >?,
    )
    _fn,
  ) => call(
    stops: _fn(
      _instance.stops?.map(
        (e) => CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops(
          e,
          (i) => i,
        ),
      ),
    )?.toList(),
  );

  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$user<TRes> get user {
    final local$user = _instance.user;
    return CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$user(
      local$user,
      (e) => call(user: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items<TRes>
    implements CopyWith$Query$GetAllDeliveries$getAllDeliveries$items<TRes> {
  _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items(this._res);

  TRes _res;

  call({
    String? id,
    Enum$DeliveryType? type,
    Enum$DeliveryStatus? status,
    String? deliveryId,
    double? estimatedTime,
    String? createdAt,
    String? updatedAt,
    Query$GetAllDeliveries$getAllDeliveries$items$pickUp? pickUp,
    Query$GetAllDeliveries$getAllDeliveries$items$dropOff? dropOff,
    Query$GetAllDeliveries$getAllDeliveries$items$recipient? recipient,
    List<Query$GetAllDeliveries$getAllDeliveries$items$packages>? packages,
    List<Query$GetAllDeliveries$getAllDeliveries$items$stops>? stops,
    Query$GetAllDeliveries$getAllDeliveries$items$user? user,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$pickUp<TRes>
  get pickUp =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$pickUp.stub(_res);

  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$dropOff<TRes>
  get dropOff =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$dropOff.stub(_res);

  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$recipient<TRes>
  get recipient =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$recipient.stub(
        _res,
      );

  packages(_fn) => _res;

  stops(_fn) => _res;

  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$user<TRes> get user =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$user.stub(_res);
}

class Query$GetAllDeliveries$getAllDeliveries$items$pickUp {
  Query$GetAllDeliveries$getAllDeliveries$items$pickUp({
    required this.address,
    required this.coordinates,
    this.$__typename = 'Location',
  });

  factory Query$GetAllDeliveries$getAllDeliveries$items$pickUp.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$coordinates = json['coordinates'];
    final l$$__typename = json['__typename'];
    return Query$GetAllDeliveries$getAllDeliveries$items$pickUp(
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
    if (other is! Query$GetAllDeliveries$getAllDeliveries$items$pickUp ||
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

extension UtilityExtension$Query$GetAllDeliveries$getAllDeliveries$items$pickUp
    on Query$GetAllDeliveries$getAllDeliveries$items$pickUp {
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$pickUp<
    Query$GetAllDeliveries$getAllDeliveries$items$pickUp
  >
  get copyWith => CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$pickUp(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$pickUp<
  TRes
> {
  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$pickUp(
    Query$GetAllDeliveries$getAllDeliveries$items$pickUp instance,
    TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$pickUp) then,
  ) = _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$pickUp;

  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$pickUp.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$pickUp;

  TRes call({String? address, List<double>? coordinates, String? $__typename});
}

class _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$pickUp<TRes>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$pickUp<TRes> {
  _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$pickUp(
    this._instance,
    this._then,
  );

  final Query$GetAllDeliveries$getAllDeliveries$items$pickUp _instance;

  final TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$pickUp)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address = _undefined,
    Object? coordinates = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllDeliveries$getAllDeliveries$items$pickUp(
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

class _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$pickUp<
  TRes
>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$pickUp<TRes> {
  _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$pickUp(
    this._res,
  );

  TRes _res;

  call({String? address, List<double>? coordinates, String? $__typename}) =>
      _res;
}

class Query$GetAllDeliveries$getAllDeliveries$items$dropOff {
  Query$GetAllDeliveries$getAllDeliveries$items$dropOff({
    required this.address,
    required this.coordinates,
    this.$__typename = 'Location',
  });

  factory Query$GetAllDeliveries$getAllDeliveries$items$dropOff.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$coordinates = json['coordinates'];
    final l$$__typename = json['__typename'];
    return Query$GetAllDeliveries$getAllDeliveries$items$dropOff(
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
    if (other is! Query$GetAllDeliveries$getAllDeliveries$items$dropOff ||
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

extension UtilityExtension$Query$GetAllDeliveries$getAllDeliveries$items$dropOff
    on Query$GetAllDeliveries$getAllDeliveries$items$dropOff {
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$dropOff<
    Query$GetAllDeliveries$getAllDeliveries$items$dropOff
  >
  get copyWith =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$dropOff(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$dropOff<
  TRes
> {
  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$dropOff(
    Query$GetAllDeliveries$getAllDeliveries$items$dropOff instance,
    TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$dropOff) then,
  ) = _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$dropOff;

  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$dropOff.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$dropOff;

  TRes call({String? address, List<double>? coordinates, String? $__typename});
}

class _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$dropOff<TRes>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$dropOff<TRes> {
  _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$dropOff(
    this._instance,
    this._then,
  );

  final Query$GetAllDeliveries$getAllDeliveries$items$dropOff _instance;

  final TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$dropOff)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address = _undefined,
    Object? coordinates = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllDeliveries$getAllDeliveries$items$dropOff(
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

class _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$dropOff<
  TRes
>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$dropOff<TRes> {
  _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$dropOff(
    this._res,
  );

  TRes _res;

  call({String? address, List<double>? coordinates, String? $__typename}) =>
      _res;
}

class Query$GetAllDeliveries$getAllDeliveries$items$recipient {
  Query$GetAllDeliveries$getAllDeliveries$items$recipient({
    required this.name,
    required this.phoneNumber,
    this.$__typename = 'Recipient',
  });

  factory Query$GetAllDeliveries$getAllDeliveries$items$recipient.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Query$GetAllDeliveries$getAllDeliveries$items$recipient(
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
    if (other is! Query$GetAllDeliveries$getAllDeliveries$items$recipient ||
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

extension UtilityExtension$Query$GetAllDeliveries$getAllDeliveries$items$recipient
    on Query$GetAllDeliveries$getAllDeliveries$items$recipient {
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$recipient<
    Query$GetAllDeliveries$getAllDeliveries$items$recipient
  >
  get copyWith =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$recipient(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$recipient<
  TRes
> {
  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$recipient(
    Query$GetAllDeliveries$getAllDeliveries$items$recipient instance,
    TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$recipient) then,
  ) = _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$recipient;

  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$recipient.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$recipient;

  TRes call({String? name, String? phoneNumber, String? $__typename});
}

class _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$recipient<
  TRes
>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$recipient<TRes> {
  _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$recipient(
    this._instance,
    this._then,
  );

  final Query$GetAllDeliveries$getAllDeliveries$items$recipient _instance;

  final TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$recipient)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllDeliveries$getAllDeliveries$items$recipient(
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

class _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$recipient<
  TRes
>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$recipient<TRes> {
  _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$recipient(
    this._res,
  );

  TRes _res;

  call({String? name, String? phoneNumber, String? $__typename}) => _res;
}

class Query$GetAllDeliveries$getAllDeliveries$items$packages {
  Query$GetAllDeliveries$getAllDeliveries$items$packages({
    required this.name,
    required this.quantity,
    this.recieptUrl,
    this.instruction,
    this.estimatedWeight,
    required this.dimension,
    this.condition,
    this.$__typename = 'Package',
  });

  factory Query$GetAllDeliveries$getAllDeliveries$items$packages.fromJson(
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
    return Query$GetAllDeliveries$getAllDeliveries$items$packages(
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
    if (other is! Query$GetAllDeliveries$getAllDeliveries$items$packages ||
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

extension UtilityExtension$Query$GetAllDeliveries$getAllDeliveries$items$packages
    on Query$GetAllDeliveries$getAllDeliveries$items$packages {
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$packages<
    Query$GetAllDeliveries$getAllDeliveries$items$packages
  >
  get copyWith =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$packages(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$packages<
  TRes
> {
  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$packages(
    Query$GetAllDeliveries$getAllDeliveries$items$packages instance,
    TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$packages) then,
  ) = _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$packages;

  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$packages.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$packages;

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

class _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$packages<TRes>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$packages<TRes> {
  _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$packages(
    this._instance,
    this._then,
  );

  final Query$GetAllDeliveries$getAllDeliveries$items$packages _instance;

  final TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$packages)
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
    Query$GetAllDeliveries$getAllDeliveries$items$packages(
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

class _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$packages<
  TRes
>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$packages<TRes> {
  _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$packages(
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

class Query$GetAllDeliveries$getAllDeliveries$items$stops {
  Query$GetAllDeliveries$getAllDeliveries$items$stops({
    this.instruction,
    required this.items,
    required this.location,
    this.$__typename = 'Stop',
  });

  factory Query$GetAllDeliveries$getAllDeliveries$items$stops.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$instruction = json['instruction'];
    final l$items = json['items'];
    final l$location = json['location'];
    final l$$__typename = json['__typename'];
    return Query$GetAllDeliveries$getAllDeliveries$items$stops(
      instruction: (l$instruction as String?),
      items: (l$items as List<dynamic>)
          .map(
            (e) =>
                Query$GetAllDeliveries$getAllDeliveries$items$stops$items.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      location:
          Query$GetAllDeliveries$getAllDeliveries$items$stops$location.fromJson(
            (l$location as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final String? instruction;

  final List<Query$GetAllDeliveries$getAllDeliveries$items$stops$items> items;

  final Query$GetAllDeliveries$getAllDeliveries$items$stops$location location;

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
    if (other is! Query$GetAllDeliveries$getAllDeliveries$items$stops ||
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

extension UtilityExtension$Query$GetAllDeliveries$getAllDeliveries$items$stops
    on Query$GetAllDeliveries$getAllDeliveries$items$stops {
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops<
    Query$GetAllDeliveries$getAllDeliveries$items$stops
  >
  get copyWith => CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops<
  TRes
> {
  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops(
    Query$GetAllDeliveries$getAllDeliveries$items$stops instance,
    TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$stops) then,
  ) = _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops;

  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops;

  TRes call({
    String? instruction,
    List<Query$GetAllDeliveries$getAllDeliveries$items$stops$items>? items,
    Query$GetAllDeliveries$getAllDeliveries$items$stops$location? location,
    String? $__typename,
  });
  TRes items(
    Iterable<Query$GetAllDeliveries$getAllDeliveries$items$stops$items>
    Function(
      Iterable<
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$items<
          Query$GetAllDeliveries$getAllDeliveries$items$stops$items
        >
      >,
    )
    _fn,
  );
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$location<TRes>
  get location;
}

class _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops<TRes>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops<TRes> {
  _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops(
    this._instance,
    this._then,
  );

  final Query$GetAllDeliveries$getAllDeliveries$items$stops _instance;

  final TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$stops)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? instruction = _undefined,
    Object? items = _undefined,
    Object? location = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllDeliveries$getAllDeliveries$items$stops(
      instruction: instruction == _undefined
          ? _instance.instruction
          : (instruction as String?),
      items: items == _undefined || items == null
          ? _instance.items
          : (items
                as List<
                  Query$GetAllDeliveries$getAllDeliveries$items$stops$items
                >),
      location: location == _undefined || location == null
          ? _instance.location
          : (location
                as Query$GetAllDeliveries$getAllDeliveries$items$stops$location),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes items(
    Iterable<Query$GetAllDeliveries$getAllDeliveries$items$stops$items>
    Function(
      Iterable<
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$items<
          Query$GetAllDeliveries$getAllDeliveries$items$stops$items
        >
      >,
    )
    _fn,
  ) => call(
    items: _fn(
      _instance.items.map(
        (e) =>
            CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$items(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );

  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$location<TRes>
  get location {
    final local$location = _instance.location;
    return CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$location(
      local$location,
      (e) => call(location: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops<
  TRes
>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops<TRes> {
  _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops(
    this._res,
  );

  TRes _res;

  call({
    String? instruction,
    List<Query$GetAllDeliveries$getAllDeliveries$items$stops$items>? items,
    Query$GetAllDeliveries$getAllDeliveries$items$stops$location? location,
    String? $__typename,
  }) => _res;

  items(_fn) => _res;

  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$location<TRes>
  get location =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$location.stub(
        _res,
      );
}

class Query$GetAllDeliveries$getAllDeliveries$items$stops$items {
  Query$GetAllDeliveries$getAllDeliveries$items$stops$items({
    required this.name,
    required this.quantity,
    this.$__typename = 'Item',
  });

  factory Query$GetAllDeliveries$getAllDeliveries$items$stops$items.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$quantity = json['quantity'];
    final l$$__typename = json['__typename'];
    return Query$GetAllDeliveries$getAllDeliveries$items$stops$items(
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
    if (other is! Query$GetAllDeliveries$getAllDeliveries$items$stops$items ||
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

extension UtilityExtension$Query$GetAllDeliveries$getAllDeliveries$items$stops$items
    on Query$GetAllDeliveries$getAllDeliveries$items$stops$items {
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$items<
    Query$GetAllDeliveries$getAllDeliveries$items$stops$items
  >
  get copyWith =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$items(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$items<
  TRes
> {
  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$items(
    Query$GetAllDeliveries$getAllDeliveries$items$stops$items instance,
    TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$stops$items)
    then,
  ) = _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops$items;

  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$items.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops$items;

  TRes call({String? name, double? quantity, String? $__typename});
}

class _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops$items<
  TRes
>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$items<
          TRes
        > {
  _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops$items(
    this._instance,
    this._then,
  );

  final Query$GetAllDeliveries$getAllDeliveries$items$stops$items _instance;

  final TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$stops$items)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? quantity = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllDeliveries$getAllDeliveries$items$stops$items(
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

class _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops$items<
  TRes
>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$items<
          TRes
        > {
  _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops$items(
    this._res,
  );

  TRes _res;

  call({String? name, double? quantity, String? $__typename}) => _res;
}

class Query$GetAllDeliveries$getAllDeliveries$items$stops$location {
  Query$GetAllDeliveries$getAllDeliveries$items$stops$location({
    required this.address,
    required this.coordinates,
    this.$__typename = 'Location',
  });

  factory Query$GetAllDeliveries$getAllDeliveries$items$stops$location.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$coordinates = json['coordinates'];
    final l$$__typename = json['__typename'];
    return Query$GetAllDeliveries$getAllDeliveries$items$stops$location(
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
            is! Query$GetAllDeliveries$getAllDeliveries$items$stops$location ||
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

extension UtilityExtension$Query$GetAllDeliveries$getAllDeliveries$items$stops$location
    on Query$GetAllDeliveries$getAllDeliveries$items$stops$location {
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$location<
    Query$GetAllDeliveries$getAllDeliveries$items$stops$location
  >
  get copyWith =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$location(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$location<
  TRes
> {
  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$location(
    Query$GetAllDeliveries$getAllDeliveries$items$stops$location instance,
    TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$stops$location)
    then,
  ) = _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops$location;

  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$location.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops$location;

  TRes call({String? address, List<double>? coordinates, String? $__typename});
}

class _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops$location<
  TRes
>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$location<
          TRes
        > {
  _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops$location(
    this._instance,
    this._then,
  );

  final Query$GetAllDeliveries$getAllDeliveries$items$stops$location _instance;

  final TRes Function(
    Query$GetAllDeliveries$getAllDeliveries$items$stops$location,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address = _undefined,
    Object? coordinates = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllDeliveries$getAllDeliveries$items$stops$location(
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

class _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops$location<
  TRes
>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$stops$location<
          TRes
        > {
  _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$stops$location(
    this._res,
  );

  TRes _res;

  call({String? address, List<double>? coordinates, String? $__typename}) =>
      _res;
}

class Query$GetAllDeliveries$getAllDeliveries$items$user {
  Query$GetAllDeliveries$getAllDeliveries$items$user({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.$__typename = 'User',
  });

  factory Query$GetAllDeliveries$getAllDeliveries$items$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$email = json['email'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Query$GetAllDeliveries$getAllDeliveries$items$user(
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
    if (other is! Query$GetAllDeliveries$getAllDeliveries$items$user ||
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

extension UtilityExtension$Query$GetAllDeliveries$getAllDeliveries$items$user
    on Query$GetAllDeliveries$getAllDeliveries$items$user {
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$user<
    Query$GetAllDeliveries$getAllDeliveries$items$user
  >
  get copyWith => CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$user(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$user<
  TRes
> {
  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$user(
    Query$GetAllDeliveries$getAllDeliveries$items$user instance,
    TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$user) then,
  ) = _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$user;

  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$user.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$user;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$user<TRes>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$user<TRes> {
  _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$items$user(
    this._instance,
    this._then,
  );

  final Query$GetAllDeliveries$getAllDeliveries$items$user _instance;

  final TRes Function(Query$GetAllDeliveries$getAllDeliveries$items$user) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? email = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllDeliveries$getAllDeliveries$items$user(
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

class _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$user<TRes>
    implements
        CopyWith$Query$GetAllDeliveries$getAllDeliveries$items$user<TRes> {
  _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$items$user(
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

class Query$GetAllDeliveries$getAllDeliveries$pageInfo {
  Query$GetAllDeliveries$getAllDeliveries$pageInfo({
    required this.currentPage,
    required this.itemCount,
    required this.itemsPerPage,
    required this.totalItems,
    required this.totalPages,
    this.$__typename = 'PageInfo',
  });

  factory Query$GetAllDeliveries$getAllDeliveries$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$currentPage = json['currentPage'];
    final l$itemCount = json['itemCount'];
    final l$itemsPerPage = json['itemsPerPage'];
    final l$totalItems = json['totalItems'];
    final l$totalPages = json['totalPages'];
    final l$$__typename = json['__typename'];
    return Query$GetAllDeliveries$getAllDeliveries$pageInfo(
      currentPage: (l$currentPage as num).toDouble(),
      itemCount: (l$itemCount as num).toDouble(),
      itemsPerPage: (l$itemsPerPage as num).toDouble(),
      totalItems: (l$totalItems as num).toDouble(),
      totalPages: (l$totalPages as num).toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final double currentPage;

  final double itemCount;

  final double itemsPerPage;

  final double totalItems;

  final double totalPages;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$currentPage = currentPage;
    _resultData['currentPage'] = l$currentPage;
    final l$itemCount = itemCount;
    _resultData['itemCount'] = l$itemCount;
    final l$itemsPerPage = itemsPerPage;
    _resultData['itemsPerPage'] = l$itemsPerPage;
    final l$totalItems = totalItems;
    _resultData['totalItems'] = l$totalItems;
    final l$totalPages = totalPages;
    _resultData['totalPages'] = l$totalPages;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$currentPage = currentPage;
    final l$itemCount = itemCount;
    final l$itemsPerPage = itemsPerPage;
    final l$totalItems = totalItems;
    final l$totalPages = totalPages;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$currentPage,
      l$itemCount,
      l$itemsPerPage,
      l$totalItems,
      l$totalPages,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllDeliveries$getAllDeliveries$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$currentPage = currentPage;
    final lOther$currentPage = other.currentPage;
    if (l$currentPage != lOther$currentPage) {
      return false;
    }
    final l$itemCount = itemCount;
    final lOther$itemCount = other.itemCount;
    if (l$itemCount != lOther$itemCount) {
      return false;
    }
    final l$itemsPerPage = itemsPerPage;
    final lOther$itemsPerPage = other.itemsPerPage;
    if (l$itemsPerPage != lOther$itemsPerPage) {
      return false;
    }
    final l$totalItems = totalItems;
    final lOther$totalItems = other.totalItems;
    if (l$totalItems != lOther$totalItems) {
      return false;
    }
    final l$totalPages = totalPages;
    final lOther$totalPages = other.totalPages;
    if (l$totalPages != lOther$totalPages) {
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

extension UtilityExtension$Query$GetAllDeliveries$getAllDeliveries$pageInfo
    on Query$GetAllDeliveries$getAllDeliveries$pageInfo {
  CopyWith$Query$GetAllDeliveries$getAllDeliveries$pageInfo<
    Query$GetAllDeliveries$getAllDeliveries$pageInfo
  >
  get copyWith =>
      CopyWith$Query$GetAllDeliveries$getAllDeliveries$pageInfo(this, (i) => i);
}

abstract class CopyWith$Query$GetAllDeliveries$getAllDeliveries$pageInfo<TRes> {
  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$pageInfo(
    Query$GetAllDeliveries$getAllDeliveries$pageInfo instance,
    TRes Function(Query$GetAllDeliveries$getAllDeliveries$pageInfo) then,
  ) = _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$pageInfo;

  factory CopyWith$Query$GetAllDeliveries$getAllDeliveries$pageInfo.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$pageInfo;

  TRes call({
    double? currentPage,
    double? itemCount,
    double? itemsPerPage,
    double? totalItems,
    double? totalPages,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$pageInfo<TRes>
    implements CopyWith$Query$GetAllDeliveries$getAllDeliveries$pageInfo<TRes> {
  _CopyWithImpl$Query$GetAllDeliveries$getAllDeliveries$pageInfo(
    this._instance,
    this._then,
  );

  final Query$GetAllDeliveries$getAllDeliveries$pageInfo _instance;

  final TRes Function(Query$GetAllDeliveries$getAllDeliveries$pageInfo) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? currentPage = _undefined,
    Object? itemCount = _undefined,
    Object? itemsPerPage = _undefined,
    Object? totalItems = _undefined,
    Object? totalPages = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllDeliveries$getAllDeliveries$pageInfo(
      currentPage: currentPage == _undefined || currentPage == null
          ? _instance.currentPage
          : (currentPage as double),
      itemCount: itemCount == _undefined || itemCount == null
          ? _instance.itemCount
          : (itemCount as double),
      itemsPerPage: itemsPerPage == _undefined || itemsPerPage == null
          ? _instance.itemsPerPage
          : (itemsPerPage as double),
      totalItems: totalItems == _undefined || totalItems == null
          ? _instance.totalItems
          : (totalItems as double),
      totalPages: totalPages == _undefined || totalPages == null
          ? _instance.totalPages
          : (totalPages as double),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$pageInfo<TRes>
    implements CopyWith$Query$GetAllDeliveries$getAllDeliveries$pageInfo<TRes> {
  _CopyWithStubImpl$Query$GetAllDeliveries$getAllDeliveries$pageInfo(this._res);

  TRes _res;

  call({
    double? currentPage,
    double? itemCount,
    double? itemsPerPage,
    double? totalItems,
    double? totalPages,
    String? $__typename,
  }) => _res;
}

class Variables$Query$GetAllUserDeliveries {
  factory Variables$Query$GetAllUserDeliveries({
    Input$FilterDeliveryInput? filterDeliveryInput,
    int? limit,
    int? page,
  }) => Variables$Query$GetAllUserDeliveries._({
    if (filterDeliveryInput != null)
      r'filterDeliveryInput': filterDeliveryInput,
    if (limit != null) r'limit': limit,
    if (page != null) r'page': page,
  });

  Variables$Query$GetAllUserDeliveries._(this._$data);

  factory Variables$Query$GetAllUserDeliveries.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filterDeliveryInput')) {
      final l$filterDeliveryInput = data['filterDeliveryInput'];
      result$data['filterDeliveryInput'] = l$filterDeliveryInput == null
          ? null
          : Input$FilterDeliveryInput.fromJson(
              (l$filterDeliveryInput as Map<String, dynamic>),
            );
    }
    if (data.containsKey('limit')) {
      final l$limit = data['limit'];
      result$data['limit'] = (l$limit as int?);
    }
    if (data.containsKey('page')) {
      final l$page = data['page'];
      result$data['page'] = (l$page as int?);
    }
    return Variables$Query$GetAllUserDeliveries._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$FilterDeliveryInput? get filterDeliveryInput =>
      (_$data['filterDeliveryInput'] as Input$FilterDeliveryInput?);

  int? get limit => (_$data['limit'] as int?);

  int? get page => (_$data['page'] as int?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filterDeliveryInput')) {
      final l$filterDeliveryInput = filterDeliveryInput;
      result$data['filterDeliveryInput'] = l$filterDeliveryInput?.toJson();
    }
    if (_$data.containsKey('limit')) {
      final l$limit = limit;
      result$data['limit'] = l$limit;
    }
    if (_$data.containsKey('page')) {
      final l$page = page;
      result$data['page'] = l$page;
    }
    return result$data;
  }

  CopyWith$Variables$Query$GetAllUserDeliveries<
    Variables$Query$GetAllUserDeliveries
  >
  get copyWith => CopyWith$Variables$Query$GetAllUserDeliveries(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetAllUserDeliveries ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filterDeliveryInput = filterDeliveryInput;
    final lOther$filterDeliveryInput = other.filterDeliveryInput;
    if (_$data.containsKey('filterDeliveryInput') !=
        other._$data.containsKey('filterDeliveryInput')) {
      return false;
    }
    if (l$filterDeliveryInput != lOther$filterDeliveryInput) {
      return false;
    }
    final l$limit = limit;
    final lOther$limit = other.limit;
    if (_$data.containsKey('limit') != other._$data.containsKey('limit')) {
      return false;
    }
    if (l$limit != lOther$limit) {
      return false;
    }
    final l$page = page;
    final lOther$page = other.page;
    if (_$data.containsKey('page') != other._$data.containsKey('page')) {
      return false;
    }
    if (l$page != lOther$page) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filterDeliveryInput = filterDeliveryInput;
    final l$limit = limit;
    final l$page = page;
    return Object.hashAll([
      _$data.containsKey('filterDeliveryInput')
          ? l$filterDeliveryInput
          : const {},
      _$data.containsKey('limit') ? l$limit : const {},
      _$data.containsKey('page') ? l$page : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$GetAllUserDeliveries<TRes> {
  factory CopyWith$Variables$Query$GetAllUserDeliveries(
    Variables$Query$GetAllUserDeliveries instance,
    TRes Function(Variables$Query$GetAllUserDeliveries) then,
  ) = _CopyWithImpl$Variables$Query$GetAllUserDeliveries;

  factory CopyWith$Variables$Query$GetAllUserDeliveries.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetAllUserDeliveries;

  TRes call({
    Input$FilterDeliveryInput? filterDeliveryInput,
    int? limit,
    int? page,
  });
}

class _CopyWithImpl$Variables$Query$GetAllUserDeliveries<TRes>
    implements CopyWith$Variables$Query$GetAllUserDeliveries<TRes> {
  _CopyWithImpl$Variables$Query$GetAllUserDeliveries(
    this._instance,
    this._then,
  );

  final Variables$Query$GetAllUserDeliveries _instance;

  final TRes Function(Variables$Query$GetAllUserDeliveries) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? filterDeliveryInput = _undefined,
    Object? limit = _undefined,
    Object? page = _undefined,
  }) => _then(
    Variables$Query$GetAllUserDeliveries._({
      ..._instance._$data,
      if (filterDeliveryInput != _undefined)
        'filterDeliveryInput':
            (filterDeliveryInput as Input$FilterDeliveryInput?),
      if (limit != _undefined) 'limit': (limit as int?),
      if (page != _undefined) 'page': (page as int?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetAllUserDeliveries<TRes>
    implements CopyWith$Variables$Query$GetAllUserDeliveries<TRes> {
  _CopyWithStubImpl$Variables$Query$GetAllUserDeliveries(this._res);

  TRes _res;

  call({
    Input$FilterDeliveryInput? filterDeliveryInput,
    int? limit,
    int? page,
  }) => _res;
}

class Query$GetAllUserDeliveries {
  Query$GetAllUserDeliveries({
    required this.getAllUserDeliveries,
    this.$__typename = 'Query',
  });

  factory Query$GetAllUserDeliveries.fromJson(Map<String, dynamic> json) {
    final l$getAllUserDeliveries = json['getAllUserDeliveries'];
    final l$$__typename = json['__typename'];
    return Query$GetAllUserDeliveries(
      getAllUserDeliveries:
          Query$GetAllUserDeliveries$getAllUserDeliveries.fromJson(
            (l$getAllUserDeliveries as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetAllUserDeliveries$getAllUserDeliveries getAllUserDeliveries;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getAllUserDeliveries = getAllUserDeliveries;
    _resultData['getAllUserDeliveries'] = l$getAllUserDeliveries.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getAllUserDeliveries = getAllUserDeliveries;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getAllUserDeliveries, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllUserDeliveries ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getAllUserDeliveries = getAllUserDeliveries;
    final lOther$getAllUserDeliveries = other.getAllUserDeliveries;
    if (l$getAllUserDeliveries != lOther$getAllUserDeliveries) {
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

extension UtilityExtension$Query$GetAllUserDeliveries
    on Query$GetAllUserDeliveries {
  CopyWith$Query$GetAllUserDeliveries<Query$GetAllUserDeliveries>
  get copyWith => CopyWith$Query$GetAllUserDeliveries(this, (i) => i);
}

abstract class CopyWith$Query$GetAllUserDeliveries<TRes> {
  factory CopyWith$Query$GetAllUserDeliveries(
    Query$GetAllUserDeliveries instance,
    TRes Function(Query$GetAllUserDeliveries) then,
  ) = _CopyWithImpl$Query$GetAllUserDeliveries;

  factory CopyWith$Query$GetAllUserDeliveries.stub(TRes res) =
      _CopyWithStubImpl$Query$GetAllUserDeliveries;

  TRes call({
    Query$GetAllUserDeliveries$getAllUserDeliveries? getAllUserDeliveries,
    String? $__typename,
  });
  CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries<TRes>
  get getAllUserDeliveries;
}

class _CopyWithImpl$Query$GetAllUserDeliveries<TRes>
    implements CopyWith$Query$GetAllUserDeliveries<TRes> {
  _CopyWithImpl$Query$GetAllUserDeliveries(this._instance, this._then);

  final Query$GetAllUserDeliveries _instance;

  final TRes Function(Query$GetAllUserDeliveries) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getAllUserDeliveries = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllUserDeliveries(
      getAllUserDeliveries:
          getAllUserDeliveries == _undefined || getAllUserDeliveries == null
          ? _instance.getAllUserDeliveries
          : (getAllUserDeliveries
                as Query$GetAllUserDeliveries$getAllUserDeliveries),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries<TRes>
  get getAllUserDeliveries {
    final local$getAllUserDeliveries = _instance.getAllUserDeliveries;
    return CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries(
      local$getAllUserDeliveries,
      (e) => call(getAllUserDeliveries: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetAllUserDeliveries<TRes>
    implements CopyWith$Query$GetAllUserDeliveries<TRes> {
  _CopyWithStubImpl$Query$GetAllUserDeliveries(this._res);

  TRes _res;

  call({
    Query$GetAllUserDeliveries$getAllUserDeliveries? getAllUserDeliveries,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries<TRes>
  get getAllUserDeliveries =>
      CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries.stub(_res);
}

const documentNodeQueryGetAllUserDeliveries = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetAllUserDeliveries'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filterDeliveryInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'FilterDeliveryInput'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'limit')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'page')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getAllUserDeliveries'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filterDeliveryInput'),
                value: VariableNode(
                  name: NameNode(value: 'filterDeliveryInput'),
                ),
              ),
              ArgumentNode(
                name: NameNode(value: 'limit'),
                value: VariableNode(name: NameNode(value: 'limit')),
              ),
              ArgumentNode(
                name: NameNode(value: 'page'),
                value: VariableNode(name: NameNode(value: 'page')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'items'),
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
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'currentPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'itemCount'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'itemsPerPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'totalItems'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'totalPages'),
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
Query$GetAllUserDeliveries _parserFn$Query$GetAllUserDeliveries(
  Map<String, dynamic> data,
) => Query$GetAllUserDeliveries.fromJson(data);
typedef OnQueryComplete$Query$GetAllUserDeliveries =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetAllUserDeliveries?);

class Options$Query$GetAllUserDeliveries
    extends graphql.QueryOptions<Query$GetAllUserDeliveries> {
  Options$Query$GetAllUserDeliveries({
    String? operationName,
    Variables$Query$GetAllUserDeliveries? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetAllUserDeliveries? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetAllUserDeliveries? onComplete,
    graphql.OnQueryError? onError,
  }) : onCompleteWithParsed = onComplete,
       super(
         variables: variables?.toJson() ?? {},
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
                     : _parserFn$Query$GetAllUserDeliveries(data),
               ),
         onError: onError,
         document: documentNodeQueryGetAllUserDeliveries,
         parserFn: _parserFn$Query$GetAllUserDeliveries,
       );

  final OnQueryComplete$Query$GetAllUserDeliveries? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetAllUserDeliveries
    extends graphql.WatchQueryOptions<Query$GetAllUserDeliveries> {
  WatchOptions$Query$GetAllUserDeliveries({
    String? operationName,
    Variables$Query$GetAllUserDeliveries? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetAllUserDeliveries? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         variables: variables?.toJson() ?? {},
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeQueryGetAllUserDeliveries,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetAllUserDeliveries,
       );
}

class FetchMoreOptions$Query$GetAllUserDeliveries
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetAllUserDeliveries({
    required graphql.UpdateQuery updateQuery,
    Variables$Query$GetAllUserDeliveries? variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables?.toJson() ?? {},
         document: documentNodeQueryGetAllUserDeliveries,
       );
}

extension ClientExtension$Query$GetAllUserDeliveries on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetAllUserDeliveries>>
  query$GetAllUserDeliveries([
    Options$Query$GetAllUserDeliveries? options,
  ]) async => await this.query(options ?? Options$Query$GetAllUserDeliveries());

  graphql.ObservableQuery<Query$GetAllUserDeliveries>
  watchQuery$GetAllUserDeliveries([
    WatchOptions$Query$GetAllUserDeliveries? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$GetAllUserDeliveries());

  void writeQuery$GetAllUserDeliveries({
    required Query$GetAllUserDeliveries data,
    Variables$Query$GetAllUserDeliveries? variables,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetAllUserDeliveries,
      ),
      variables: variables?.toJson() ?? const {},
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetAllUserDeliveries? readQuery$GetAllUserDeliveries({
    Variables$Query$GetAllUserDeliveries? variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetAllUserDeliveries,
        ),
        variables: variables?.toJson() ?? const {},
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetAllUserDeliveries.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetAllUserDeliveries>
useQuery$GetAllUserDeliveries([Options$Query$GetAllUserDeliveries? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetAllUserDeliveries());
graphql.ObservableQuery<Query$GetAllUserDeliveries>
useWatchQuery$GetAllUserDeliveries([
  WatchOptions$Query$GetAllUserDeliveries? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetAllUserDeliveries(),
);

class Query$GetAllUserDeliveries$Widget
    extends graphql_flutter.Query<Query$GetAllUserDeliveries> {
  Query$GetAllUserDeliveries$Widget({
    widgets.Key? key,
    Options$Query$GetAllUserDeliveries? options,
    required graphql_flutter.QueryBuilder<Query$GetAllUserDeliveries> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetAllUserDeliveries(),
         builder: builder,
       );
}

class Query$GetAllUserDeliveries$getAllUserDeliveries {
  Query$GetAllUserDeliveries$getAllUserDeliveries({
    this.items,
    this.pageInfo,
    this.$__typename = 'DeliveryPaginated',
  });

  factory Query$GetAllUserDeliveries$getAllUserDeliveries.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$items = json['items'];
    final l$pageInfo = json['pageInfo'];
    final l$$__typename = json['__typename'];
    return Query$GetAllUserDeliveries$getAllUserDeliveries(
      items: (l$items as List<dynamic>?)
          ?.map(
            (e) =>
                Query$GetAllUserDeliveries$getAllUserDeliveries$items.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      pageInfo: l$pageInfo == null
          ? null
          : Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo.fromJson(
              (l$pageInfo as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetAllUserDeliveries$getAllUserDeliveries$items>? items;

  final Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo? pageInfo;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$items = items;
    _resultData['items'] = l$items?.map((e) => e.toJson()).toList();
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$items = items;
    final l$pageInfo = pageInfo;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$items == null ? null : Object.hashAll(l$items.map((v) => v)),
      l$pageInfo,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllUserDeliveries$getAllUserDeliveries ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$items = items;
    final lOther$items = other.items;
    if (l$items != null && lOther$items != null) {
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
    } else if (l$items != lOther$items) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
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

extension UtilityExtension$Query$GetAllUserDeliveries$getAllUserDeliveries
    on Query$GetAllUserDeliveries$getAllUserDeliveries {
  CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries<
    Query$GetAllUserDeliveries$getAllUserDeliveries
  >
  get copyWith =>
      CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries(this, (i) => i);
}

abstract class CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries<TRes> {
  factory CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries(
    Query$GetAllUserDeliveries$getAllUserDeliveries instance,
    TRes Function(Query$GetAllUserDeliveries$getAllUserDeliveries) then,
  ) = _CopyWithImpl$Query$GetAllUserDeliveries$getAllUserDeliveries;

  factory CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllUserDeliveries$getAllUserDeliveries;

  TRes call({
    List<Query$GetAllUserDeliveries$getAllUserDeliveries$items>? items,
    Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo? pageInfo,
    String? $__typename,
  });
  TRes items(
    Iterable<Query$GetAllUserDeliveries$getAllUserDeliveries$items>? Function(
      Iterable<
        CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$items<
          Query$GetAllUserDeliveries$getAllUserDeliveries$items
        >
      >?,
    )
    _fn,
  );
  CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo<TRes>
  get pageInfo;
}

class _CopyWithImpl$Query$GetAllUserDeliveries$getAllUserDeliveries<TRes>
    implements CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries<TRes> {
  _CopyWithImpl$Query$GetAllUserDeliveries$getAllUserDeliveries(
    this._instance,
    this._then,
  );

  final Query$GetAllUserDeliveries$getAllUserDeliveries _instance;

  final TRes Function(Query$GetAllUserDeliveries$getAllUserDeliveries) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? items = _undefined,
    Object? pageInfo = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllUserDeliveries$getAllUserDeliveries(
      items: items == _undefined
          ? _instance.items
          : (items
                as List<
                  Query$GetAllUserDeliveries$getAllUserDeliveries$items
                >?),
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo
                as Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes items(
    Iterable<Query$GetAllUserDeliveries$getAllUserDeliveries$items>? Function(
      Iterable<
        CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$items<
          Query$GetAllUserDeliveries$getAllUserDeliveries$items
        >
      >?,
    )
    _fn,
  ) => call(
    items: _fn(
      _instance.items?.map(
        (e) => CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$items(
          e,
          (i) => i,
        ),
      ),
    )?.toList(),
  );

  CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo<TRes>
  get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return local$pageInfo == null
        ? CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo(
            local$pageInfo,
            (e) => call(pageInfo: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetAllUserDeliveries$getAllUserDeliveries<TRes>
    implements CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries<TRes> {
  _CopyWithStubImpl$Query$GetAllUserDeliveries$getAllUserDeliveries(this._res);

  TRes _res;

  call({
    List<Query$GetAllUserDeliveries$getAllUserDeliveries$items>? items,
    Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo? pageInfo,
    String? $__typename,
  }) => _res;

  items(_fn) => _res;

  CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo<TRes>
  get pageInfo =>
      CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo.stub(
        _res,
      );
}

class Query$GetAllUserDeliveries$getAllUserDeliveries$items {
  Query$GetAllUserDeliveries$getAllUserDeliveries$items({
    required this.id,
    required this.type,
    required this.status,
    required this.deliveryId,
    required this.estimatedTime,
    required this.createdAt,
    required this.updatedAt,
    this.$__typename = 'Delivery',
  });

  factory Query$GetAllUserDeliveries$getAllUserDeliveries$items.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$type = json['type'];
    final l$status = json['status'];
    final l$deliveryId = json['deliveryId'];
    final l$estimatedTime = json['estimatedTime'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$GetAllUserDeliveries$getAllUserDeliveries$items(
      id: (l$id as String),
      type: fromJson$Enum$DeliveryType((l$type as String)),
      status: fromJson$Enum$DeliveryStatus((l$status as String)),
      deliveryId: (l$deliveryId as String),
      estimatedTime: (l$estimatedTime as num).toDouble(),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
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
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$type,
      l$status,
      l$deliveryId,
      l$estimatedTime,
      l$createdAt,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllUserDeliveries$getAllUserDeliveries$items ||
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetAllUserDeliveries$getAllUserDeliveries$items
    on Query$GetAllUserDeliveries$getAllUserDeliveries$items {
  CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$items<
    Query$GetAllUserDeliveries$getAllUserDeliveries$items
  >
  get copyWith =>
      CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$items(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$items<
  TRes
> {
  factory CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$items(
    Query$GetAllUserDeliveries$getAllUserDeliveries$items instance,
    TRes Function(Query$GetAllUserDeliveries$getAllUserDeliveries$items) then,
  ) = _CopyWithImpl$Query$GetAllUserDeliveries$getAllUserDeliveries$items;

  factory CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$items.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllUserDeliveries$getAllUserDeliveries$items;

  TRes call({
    String? id,
    Enum$DeliveryType? type,
    Enum$DeliveryStatus? status,
    String? deliveryId,
    double? estimatedTime,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetAllUserDeliveries$getAllUserDeliveries$items<TRes>
    implements
        CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$items<TRes> {
  _CopyWithImpl$Query$GetAllUserDeliveries$getAllUserDeliveries$items(
    this._instance,
    this._then,
  );

  final Query$GetAllUserDeliveries$getAllUserDeliveries$items _instance;

  final TRes Function(Query$GetAllUserDeliveries$getAllUserDeliveries$items)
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
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllUserDeliveries$getAllUserDeliveries$items(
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
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetAllUserDeliveries$getAllUserDeliveries$items<
  TRes
>
    implements
        CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$items<TRes> {
  _CopyWithStubImpl$Query$GetAllUserDeliveries$getAllUserDeliveries$items(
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
    String? $__typename,
  }) => _res;
}

class Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo {
  Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo({
    required this.currentPage,
    required this.itemCount,
    required this.itemsPerPage,
    required this.totalItems,
    required this.totalPages,
    this.$__typename = 'PageInfo',
  });

  factory Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$currentPage = json['currentPage'];
    final l$itemCount = json['itemCount'];
    final l$itemsPerPage = json['itemsPerPage'];
    final l$totalItems = json['totalItems'];
    final l$totalPages = json['totalPages'];
    final l$$__typename = json['__typename'];
    return Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo(
      currentPage: (l$currentPage as num).toDouble(),
      itemCount: (l$itemCount as num).toDouble(),
      itemsPerPage: (l$itemsPerPage as num).toDouble(),
      totalItems: (l$totalItems as num).toDouble(),
      totalPages: (l$totalPages as num).toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final double currentPage;

  final double itemCount;

  final double itemsPerPage;

  final double totalItems;

  final double totalPages;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$currentPage = currentPage;
    _resultData['currentPage'] = l$currentPage;
    final l$itemCount = itemCount;
    _resultData['itemCount'] = l$itemCount;
    final l$itemsPerPage = itemsPerPage;
    _resultData['itemsPerPage'] = l$itemsPerPage;
    final l$totalItems = totalItems;
    _resultData['totalItems'] = l$totalItems;
    final l$totalPages = totalPages;
    _resultData['totalPages'] = l$totalPages;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$currentPage = currentPage;
    final l$itemCount = itemCount;
    final l$itemsPerPage = itemsPerPage;
    final l$totalItems = totalItems;
    final l$totalPages = totalPages;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$currentPage,
      l$itemCount,
      l$itemsPerPage,
      l$totalItems,
      l$totalPages,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$currentPage = currentPage;
    final lOther$currentPage = other.currentPage;
    if (l$currentPage != lOther$currentPage) {
      return false;
    }
    final l$itemCount = itemCount;
    final lOther$itemCount = other.itemCount;
    if (l$itemCount != lOther$itemCount) {
      return false;
    }
    final l$itemsPerPage = itemsPerPage;
    final lOther$itemsPerPage = other.itemsPerPage;
    if (l$itemsPerPage != lOther$itemsPerPage) {
      return false;
    }
    final l$totalItems = totalItems;
    final lOther$totalItems = other.totalItems;
    if (l$totalItems != lOther$totalItems) {
      return false;
    }
    final l$totalPages = totalPages;
    final lOther$totalPages = other.totalPages;
    if (l$totalPages != lOther$totalPages) {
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

extension UtilityExtension$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo
    on Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo {
  CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo<
    Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo
  >
  get copyWith =>
      CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo<
  TRes
> {
  factory CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo(
    Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo instance,
    TRes Function(Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo)
    then,
  ) = _CopyWithImpl$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo;

  factory CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo;

  TRes call({
    double? currentPage,
    double? itemCount,
    double? itemsPerPage,
    double? totalItems,
    double? totalPages,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo<
  TRes
>
    implements
        CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo<
          TRes
        > {
  _CopyWithImpl$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo(
    this._instance,
    this._then,
  );

  final Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo _instance;

  final TRes Function(Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? currentPage = _undefined,
    Object? itemCount = _undefined,
    Object? itemsPerPage = _undefined,
    Object? totalItems = _undefined,
    Object? totalPages = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo(
      currentPage: currentPage == _undefined || currentPage == null
          ? _instance.currentPage
          : (currentPage as double),
      itemCount: itemCount == _undefined || itemCount == null
          ? _instance.itemCount
          : (itemCount as double),
      itemsPerPage: itemsPerPage == _undefined || itemsPerPage == null
          ? _instance.itemsPerPage
          : (itemsPerPage as double),
      totalItems: totalItems == _undefined || totalItems == null
          ? _instance.totalItems
          : (totalItems as double),
      totalPages: totalPages == _undefined || totalPages == null
          ? _instance.totalPages
          : (totalPages as double),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo<
  TRes
>
    implements
        CopyWith$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo<
          TRes
        > {
  _CopyWithStubImpl$Query$GetAllUserDeliveries$getAllUserDeliveries$pageInfo(
    this._res,
  );

  TRes _res;

  call({
    double? currentPage,
    double? itemCount,
    double? itemsPerPage,
    double? totalItems,
    double? totalPages,
    String? $__typename,
  }) => _res;
}

class Variables$Query$GetAllPartnerDeliveries {
  factory Variables$Query$GetAllPartnerDeliveries({
    Input$FilterDeliveryInput? filterDeliveryInput,
    int? limit,
    int? page,
  }) => Variables$Query$GetAllPartnerDeliveries._({
    if (filterDeliveryInput != null)
      r'filterDeliveryInput': filterDeliveryInput,
    if (limit != null) r'limit': limit,
    if (page != null) r'page': page,
  });

  Variables$Query$GetAllPartnerDeliveries._(this._$data);

  factory Variables$Query$GetAllPartnerDeliveries.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('filterDeliveryInput')) {
      final l$filterDeliveryInput = data['filterDeliveryInput'];
      result$data['filterDeliveryInput'] = l$filterDeliveryInput == null
          ? null
          : Input$FilterDeliveryInput.fromJson(
              (l$filterDeliveryInput as Map<String, dynamic>),
            );
    }
    if (data.containsKey('limit')) {
      final l$limit = data['limit'];
      result$data['limit'] = (l$limit as int?);
    }
    if (data.containsKey('page')) {
      final l$page = data['page'];
      result$data['page'] = (l$page as int?);
    }
    return Variables$Query$GetAllPartnerDeliveries._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$FilterDeliveryInput? get filterDeliveryInput =>
      (_$data['filterDeliveryInput'] as Input$FilterDeliveryInput?);

  int? get limit => (_$data['limit'] as int?);

  int? get page => (_$data['page'] as int?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('filterDeliveryInput')) {
      final l$filterDeliveryInput = filterDeliveryInput;
      result$data['filterDeliveryInput'] = l$filterDeliveryInput?.toJson();
    }
    if (_$data.containsKey('limit')) {
      final l$limit = limit;
      result$data['limit'] = l$limit;
    }
    if (_$data.containsKey('page')) {
      final l$page = page;
      result$data['page'] = l$page;
    }
    return result$data;
  }

  CopyWith$Variables$Query$GetAllPartnerDeliveries<
    Variables$Query$GetAllPartnerDeliveries
  >
  get copyWith =>
      CopyWith$Variables$Query$GetAllPartnerDeliveries(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetAllPartnerDeliveries ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$filterDeliveryInput = filterDeliveryInput;
    final lOther$filterDeliveryInput = other.filterDeliveryInput;
    if (_$data.containsKey('filterDeliveryInput') !=
        other._$data.containsKey('filterDeliveryInput')) {
      return false;
    }
    if (l$filterDeliveryInput != lOther$filterDeliveryInput) {
      return false;
    }
    final l$limit = limit;
    final lOther$limit = other.limit;
    if (_$data.containsKey('limit') != other._$data.containsKey('limit')) {
      return false;
    }
    if (l$limit != lOther$limit) {
      return false;
    }
    final l$page = page;
    final lOther$page = other.page;
    if (_$data.containsKey('page') != other._$data.containsKey('page')) {
      return false;
    }
    if (l$page != lOther$page) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$filterDeliveryInput = filterDeliveryInput;
    final l$limit = limit;
    final l$page = page;
    return Object.hashAll([
      _$data.containsKey('filterDeliveryInput')
          ? l$filterDeliveryInput
          : const {},
      _$data.containsKey('limit') ? l$limit : const {},
      _$data.containsKey('page') ? l$page : const {},
    ]);
  }
}

abstract class CopyWith$Variables$Query$GetAllPartnerDeliveries<TRes> {
  factory CopyWith$Variables$Query$GetAllPartnerDeliveries(
    Variables$Query$GetAllPartnerDeliveries instance,
    TRes Function(Variables$Query$GetAllPartnerDeliveries) then,
  ) = _CopyWithImpl$Variables$Query$GetAllPartnerDeliveries;

  factory CopyWith$Variables$Query$GetAllPartnerDeliveries.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetAllPartnerDeliveries;

  TRes call({
    Input$FilterDeliveryInput? filterDeliveryInput,
    int? limit,
    int? page,
  });
}

class _CopyWithImpl$Variables$Query$GetAllPartnerDeliveries<TRes>
    implements CopyWith$Variables$Query$GetAllPartnerDeliveries<TRes> {
  _CopyWithImpl$Variables$Query$GetAllPartnerDeliveries(
    this._instance,
    this._then,
  );

  final Variables$Query$GetAllPartnerDeliveries _instance;

  final TRes Function(Variables$Query$GetAllPartnerDeliveries) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? filterDeliveryInput = _undefined,
    Object? limit = _undefined,
    Object? page = _undefined,
  }) => _then(
    Variables$Query$GetAllPartnerDeliveries._({
      ..._instance._$data,
      if (filterDeliveryInput != _undefined)
        'filterDeliveryInput':
            (filterDeliveryInput as Input$FilterDeliveryInput?),
      if (limit != _undefined) 'limit': (limit as int?),
      if (page != _undefined) 'page': (page as int?),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetAllPartnerDeliveries<TRes>
    implements CopyWith$Variables$Query$GetAllPartnerDeliveries<TRes> {
  _CopyWithStubImpl$Variables$Query$GetAllPartnerDeliveries(this._res);

  TRes _res;

  call({
    Input$FilterDeliveryInput? filterDeliveryInput,
    int? limit,
    int? page,
  }) => _res;
}

class Query$GetAllPartnerDeliveries {
  Query$GetAllPartnerDeliveries({
    required this.getAllPartnerDeliveries,
    this.$__typename = 'Query',
  });

  factory Query$GetAllPartnerDeliveries.fromJson(Map<String, dynamic> json) {
    final l$getAllPartnerDeliveries = json['getAllPartnerDeliveries'];
    final l$$__typename = json['__typename'];
    return Query$GetAllPartnerDeliveries(
      getAllPartnerDeliveries:
          Query$GetAllPartnerDeliveries$getAllPartnerDeliveries.fromJson(
            (l$getAllPartnerDeliveries as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetAllPartnerDeliveries$getAllPartnerDeliveries
  getAllPartnerDeliveries;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getAllPartnerDeliveries = getAllPartnerDeliveries;
    _resultData['getAllPartnerDeliveries'] = l$getAllPartnerDeliveries.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getAllPartnerDeliveries = getAllPartnerDeliveries;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getAllPartnerDeliveries, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllPartnerDeliveries ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getAllPartnerDeliveries = getAllPartnerDeliveries;
    final lOther$getAllPartnerDeliveries = other.getAllPartnerDeliveries;
    if (l$getAllPartnerDeliveries != lOther$getAllPartnerDeliveries) {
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

extension UtilityExtension$Query$GetAllPartnerDeliveries
    on Query$GetAllPartnerDeliveries {
  CopyWith$Query$GetAllPartnerDeliveries<Query$GetAllPartnerDeliveries>
  get copyWith => CopyWith$Query$GetAllPartnerDeliveries(this, (i) => i);
}

abstract class CopyWith$Query$GetAllPartnerDeliveries<TRes> {
  factory CopyWith$Query$GetAllPartnerDeliveries(
    Query$GetAllPartnerDeliveries instance,
    TRes Function(Query$GetAllPartnerDeliveries) then,
  ) = _CopyWithImpl$Query$GetAllPartnerDeliveries;

  factory CopyWith$Query$GetAllPartnerDeliveries.stub(TRes res) =
      _CopyWithStubImpl$Query$GetAllPartnerDeliveries;

  TRes call({
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries?
    getAllPartnerDeliveries,
    String? $__typename,
  });
  CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries<TRes>
  get getAllPartnerDeliveries;
}

class _CopyWithImpl$Query$GetAllPartnerDeliveries<TRes>
    implements CopyWith$Query$GetAllPartnerDeliveries<TRes> {
  _CopyWithImpl$Query$GetAllPartnerDeliveries(this._instance, this._then);

  final Query$GetAllPartnerDeliveries _instance;

  final TRes Function(Query$GetAllPartnerDeliveries) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getAllPartnerDeliveries = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllPartnerDeliveries(
      getAllPartnerDeliveries:
          getAllPartnerDeliveries == _undefined ||
              getAllPartnerDeliveries == null
          ? _instance.getAllPartnerDeliveries
          : (getAllPartnerDeliveries
                as Query$GetAllPartnerDeliveries$getAllPartnerDeliveries),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries<TRes>
  get getAllPartnerDeliveries {
    final local$getAllPartnerDeliveries = _instance.getAllPartnerDeliveries;
    return CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries(
      local$getAllPartnerDeliveries,
      (e) => call(getAllPartnerDeliveries: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetAllPartnerDeliveries<TRes>
    implements CopyWith$Query$GetAllPartnerDeliveries<TRes> {
  _CopyWithStubImpl$Query$GetAllPartnerDeliveries(this._res);

  TRes _res;

  call({
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries?
    getAllPartnerDeliveries,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries<TRes>
  get getAllPartnerDeliveries =>
      CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries.stub(_res);
}

const documentNodeQueryGetAllPartnerDeliveries = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetAllPartnerDeliveries'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'filterDeliveryInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'FilterDeliveryInput'),
            isNonNull: false,
          ),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'limit')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'page')),
          type: NamedTypeNode(name: NameNode(value: 'Int'), isNonNull: false),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getAllPartnerDeliveries'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'filterDeliveryInput'),
                value: VariableNode(
                  name: NameNode(value: 'filterDeliveryInput'),
                ),
              ),
              ArgumentNode(
                name: NameNode(value: 'limit'),
                value: VariableNode(name: NameNode(value: 'limit')),
              ),
              ArgumentNode(
                name: NameNode(value: 'page'),
                value: VariableNode(name: NameNode(value: 'page')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'items'),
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
                  name: NameNode(value: 'pageInfo'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'currentPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'itemCount'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'itemsPerPage'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'totalItems'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'totalPages'),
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
Query$GetAllPartnerDeliveries _parserFn$Query$GetAllPartnerDeliveries(
  Map<String, dynamic> data,
) => Query$GetAllPartnerDeliveries.fromJson(data);
typedef OnQueryComplete$Query$GetAllPartnerDeliveries =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Query$GetAllPartnerDeliveries?,
    );

class Options$Query$GetAllPartnerDeliveries
    extends graphql.QueryOptions<Query$GetAllPartnerDeliveries> {
  Options$Query$GetAllPartnerDeliveries({
    String? operationName,
    Variables$Query$GetAllPartnerDeliveries? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetAllPartnerDeliveries? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetAllPartnerDeliveries? onComplete,
    graphql.OnQueryError? onError,
  }) : onCompleteWithParsed = onComplete,
       super(
         variables: variables?.toJson() ?? {},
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
                     : _parserFn$Query$GetAllPartnerDeliveries(data),
               ),
         onError: onError,
         document: documentNodeQueryGetAllPartnerDeliveries,
         parserFn: _parserFn$Query$GetAllPartnerDeliveries,
       );

  final OnQueryComplete$Query$GetAllPartnerDeliveries? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetAllPartnerDeliveries
    extends graphql.WatchQueryOptions<Query$GetAllPartnerDeliveries> {
  WatchOptions$Query$GetAllPartnerDeliveries({
    String? operationName,
    Variables$Query$GetAllPartnerDeliveries? variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetAllPartnerDeliveries? typedOptimisticResult,
    graphql.Context? context,
    Duration? pollInterval,
    bool? eagerlyFetchResults,
    bool carryForwardDataOnException = true,
    bool fetchResults = false,
  }) : super(
         variables: variables?.toJson() ?? {},
         operationName: operationName,
         fetchPolicy: fetchPolicy,
         errorPolicy: errorPolicy,
         cacheRereadPolicy: cacheRereadPolicy,
         optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
         context: context,
         document: documentNodeQueryGetAllPartnerDeliveries,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetAllPartnerDeliveries,
       );
}

class FetchMoreOptions$Query$GetAllPartnerDeliveries
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetAllPartnerDeliveries({
    required graphql.UpdateQuery updateQuery,
    Variables$Query$GetAllPartnerDeliveries? variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables?.toJson() ?? {},
         document: documentNodeQueryGetAllPartnerDeliveries,
       );
}

extension ClientExtension$Query$GetAllPartnerDeliveries
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetAllPartnerDeliveries>>
  query$GetAllPartnerDeliveries([
    Options$Query$GetAllPartnerDeliveries? options,
  ]) async =>
      await this.query(options ?? Options$Query$GetAllPartnerDeliveries());

  graphql.ObservableQuery<Query$GetAllPartnerDeliveries>
  watchQuery$GetAllPartnerDeliveries([
    WatchOptions$Query$GetAllPartnerDeliveries? options,
  ]) =>
      this.watchQuery(options ?? WatchOptions$Query$GetAllPartnerDeliveries());

  void writeQuery$GetAllPartnerDeliveries({
    required Query$GetAllPartnerDeliveries data,
    Variables$Query$GetAllPartnerDeliveries? variables,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetAllPartnerDeliveries,
      ),
      variables: variables?.toJson() ?? const {},
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetAllPartnerDeliveries? readQuery$GetAllPartnerDeliveries({
    Variables$Query$GetAllPartnerDeliveries? variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetAllPartnerDeliveries,
        ),
        variables: variables?.toJson() ?? const {},
      ),
      optimistic: optimistic,
    );
    return result == null
        ? null
        : Query$GetAllPartnerDeliveries.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetAllPartnerDeliveries>
useQuery$GetAllPartnerDeliveries([
  Options$Query$GetAllPartnerDeliveries? options,
]) => graphql_flutter.useQuery(
  options ?? Options$Query$GetAllPartnerDeliveries(),
);
graphql.ObservableQuery<Query$GetAllPartnerDeliveries>
useWatchQuery$GetAllPartnerDeliveries([
  WatchOptions$Query$GetAllPartnerDeliveries? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetAllPartnerDeliveries(),
);

class Query$GetAllPartnerDeliveries$Widget
    extends graphql_flutter.Query<Query$GetAllPartnerDeliveries> {
  Query$GetAllPartnerDeliveries$Widget({
    widgets.Key? key,
    Options$Query$GetAllPartnerDeliveries? options,
    required graphql_flutter.QueryBuilder<Query$GetAllPartnerDeliveries>
    builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetAllPartnerDeliveries(),
         builder: builder,
       );
}

class Query$GetAllPartnerDeliveries$getAllPartnerDeliveries {
  Query$GetAllPartnerDeliveries$getAllPartnerDeliveries({
    this.items,
    this.pageInfo,
    this.$__typename = 'DeliveryPaginated',
  });

  factory Query$GetAllPartnerDeliveries$getAllPartnerDeliveries.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$items = json['items'];
    final l$pageInfo = json['pageInfo'];
    final l$$__typename = json['__typename'];
    return Query$GetAllPartnerDeliveries$getAllPartnerDeliveries(
      items: (l$items as List<dynamic>?)
          ?.map(
            (e) =>
                Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      pageInfo: l$pageInfo == null
          ? null
          : Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo.fromJson(
              (l$pageInfo as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items>?
  items;

  final Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo?
  pageInfo;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$items = items;
    _resultData['items'] = l$items?.map((e) => e.toJson()).toList();
    final l$pageInfo = pageInfo;
    _resultData['pageInfo'] = l$pageInfo?.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$items = items;
    final l$pageInfo = pageInfo;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$items == null ? null : Object.hashAll(l$items.map((v) => v)),
      l$pageInfo,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllPartnerDeliveries$getAllPartnerDeliveries ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$items = items;
    final lOther$items = other.items;
    if (l$items != null && lOther$items != null) {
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
    } else if (l$items != lOther$items) {
      return false;
    }
    final l$pageInfo = pageInfo;
    final lOther$pageInfo = other.pageInfo;
    if (l$pageInfo != lOther$pageInfo) {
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

extension UtilityExtension$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries
    on Query$GetAllPartnerDeliveries$getAllPartnerDeliveries {
  CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries<
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries
  >
  get copyWith =>
      CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries<
  TRes
> {
  factory CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries(
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries instance,
    TRes Function(Query$GetAllPartnerDeliveries$getAllPartnerDeliveries) then,
  ) = _CopyWithImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries;

  factory CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries;

  TRes call({
    List<Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items>? items,
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo? pageInfo,
    String? $__typename,
  });
  TRes items(
    Iterable<Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items>?
    Function(
      Iterable<
        CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items<
          Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items
        >
      >?,
    )
    _fn,
  );
  CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo<TRes>
  get pageInfo;
}

class _CopyWithImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries<TRes>
    implements
        CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries<TRes> {
  _CopyWithImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries(
    this._instance,
    this._then,
  );

  final Query$GetAllPartnerDeliveries$getAllPartnerDeliveries _instance;

  final TRes Function(Query$GetAllPartnerDeliveries$getAllPartnerDeliveries)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? items = _undefined,
    Object? pageInfo = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries(
      items: items == _undefined
          ? _instance.items
          : (items
                as List<
                  Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items
                >?),
      pageInfo: pageInfo == _undefined
          ? _instance.pageInfo
          : (pageInfo
                as Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes items(
    Iterable<Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items>?
    Function(
      Iterable<
        CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items<
          Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items
        >
      >?,
    )
    _fn,
  ) => call(
    items: _fn(
      _instance.items?.map(
        (e) =>
            CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items(
              e,
              (i) => i,
            ),
      ),
    )?.toList(),
  );

  CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo<TRes>
  get pageInfo {
    final local$pageInfo = _instance.pageInfo;
    return local$pageInfo == null
        ? CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo(
            local$pageInfo,
            (e) => call(pageInfo: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries<
  TRes
>
    implements
        CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries<TRes> {
  _CopyWithStubImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries(
    this._res,
  );

  TRes _res;

  call({
    List<Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items>? items,
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo? pageInfo,
    String? $__typename,
  }) => _res;

  items(_fn) => _res;

  CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo<TRes>
  get pageInfo =>
      CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo.stub(
        _res,
      );
}

class Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items {
  Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items({
    required this.id,
    required this.type,
    required this.status,
    required this.deliveryId,
    required this.estimatedTime,
    required this.createdAt,
    required this.updatedAt,
    this.$__typename = 'Delivery',
  });

  factory Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$type = json['type'];
    final l$status = json['status'];
    final l$deliveryId = json['deliveryId'];
    final l$estimatedTime = json['estimatedTime'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items(
      id: (l$id as String),
      type: fromJson$Enum$DeliveryType((l$type as String)),
      status: fromJson$Enum$DeliveryStatus((l$status as String)),
      deliveryId: (l$deliveryId as String),
      estimatedTime: (l$estimatedTime as num).toDouble(),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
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
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$type,
      l$status,
      l$deliveryId,
      l$estimatedTime,
      l$createdAt,
      l$updatedAt,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items ||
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items
    on Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items {
  CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items<
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items
  >
  get copyWith =>
      CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items<
  TRes
> {
  factory CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items(
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items instance,
    TRes Function(Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items)
    then,
  ) = _CopyWithImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items;

  factory CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items;

  TRes call({
    String? id,
    Enum$DeliveryType? type,
    Enum$DeliveryStatus? status,
    String? deliveryId,
    double? estimatedTime,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items<
  TRes
>
    implements
        CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items<
          TRes
        > {
  _CopyWithImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items(
    this._instance,
    this._then,
  );

  final Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items _instance;

  final TRes Function(
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items,
  )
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
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items(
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
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items<
  TRes
>
    implements
        CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items<
          TRes
        > {
  _CopyWithStubImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$items(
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
    String? $__typename,
  }) => _res;
}

class Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo {
  Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo({
    required this.currentPage,
    required this.itemCount,
    required this.itemsPerPage,
    required this.totalItems,
    required this.totalPages,
    this.$__typename = 'PageInfo',
  });

  factory Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$currentPage = json['currentPage'];
    final l$itemCount = json['itemCount'];
    final l$itemsPerPage = json['itemsPerPage'];
    final l$totalItems = json['totalItems'];
    final l$totalPages = json['totalPages'];
    final l$$__typename = json['__typename'];
    return Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo(
      currentPage: (l$currentPage as num).toDouble(),
      itemCount: (l$itemCount as num).toDouble(),
      itemsPerPage: (l$itemsPerPage as num).toDouble(),
      totalItems: (l$totalItems as num).toDouble(),
      totalPages: (l$totalPages as num).toDouble(),
      $__typename: (l$$__typename as String),
    );
  }

  final double currentPage;

  final double itemCount;

  final double itemsPerPage;

  final double totalItems;

  final double totalPages;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$currentPage = currentPage;
    _resultData['currentPage'] = l$currentPage;
    final l$itemCount = itemCount;
    _resultData['itemCount'] = l$itemCount;
    final l$itemsPerPage = itemsPerPage;
    _resultData['itemsPerPage'] = l$itemsPerPage;
    final l$totalItems = totalItems;
    _resultData['totalItems'] = l$totalItems;
    final l$totalPages = totalPages;
    _resultData['totalPages'] = l$totalPages;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$currentPage = currentPage;
    final l$itemCount = itemCount;
    final l$itemsPerPage = itemsPerPage;
    final l$totalItems = totalItems;
    final l$totalPages = totalPages;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$currentPage,
      l$itemCount,
      l$itemsPerPage,
      l$totalItems,
      l$totalPages,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other
            is! Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$currentPage = currentPage;
    final lOther$currentPage = other.currentPage;
    if (l$currentPage != lOther$currentPage) {
      return false;
    }
    final l$itemCount = itemCount;
    final lOther$itemCount = other.itemCount;
    if (l$itemCount != lOther$itemCount) {
      return false;
    }
    final l$itemsPerPage = itemsPerPage;
    final lOther$itemsPerPage = other.itemsPerPage;
    if (l$itemsPerPage != lOther$itemsPerPage) {
      return false;
    }
    final l$totalItems = totalItems;
    final lOther$totalItems = other.totalItems;
    if (l$totalItems != lOther$totalItems) {
      return false;
    }
    final l$totalPages = totalPages;
    final lOther$totalPages = other.totalPages;
    if (l$totalPages != lOther$totalPages) {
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

extension UtilityExtension$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo
    on Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo {
  CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo<
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo
  >
  get copyWith =>
      CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo<
  TRes
> {
  factory CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo(
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo instance,
    TRes Function(
      Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo,
    )
    then,
  ) = _CopyWithImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo;

  factory CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo;

  TRes call({
    double? currentPage,
    double? itemCount,
    double? itemsPerPage,
    double? totalItems,
    double? totalPages,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo<
  TRes
>
    implements
        CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo<
          TRes
        > {
  _CopyWithImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo(
    this._instance,
    this._then,
  );

  final Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo
  _instance;

  final TRes Function(
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? currentPage = _undefined,
    Object? itemCount = _undefined,
    Object? itemsPerPage = _undefined,
    Object? totalItems = _undefined,
    Object? totalPages = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo(
      currentPage: currentPage == _undefined || currentPage == null
          ? _instance.currentPage
          : (currentPage as double),
      itemCount: itemCount == _undefined || itemCount == null
          ? _instance.itemCount
          : (itemCount as double),
      itemsPerPage: itemsPerPage == _undefined || itemsPerPage == null
          ? _instance.itemsPerPage
          : (itemsPerPage as double),
      totalItems: totalItems == _undefined || totalItems == null
          ? _instance.totalItems
          : (totalItems as double),
      totalPages: totalPages == _undefined || totalPages == null
          ? _instance.totalPages
          : (totalPages as double),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo<
  TRes
>
    implements
        CopyWith$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo<
          TRes
        > {
  _CopyWithStubImpl$Query$GetAllPartnerDeliveries$getAllPartnerDeliveries$pageInfo(
    this._res,
  );

  TRes _res;

  call({
    double? currentPage,
    double? itemCount,
    double? itemsPerPage,
    double? totalItems,
    double? totalPages,
    String? $__typename,
  }) => _res;
}

class Variables$Query$GetDelivery {
  factory Variables$Query$GetDelivery({required String getDeliveryId}) =>
      Variables$Query$GetDelivery._({r'getDeliveryId': getDeliveryId});

  Variables$Query$GetDelivery._(this._$data);

  factory Variables$Query$GetDelivery.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$getDeliveryId = data['getDeliveryId'];
    result$data['getDeliveryId'] = (l$getDeliveryId as String);
    return Variables$Query$GetDelivery._(result$data);
  }

  Map<String, dynamic> _$data;

  String get getDeliveryId => (_$data['getDeliveryId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$getDeliveryId = getDeliveryId;
    result$data['getDeliveryId'] = l$getDeliveryId;
    return result$data;
  }

  CopyWith$Variables$Query$GetDelivery<Variables$Query$GetDelivery>
  get copyWith => CopyWith$Variables$Query$GetDelivery(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$GetDelivery ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$getDeliveryId = getDeliveryId;
    final lOther$getDeliveryId = other.getDeliveryId;
    if (l$getDeliveryId != lOther$getDeliveryId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$getDeliveryId = getDeliveryId;
    return Object.hashAll([l$getDeliveryId]);
  }
}

abstract class CopyWith$Variables$Query$GetDelivery<TRes> {
  factory CopyWith$Variables$Query$GetDelivery(
    Variables$Query$GetDelivery instance,
    TRes Function(Variables$Query$GetDelivery) then,
  ) = _CopyWithImpl$Variables$Query$GetDelivery;

  factory CopyWith$Variables$Query$GetDelivery.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$GetDelivery;

  TRes call({String? getDeliveryId});
}

class _CopyWithImpl$Variables$Query$GetDelivery<TRes>
    implements CopyWith$Variables$Query$GetDelivery<TRes> {
  _CopyWithImpl$Variables$Query$GetDelivery(this._instance, this._then);

  final Variables$Query$GetDelivery _instance;

  final TRes Function(Variables$Query$GetDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? getDeliveryId = _undefined}) => _then(
    Variables$Query$GetDelivery._({
      ..._instance._$data,
      if (getDeliveryId != _undefined && getDeliveryId != null)
        'getDeliveryId': (getDeliveryId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$GetDelivery<TRes>
    implements CopyWith$Variables$Query$GetDelivery<TRes> {
  _CopyWithStubImpl$Variables$Query$GetDelivery(this._res);

  TRes _res;

  call({String? getDeliveryId}) => _res;
}

class Query$GetDelivery {
  Query$GetDelivery({required this.getDelivery, this.$__typename = 'Query'});

  factory Query$GetDelivery.fromJson(Map<String, dynamic> json) {
    final l$getDelivery = json['getDelivery'];
    final l$$__typename = json['__typename'];
    return Query$GetDelivery(
      getDelivery: Query$GetDelivery$getDelivery.fromJson(
        (l$getDelivery as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetDelivery$getDelivery getDelivery;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getDelivery = getDelivery;
    _resultData['getDelivery'] = l$getDelivery.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getDelivery = getDelivery;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getDelivery, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetDelivery || runtimeType != other.runtimeType) {
      return false;
    }
    final l$getDelivery = getDelivery;
    final lOther$getDelivery = other.getDelivery;
    if (l$getDelivery != lOther$getDelivery) {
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

extension UtilityExtension$Query$GetDelivery on Query$GetDelivery {
  CopyWith$Query$GetDelivery<Query$GetDelivery> get copyWith =>
      CopyWith$Query$GetDelivery(this, (i) => i);
}

abstract class CopyWith$Query$GetDelivery<TRes> {
  factory CopyWith$Query$GetDelivery(
    Query$GetDelivery instance,
    TRes Function(Query$GetDelivery) then,
  ) = _CopyWithImpl$Query$GetDelivery;

  factory CopyWith$Query$GetDelivery.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDelivery;

  TRes call({Query$GetDelivery$getDelivery? getDelivery, String? $__typename});
  CopyWith$Query$GetDelivery$getDelivery<TRes> get getDelivery;
}

class _CopyWithImpl$Query$GetDelivery<TRes>
    implements CopyWith$Query$GetDelivery<TRes> {
  _CopyWithImpl$Query$GetDelivery(this._instance, this._then);

  final Query$GetDelivery _instance;

  final TRes Function(Query$GetDelivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getDelivery = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDelivery(
      getDelivery: getDelivery == _undefined || getDelivery == null
          ? _instance.getDelivery
          : (getDelivery as Query$GetDelivery$getDelivery),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetDelivery$getDelivery<TRes> get getDelivery {
    final local$getDelivery = _instance.getDelivery;
    return CopyWith$Query$GetDelivery$getDelivery(
      local$getDelivery,
      (e) => call(getDelivery: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetDelivery<TRes>
    implements CopyWith$Query$GetDelivery<TRes> {
  _CopyWithStubImpl$Query$GetDelivery(this._res);

  TRes _res;

  call({Query$GetDelivery$getDelivery? getDelivery, String? $__typename}) =>
      _res;

  CopyWith$Query$GetDelivery$getDelivery<TRes> get getDelivery =>
      CopyWith$Query$GetDelivery$getDelivery.stub(_res);
}

const documentNodeQueryGetDelivery = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetDelivery'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'getDeliveryId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getDelivery'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'id'),
                value: VariableNode(name: NameNode(value: 'getDeliveryId')),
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
Query$GetDelivery _parserFn$Query$GetDelivery(Map<String, dynamic> data) =>
    Query$GetDelivery.fromJson(data);
typedef OnQueryComplete$Query$GetDelivery =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetDelivery?);

class Options$Query$GetDelivery
    extends graphql.QueryOptions<Query$GetDelivery> {
  Options$Query$GetDelivery({
    String? operationName,
    required Variables$Query$GetDelivery variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetDelivery? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetDelivery? onComplete,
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
                 data == null ? null : _parserFn$Query$GetDelivery(data),
               ),
         onError: onError,
         document: documentNodeQueryGetDelivery,
         parserFn: _parserFn$Query$GetDelivery,
       );

  final OnQueryComplete$Query$GetDelivery? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetDelivery
    extends graphql.WatchQueryOptions<Query$GetDelivery> {
  WatchOptions$Query$GetDelivery({
    String? operationName,
    required Variables$Query$GetDelivery variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetDelivery? typedOptimisticResult,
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
         document: documentNodeQueryGetDelivery,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetDelivery,
       );
}

class FetchMoreOptions$Query$GetDelivery extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetDelivery({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$GetDelivery variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeQueryGetDelivery,
       );
}

extension ClientExtension$Query$GetDelivery on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetDelivery>> query$GetDelivery(
    Options$Query$GetDelivery options,
  ) async => await this.query(options);

  graphql.ObservableQuery<Query$GetDelivery> watchQuery$GetDelivery(
    WatchOptions$Query$GetDelivery options,
  ) => this.watchQuery(options);

  void writeQuery$GetDelivery({
    required Query$GetDelivery data,
    required Variables$Query$GetDelivery variables,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryGetDelivery),
      variables: variables.toJson(),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetDelivery? readQuery$GetDelivery({
    required Variables$Query$GetDelivery variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryGetDelivery),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetDelivery.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetDelivery> useQuery$GetDelivery(
  Options$Query$GetDelivery options,
) => graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$GetDelivery> useWatchQuery$GetDelivery(
  WatchOptions$Query$GetDelivery options,
) => graphql_flutter.useWatchQuery(options);

class Query$GetDelivery$Widget
    extends graphql_flutter.Query<Query$GetDelivery> {
  Query$GetDelivery$Widget({
    widgets.Key? key,
    required Options$Query$GetDelivery options,
    required graphql_flutter.QueryBuilder<Query$GetDelivery> builder,
  }) : super(key: key, options: options, builder: builder);
}

class Query$GetDelivery$getDelivery {
  Query$GetDelivery$getDelivery({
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

  factory Query$GetDelivery$getDelivery.fromJson(Map<String, dynamic> json) {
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
    return Query$GetDelivery$getDelivery(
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
          : Query$GetDelivery$getDelivery$pickUp.fromJson(
              (l$pickUp as Map<String, dynamic>),
            ),
      dropOff: Query$GetDelivery$getDelivery$dropOff.fromJson(
        (l$dropOff as Map<String, dynamic>),
      ),
      recipient: l$recipient == null
          ? null
          : Query$GetDelivery$getDelivery$recipient.fromJson(
              (l$recipient as Map<String, dynamic>),
            ),
      packages: (l$packages as List<dynamic>?)
          ?.map(
            (e) => Query$GetDelivery$getDelivery$packages.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      stops: (l$stops as List<dynamic>?)
          ?.map(
            (e) => Query$GetDelivery$getDelivery$stops.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      user: Query$GetDelivery$getDelivery$user.fromJson(
        (l$user as Map<String, dynamic>),
      ),
      accounts: (l$accounts as List<dynamic>?)
          ?.map(
            (e) => Query$GetDelivery$getDelivery$accounts.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      acceptedOffer: l$acceptedOffer == null
          ? null
          : Query$GetDelivery$getDelivery$acceptedOffer.fromJson(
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

  final Query$GetDelivery$getDelivery$pickUp? pickUp;

  final Query$GetDelivery$getDelivery$dropOff dropOff;

  final Query$GetDelivery$getDelivery$recipient? recipient;

  final List<Query$GetDelivery$getDelivery$packages>? packages;

  final List<Query$GetDelivery$getDelivery$stops>? stops;

  final Query$GetDelivery$getDelivery$user user;

  final List<Query$GetDelivery$getDelivery$accounts>? accounts;

  final Query$GetDelivery$getDelivery$acceptedOffer? acceptedOffer;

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
    if (other is! Query$GetDelivery$getDelivery ||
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

extension UtilityExtension$Query$GetDelivery$getDelivery
    on Query$GetDelivery$getDelivery {
  CopyWith$Query$GetDelivery$getDelivery<Query$GetDelivery$getDelivery>
  get copyWith => CopyWith$Query$GetDelivery$getDelivery(this, (i) => i);
}

abstract class CopyWith$Query$GetDelivery$getDelivery<TRes> {
  factory CopyWith$Query$GetDelivery$getDelivery(
    Query$GetDelivery$getDelivery instance,
    TRes Function(Query$GetDelivery$getDelivery) then,
  ) = _CopyWithImpl$Query$GetDelivery$getDelivery;

  factory CopyWith$Query$GetDelivery$getDelivery.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDelivery$getDelivery;

  TRes call({
    String? id,
    Enum$DeliveryType? type,
    Enum$DeliveryStatus? status,
    String? deliveryId,
    double? estimatedTime,
    String? pin,
    String? createdAt,
    String? updatedAt,
    Query$GetDelivery$getDelivery$pickUp? pickUp,
    Query$GetDelivery$getDelivery$dropOff? dropOff,
    Query$GetDelivery$getDelivery$recipient? recipient,
    List<Query$GetDelivery$getDelivery$packages>? packages,
    List<Query$GetDelivery$getDelivery$stops>? stops,
    Query$GetDelivery$getDelivery$user? user,
    List<Query$GetDelivery$getDelivery$accounts>? accounts,
    Query$GetDelivery$getDelivery$acceptedOffer? acceptedOffer,
    String? $__typename,
  });
  CopyWith$Query$GetDelivery$getDelivery$pickUp<TRes> get pickUp;
  CopyWith$Query$GetDelivery$getDelivery$dropOff<TRes> get dropOff;
  CopyWith$Query$GetDelivery$getDelivery$recipient<TRes> get recipient;
  TRes packages(
    Iterable<Query$GetDelivery$getDelivery$packages>? Function(
      Iterable<
        CopyWith$Query$GetDelivery$getDelivery$packages<
          Query$GetDelivery$getDelivery$packages
        >
      >?,
    )
    _fn,
  );
  TRes stops(
    Iterable<Query$GetDelivery$getDelivery$stops>? Function(
      Iterable<
        CopyWith$Query$GetDelivery$getDelivery$stops<
          Query$GetDelivery$getDelivery$stops
        >
      >?,
    )
    _fn,
  );
  CopyWith$Query$GetDelivery$getDelivery$user<TRes> get user;
  TRes accounts(
    Iterable<Query$GetDelivery$getDelivery$accounts>? Function(
      Iterable<
        CopyWith$Query$GetDelivery$getDelivery$accounts<
          Query$GetDelivery$getDelivery$accounts
        >
      >?,
    )
    _fn,
  );
  CopyWith$Query$GetDelivery$getDelivery$acceptedOffer<TRes> get acceptedOffer;
}

class _CopyWithImpl$Query$GetDelivery$getDelivery<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery<TRes> {
  _CopyWithImpl$Query$GetDelivery$getDelivery(this._instance, this._then);

  final Query$GetDelivery$getDelivery _instance;

  final TRes Function(Query$GetDelivery$getDelivery) _then;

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
    Query$GetDelivery$getDelivery(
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
          : (pickUp as Query$GetDelivery$getDelivery$pickUp?),
      dropOff: dropOff == _undefined || dropOff == null
          ? _instance.dropOff
          : (dropOff as Query$GetDelivery$getDelivery$dropOff),
      recipient: recipient == _undefined
          ? _instance.recipient
          : (recipient as Query$GetDelivery$getDelivery$recipient?),
      packages: packages == _undefined
          ? _instance.packages
          : (packages as List<Query$GetDelivery$getDelivery$packages>?),
      stops: stops == _undefined
          ? _instance.stops
          : (stops as List<Query$GetDelivery$getDelivery$stops>?),
      user: user == _undefined || user == null
          ? _instance.user
          : (user as Query$GetDelivery$getDelivery$user),
      accounts: accounts == _undefined
          ? _instance.accounts
          : (accounts as List<Query$GetDelivery$getDelivery$accounts>?),
      acceptedOffer: acceptedOffer == _undefined
          ? _instance.acceptedOffer
          : (acceptedOffer as Query$GetDelivery$getDelivery$acceptedOffer?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetDelivery$getDelivery$pickUp<TRes> get pickUp {
    final local$pickUp = _instance.pickUp;
    return local$pickUp == null
        ? CopyWith$Query$GetDelivery$getDelivery$pickUp.stub(_then(_instance))
        : CopyWith$Query$GetDelivery$getDelivery$pickUp(
            local$pickUp,
            (e) => call(pickUp: e),
          );
  }

  CopyWith$Query$GetDelivery$getDelivery$dropOff<TRes> get dropOff {
    final local$dropOff = _instance.dropOff;
    return CopyWith$Query$GetDelivery$getDelivery$dropOff(
      local$dropOff,
      (e) => call(dropOff: e),
    );
  }

  CopyWith$Query$GetDelivery$getDelivery$recipient<TRes> get recipient {
    final local$recipient = _instance.recipient;
    return local$recipient == null
        ? CopyWith$Query$GetDelivery$getDelivery$recipient.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetDelivery$getDelivery$recipient(
            local$recipient,
            (e) => call(recipient: e),
          );
  }

  TRes packages(
    Iterable<Query$GetDelivery$getDelivery$packages>? Function(
      Iterable<
        CopyWith$Query$GetDelivery$getDelivery$packages<
          Query$GetDelivery$getDelivery$packages
        >
      >?,
    )
    _fn,
  ) => call(
    packages: _fn(
      _instance.packages?.map(
        (e) => CopyWith$Query$GetDelivery$getDelivery$packages(e, (i) => i),
      ),
    )?.toList(),
  );

  TRes stops(
    Iterable<Query$GetDelivery$getDelivery$stops>? Function(
      Iterable<
        CopyWith$Query$GetDelivery$getDelivery$stops<
          Query$GetDelivery$getDelivery$stops
        >
      >?,
    )
    _fn,
  ) => call(
    stops: _fn(
      _instance.stops?.map(
        (e) => CopyWith$Query$GetDelivery$getDelivery$stops(e, (i) => i),
      ),
    )?.toList(),
  );

  CopyWith$Query$GetDelivery$getDelivery$user<TRes> get user {
    final local$user = _instance.user;
    return CopyWith$Query$GetDelivery$getDelivery$user(
      local$user,
      (e) => call(user: e),
    );
  }

  TRes accounts(
    Iterable<Query$GetDelivery$getDelivery$accounts>? Function(
      Iterable<
        CopyWith$Query$GetDelivery$getDelivery$accounts<
          Query$GetDelivery$getDelivery$accounts
        >
      >?,
    )
    _fn,
  ) => call(
    accounts: _fn(
      _instance.accounts?.map(
        (e) => CopyWith$Query$GetDelivery$getDelivery$accounts(e, (i) => i),
      ),
    )?.toList(),
  );

  CopyWith$Query$GetDelivery$getDelivery$acceptedOffer<TRes> get acceptedOffer {
    final local$acceptedOffer = _instance.acceptedOffer;
    return local$acceptedOffer == null
        ? CopyWith$Query$GetDelivery$getDelivery$acceptedOffer.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetDelivery$getDelivery$acceptedOffer(
            local$acceptedOffer,
            (e) => call(acceptedOffer: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetDelivery$getDelivery<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery<TRes> {
  _CopyWithStubImpl$Query$GetDelivery$getDelivery(this._res);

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
    Query$GetDelivery$getDelivery$pickUp? pickUp,
    Query$GetDelivery$getDelivery$dropOff? dropOff,
    Query$GetDelivery$getDelivery$recipient? recipient,
    List<Query$GetDelivery$getDelivery$packages>? packages,
    List<Query$GetDelivery$getDelivery$stops>? stops,
    Query$GetDelivery$getDelivery$user? user,
    List<Query$GetDelivery$getDelivery$accounts>? accounts,
    Query$GetDelivery$getDelivery$acceptedOffer? acceptedOffer,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetDelivery$getDelivery$pickUp<TRes> get pickUp =>
      CopyWith$Query$GetDelivery$getDelivery$pickUp.stub(_res);

  CopyWith$Query$GetDelivery$getDelivery$dropOff<TRes> get dropOff =>
      CopyWith$Query$GetDelivery$getDelivery$dropOff.stub(_res);

  CopyWith$Query$GetDelivery$getDelivery$recipient<TRes> get recipient =>
      CopyWith$Query$GetDelivery$getDelivery$recipient.stub(_res);

  packages(_fn) => _res;

  stops(_fn) => _res;

  CopyWith$Query$GetDelivery$getDelivery$user<TRes> get user =>
      CopyWith$Query$GetDelivery$getDelivery$user.stub(_res);

  accounts(_fn) => _res;

  CopyWith$Query$GetDelivery$getDelivery$acceptedOffer<TRes>
  get acceptedOffer =>
      CopyWith$Query$GetDelivery$getDelivery$acceptedOffer.stub(_res);
}

class Query$GetDelivery$getDelivery$pickUp {
  Query$GetDelivery$getDelivery$pickUp({
    required this.address,
    required this.coordinates,
    this.$__typename = 'Location',
  });

  factory Query$GetDelivery$getDelivery$pickUp.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$coordinates = json['coordinates'];
    final l$$__typename = json['__typename'];
    return Query$GetDelivery$getDelivery$pickUp(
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
    if (other is! Query$GetDelivery$getDelivery$pickUp ||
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

extension UtilityExtension$Query$GetDelivery$getDelivery$pickUp
    on Query$GetDelivery$getDelivery$pickUp {
  CopyWith$Query$GetDelivery$getDelivery$pickUp<
    Query$GetDelivery$getDelivery$pickUp
  >
  get copyWith => CopyWith$Query$GetDelivery$getDelivery$pickUp(this, (i) => i);
}

abstract class CopyWith$Query$GetDelivery$getDelivery$pickUp<TRes> {
  factory CopyWith$Query$GetDelivery$getDelivery$pickUp(
    Query$GetDelivery$getDelivery$pickUp instance,
    TRes Function(Query$GetDelivery$getDelivery$pickUp) then,
  ) = _CopyWithImpl$Query$GetDelivery$getDelivery$pickUp;

  factory CopyWith$Query$GetDelivery$getDelivery$pickUp.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDelivery$getDelivery$pickUp;

  TRes call({String? address, List<double>? coordinates, String? $__typename});
}

class _CopyWithImpl$Query$GetDelivery$getDelivery$pickUp<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$pickUp<TRes> {
  _CopyWithImpl$Query$GetDelivery$getDelivery$pickUp(
    this._instance,
    this._then,
  );

  final Query$GetDelivery$getDelivery$pickUp _instance;

  final TRes Function(Query$GetDelivery$getDelivery$pickUp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address = _undefined,
    Object? coordinates = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDelivery$getDelivery$pickUp(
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

class _CopyWithStubImpl$Query$GetDelivery$getDelivery$pickUp<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$pickUp<TRes> {
  _CopyWithStubImpl$Query$GetDelivery$getDelivery$pickUp(this._res);

  TRes _res;

  call({String? address, List<double>? coordinates, String? $__typename}) =>
      _res;
}

class Query$GetDelivery$getDelivery$dropOff {
  Query$GetDelivery$getDelivery$dropOff({
    required this.address,
    required this.coordinates,
    this.$__typename = 'Location',
  });

  factory Query$GetDelivery$getDelivery$dropOff.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$coordinates = json['coordinates'];
    final l$$__typename = json['__typename'];
    return Query$GetDelivery$getDelivery$dropOff(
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
    if (other is! Query$GetDelivery$getDelivery$dropOff ||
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

extension UtilityExtension$Query$GetDelivery$getDelivery$dropOff
    on Query$GetDelivery$getDelivery$dropOff {
  CopyWith$Query$GetDelivery$getDelivery$dropOff<
    Query$GetDelivery$getDelivery$dropOff
  >
  get copyWith =>
      CopyWith$Query$GetDelivery$getDelivery$dropOff(this, (i) => i);
}

abstract class CopyWith$Query$GetDelivery$getDelivery$dropOff<TRes> {
  factory CopyWith$Query$GetDelivery$getDelivery$dropOff(
    Query$GetDelivery$getDelivery$dropOff instance,
    TRes Function(Query$GetDelivery$getDelivery$dropOff) then,
  ) = _CopyWithImpl$Query$GetDelivery$getDelivery$dropOff;

  factory CopyWith$Query$GetDelivery$getDelivery$dropOff.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDelivery$getDelivery$dropOff;

  TRes call({String? address, List<double>? coordinates, String? $__typename});
}

class _CopyWithImpl$Query$GetDelivery$getDelivery$dropOff<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$dropOff<TRes> {
  _CopyWithImpl$Query$GetDelivery$getDelivery$dropOff(
    this._instance,
    this._then,
  );

  final Query$GetDelivery$getDelivery$dropOff _instance;

  final TRes Function(Query$GetDelivery$getDelivery$dropOff) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address = _undefined,
    Object? coordinates = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDelivery$getDelivery$dropOff(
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

class _CopyWithStubImpl$Query$GetDelivery$getDelivery$dropOff<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$dropOff<TRes> {
  _CopyWithStubImpl$Query$GetDelivery$getDelivery$dropOff(this._res);

  TRes _res;

  call({String? address, List<double>? coordinates, String? $__typename}) =>
      _res;
}

class Query$GetDelivery$getDelivery$recipient {
  Query$GetDelivery$getDelivery$recipient({
    required this.name,
    required this.phoneNumber,
    this.$__typename = 'Recipient',
  });

  factory Query$GetDelivery$getDelivery$recipient.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Query$GetDelivery$getDelivery$recipient(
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
    if (other is! Query$GetDelivery$getDelivery$recipient ||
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

extension UtilityExtension$Query$GetDelivery$getDelivery$recipient
    on Query$GetDelivery$getDelivery$recipient {
  CopyWith$Query$GetDelivery$getDelivery$recipient<
    Query$GetDelivery$getDelivery$recipient
  >
  get copyWith =>
      CopyWith$Query$GetDelivery$getDelivery$recipient(this, (i) => i);
}

abstract class CopyWith$Query$GetDelivery$getDelivery$recipient<TRes> {
  factory CopyWith$Query$GetDelivery$getDelivery$recipient(
    Query$GetDelivery$getDelivery$recipient instance,
    TRes Function(Query$GetDelivery$getDelivery$recipient) then,
  ) = _CopyWithImpl$Query$GetDelivery$getDelivery$recipient;

  factory CopyWith$Query$GetDelivery$getDelivery$recipient.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDelivery$getDelivery$recipient;

  TRes call({String? name, String? phoneNumber, String? $__typename});
}

class _CopyWithImpl$Query$GetDelivery$getDelivery$recipient<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$recipient<TRes> {
  _CopyWithImpl$Query$GetDelivery$getDelivery$recipient(
    this._instance,
    this._then,
  );

  final Query$GetDelivery$getDelivery$recipient _instance;

  final TRes Function(Query$GetDelivery$getDelivery$recipient) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDelivery$getDelivery$recipient(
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

class _CopyWithStubImpl$Query$GetDelivery$getDelivery$recipient<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$recipient<TRes> {
  _CopyWithStubImpl$Query$GetDelivery$getDelivery$recipient(this._res);

  TRes _res;

  call({String? name, String? phoneNumber, String? $__typename}) => _res;
}

class Query$GetDelivery$getDelivery$packages {
  Query$GetDelivery$getDelivery$packages({
    required this.name,
    required this.quantity,
    this.recieptUrl,
    this.instruction,
    this.estimatedWeight,
    required this.dimension,
    this.condition,
    this.$__typename = 'Package',
  });

  factory Query$GetDelivery$getDelivery$packages.fromJson(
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
    return Query$GetDelivery$getDelivery$packages(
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
    if (other is! Query$GetDelivery$getDelivery$packages ||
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

extension UtilityExtension$Query$GetDelivery$getDelivery$packages
    on Query$GetDelivery$getDelivery$packages {
  CopyWith$Query$GetDelivery$getDelivery$packages<
    Query$GetDelivery$getDelivery$packages
  >
  get copyWith =>
      CopyWith$Query$GetDelivery$getDelivery$packages(this, (i) => i);
}

abstract class CopyWith$Query$GetDelivery$getDelivery$packages<TRes> {
  factory CopyWith$Query$GetDelivery$getDelivery$packages(
    Query$GetDelivery$getDelivery$packages instance,
    TRes Function(Query$GetDelivery$getDelivery$packages) then,
  ) = _CopyWithImpl$Query$GetDelivery$getDelivery$packages;

  factory CopyWith$Query$GetDelivery$getDelivery$packages.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDelivery$getDelivery$packages;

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

class _CopyWithImpl$Query$GetDelivery$getDelivery$packages<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$packages<TRes> {
  _CopyWithImpl$Query$GetDelivery$getDelivery$packages(
    this._instance,
    this._then,
  );

  final Query$GetDelivery$getDelivery$packages _instance;

  final TRes Function(Query$GetDelivery$getDelivery$packages) _then;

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
    Query$GetDelivery$getDelivery$packages(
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

class _CopyWithStubImpl$Query$GetDelivery$getDelivery$packages<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$packages<TRes> {
  _CopyWithStubImpl$Query$GetDelivery$getDelivery$packages(this._res);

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

class Query$GetDelivery$getDelivery$stops {
  Query$GetDelivery$getDelivery$stops({
    this.instruction,
    required this.items,
    required this.location,
    this.$__typename = 'Stop',
  });

  factory Query$GetDelivery$getDelivery$stops.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$instruction = json['instruction'];
    final l$items = json['items'];
    final l$location = json['location'];
    final l$$__typename = json['__typename'];
    return Query$GetDelivery$getDelivery$stops(
      instruction: (l$instruction as String?),
      items: (l$items as List<dynamic>)
          .map(
            (e) => Query$GetDelivery$getDelivery$stops$items.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      location: Query$GetDelivery$getDelivery$stops$location.fromJson(
        (l$location as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final String? instruction;

  final List<Query$GetDelivery$getDelivery$stops$items> items;

  final Query$GetDelivery$getDelivery$stops$location location;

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
    if (other is! Query$GetDelivery$getDelivery$stops ||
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

extension UtilityExtension$Query$GetDelivery$getDelivery$stops
    on Query$GetDelivery$getDelivery$stops {
  CopyWith$Query$GetDelivery$getDelivery$stops<
    Query$GetDelivery$getDelivery$stops
  >
  get copyWith => CopyWith$Query$GetDelivery$getDelivery$stops(this, (i) => i);
}

abstract class CopyWith$Query$GetDelivery$getDelivery$stops<TRes> {
  factory CopyWith$Query$GetDelivery$getDelivery$stops(
    Query$GetDelivery$getDelivery$stops instance,
    TRes Function(Query$GetDelivery$getDelivery$stops) then,
  ) = _CopyWithImpl$Query$GetDelivery$getDelivery$stops;

  factory CopyWith$Query$GetDelivery$getDelivery$stops.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDelivery$getDelivery$stops;

  TRes call({
    String? instruction,
    List<Query$GetDelivery$getDelivery$stops$items>? items,
    Query$GetDelivery$getDelivery$stops$location? location,
    String? $__typename,
  });
  TRes items(
    Iterable<Query$GetDelivery$getDelivery$stops$items> Function(
      Iterable<
        CopyWith$Query$GetDelivery$getDelivery$stops$items<
          Query$GetDelivery$getDelivery$stops$items
        >
      >,
    )
    _fn,
  );
  CopyWith$Query$GetDelivery$getDelivery$stops$location<TRes> get location;
}

class _CopyWithImpl$Query$GetDelivery$getDelivery$stops<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$stops<TRes> {
  _CopyWithImpl$Query$GetDelivery$getDelivery$stops(this._instance, this._then);

  final Query$GetDelivery$getDelivery$stops _instance;

  final TRes Function(Query$GetDelivery$getDelivery$stops) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? instruction = _undefined,
    Object? items = _undefined,
    Object? location = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDelivery$getDelivery$stops(
      instruction: instruction == _undefined
          ? _instance.instruction
          : (instruction as String?),
      items: items == _undefined || items == null
          ? _instance.items
          : (items as List<Query$GetDelivery$getDelivery$stops$items>),
      location: location == _undefined || location == null
          ? _instance.location
          : (location as Query$GetDelivery$getDelivery$stops$location),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes items(
    Iterable<Query$GetDelivery$getDelivery$stops$items> Function(
      Iterable<
        CopyWith$Query$GetDelivery$getDelivery$stops$items<
          Query$GetDelivery$getDelivery$stops$items
        >
      >,
    )
    _fn,
  ) => call(
    items: _fn(
      _instance.items.map(
        (e) => CopyWith$Query$GetDelivery$getDelivery$stops$items(e, (i) => i),
      ),
    ).toList(),
  );

  CopyWith$Query$GetDelivery$getDelivery$stops$location<TRes> get location {
    final local$location = _instance.location;
    return CopyWith$Query$GetDelivery$getDelivery$stops$location(
      local$location,
      (e) => call(location: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetDelivery$getDelivery$stops<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$stops<TRes> {
  _CopyWithStubImpl$Query$GetDelivery$getDelivery$stops(this._res);

  TRes _res;

  call({
    String? instruction,
    List<Query$GetDelivery$getDelivery$stops$items>? items,
    Query$GetDelivery$getDelivery$stops$location? location,
    String? $__typename,
  }) => _res;

  items(_fn) => _res;

  CopyWith$Query$GetDelivery$getDelivery$stops$location<TRes> get location =>
      CopyWith$Query$GetDelivery$getDelivery$stops$location.stub(_res);
}

class Query$GetDelivery$getDelivery$stops$items {
  Query$GetDelivery$getDelivery$stops$items({
    required this.name,
    required this.quantity,
    this.$__typename = 'Item',
  });

  factory Query$GetDelivery$getDelivery$stops$items.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$name = json['name'];
    final l$quantity = json['quantity'];
    final l$$__typename = json['__typename'];
    return Query$GetDelivery$getDelivery$stops$items(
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
    if (other is! Query$GetDelivery$getDelivery$stops$items ||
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

extension UtilityExtension$Query$GetDelivery$getDelivery$stops$items
    on Query$GetDelivery$getDelivery$stops$items {
  CopyWith$Query$GetDelivery$getDelivery$stops$items<
    Query$GetDelivery$getDelivery$stops$items
  >
  get copyWith =>
      CopyWith$Query$GetDelivery$getDelivery$stops$items(this, (i) => i);
}

abstract class CopyWith$Query$GetDelivery$getDelivery$stops$items<TRes> {
  factory CopyWith$Query$GetDelivery$getDelivery$stops$items(
    Query$GetDelivery$getDelivery$stops$items instance,
    TRes Function(Query$GetDelivery$getDelivery$stops$items) then,
  ) = _CopyWithImpl$Query$GetDelivery$getDelivery$stops$items;

  factory CopyWith$Query$GetDelivery$getDelivery$stops$items.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDelivery$getDelivery$stops$items;

  TRes call({String? name, double? quantity, String? $__typename});
}

class _CopyWithImpl$Query$GetDelivery$getDelivery$stops$items<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$stops$items<TRes> {
  _CopyWithImpl$Query$GetDelivery$getDelivery$stops$items(
    this._instance,
    this._then,
  );

  final Query$GetDelivery$getDelivery$stops$items _instance;

  final TRes Function(Query$GetDelivery$getDelivery$stops$items) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? quantity = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDelivery$getDelivery$stops$items(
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

class _CopyWithStubImpl$Query$GetDelivery$getDelivery$stops$items<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$stops$items<TRes> {
  _CopyWithStubImpl$Query$GetDelivery$getDelivery$stops$items(this._res);

  TRes _res;

  call({String? name, double? quantity, String? $__typename}) => _res;
}

class Query$GetDelivery$getDelivery$stops$location {
  Query$GetDelivery$getDelivery$stops$location({
    required this.address,
    required this.coordinates,
    this.$__typename = 'Location',
  });

  factory Query$GetDelivery$getDelivery$stops$location.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$address = json['address'];
    final l$coordinates = json['coordinates'];
    final l$$__typename = json['__typename'];
    return Query$GetDelivery$getDelivery$stops$location(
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
    if (other is! Query$GetDelivery$getDelivery$stops$location ||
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

extension UtilityExtension$Query$GetDelivery$getDelivery$stops$location
    on Query$GetDelivery$getDelivery$stops$location {
  CopyWith$Query$GetDelivery$getDelivery$stops$location<
    Query$GetDelivery$getDelivery$stops$location
  >
  get copyWith =>
      CopyWith$Query$GetDelivery$getDelivery$stops$location(this, (i) => i);
}

abstract class CopyWith$Query$GetDelivery$getDelivery$stops$location<TRes> {
  factory CopyWith$Query$GetDelivery$getDelivery$stops$location(
    Query$GetDelivery$getDelivery$stops$location instance,
    TRes Function(Query$GetDelivery$getDelivery$stops$location) then,
  ) = _CopyWithImpl$Query$GetDelivery$getDelivery$stops$location;

  factory CopyWith$Query$GetDelivery$getDelivery$stops$location.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDelivery$getDelivery$stops$location;

  TRes call({String? address, List<double>? coordinates, String? $__typename});
}

class _CopyWithImpl$Query$GetDelivery$getDelivery$stops$location<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$stops$location<TRes> {
  _CopyWithImpl$Query$GetDelivery$getDelivery$stops$location(
    this._instance,
    this._then,
  );

  final Query$GetDelivery$getDelivery$stops$location _instance;

  final TRes Function(Query$GetDelivery$getDelivery$stops$location) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? address = _undefined,
    Object? coordinates = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDelivery$getDelivery$stops$location(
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

class _CopyWithStubImpl$Query$GetDelivery$getDelivery$stops$location<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$stops$location<TRes> {
  _CopyWithStubImpl$Query$GetDelivery$getDelivery$stops$location(this._res);

  TRes _res;

  call({String? address, List<double>? coordinates, String? $__typename}) =>
      _res;
}

class Query$GetDelivery$getDelivery$user {
  Query$GetDelivery$getDelivery$user({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.$__typename = 'User',
  });

  factory Query$GetDelivery$getDelivery$user.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$email = json['email'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Query$GetDelivery$getDelivery$user(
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
    if (other is! Query$GetDelivery$getDelivery$user ||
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

extension UtilityExtension$Query$GetDelivery$getDelivery$user
    on Query$GetDelivery$getDelivery$user {
  CopyWith$Query$GetDelivery$getDelivery$user<
    Query$GetDelivery$getDelivery$user
  >
  get copyWith => CopyWith$Query$GetDelivery$getDelivery$user(this, (i) => i);
}

abstract class CopyWith$Query$GetDelivery$getDelivery$user<TRes> {
  factory CopyWith$Query$GetDelivery$getDelivery$user(
    Query$GetDelivery$getDelivery$user instance,
    TRes Function(Query$GetDelivery$getDelivery$user) then,
  ) = _CopyWithImpl$Query$GetDelivery$getDelivery$user;

  factory CopyWith$Query$GetDelivery$getDelivery$user.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDelivery$getDelivery$user;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetDelivery$getDelivery$user<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$user<TRes> {
  _CopyWithImpl$Query$GetDelivery$getDelivery$user(this._instance, this._then);

  final Query$GetDelivery$getDelivery$user _instance;

  final TRes Function(Query$GetDelivery$getDelivery$user) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? email = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetDelivery$getDelivery$user(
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

class _CopyWithStubImpl$Query$GetDelivery$getDelivery$user<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$user<TRes> {
  _CopyWithStubImpl$Query$GetDelivery$getDelivery$user(this._res);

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

class Query$GetDelivery$getDelivery$accounts {
  Query$GetDelivery$getDelivery$accounts({
    required this.accountName,
    required this.accountNumber,
    required this.bankName,
    required this.externalReference,
    required this.status,
    required this.createdAt,
    required this.expiresAt,
    this.$__typename = 'Account',
  });

  factory Query$GetDelivery$getDelivery$accounts.fromJson(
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
    return Query$GetDelivery$getDelivery$accounts(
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
    if (other is! Query$GetDelivery$getDelivery$accounts ||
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

extension UtilityExtension$Query$GetDelivery$getDelivery$accounts
    on Query$GetDelivery$getDelivery$accounts {
  CopyWith$Query$GetDelivery$getDelivery$accounts<
    Query$GetDelivery$getDelivery$accounts
  >
  get copyWith =>
      CopyWith$Query$GetDelivery$getDelivery$accounts(this, (i) => i);
}

abstract class CopyWith$Query$GetDelivery$getDelivery$accounts<TRes> {
  factory CopyWith$Query$GetDelivery$getDelivery$accounts(
    Query$GetDelivery$getDelivery$accounts instance,
    TRes Function(Query$GetDelivery$getDelivery$accounts) then,
  ) = _CopyWithImpl$Query$GetDelivery$getDelivery$accounts;

  factory CopyWith$Query$GetDelivery$getDelivery$accounts.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDelivery$getDelivery$accounts;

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

class _CopyWithImpl$Query$GetDelivery$getDelivery$accounts<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$accounts<TRes> {
  _CopyWithImpl$Query$GetDelivery$getDelivery$accounts(
    this._instance,
    this._then,
  );

  final Query$GetDelivery$getDelivery$accounts _instance;

  final TRes Function(Query$GetDelivery$getDelivery$accounts) _then;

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
    Query$GetDelivery$getDelivery$accounts(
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

class _CopyWithStubImpl$Query$GetDelivery$getDelivery$accounts<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$accounts<TRes> {
  _CopyWithStubImpl$Query$GetDelivery$getDelivery$accounts(this._res);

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

class Query$GetDelivery$getDelivery$acceptedOffer {
  Query$GetDelivery$getDelivery$acceptedOffer({
    required this.amount,
    required this.createdAt,
    required this.id,
    required this.partner,
    required this.partnerStatus,
    required this.updatedAt,
    required this.userStatus,
    this.$__typename = 'Offer',
  });

  factory Query$GetDelivery$getDelivery$acceptedOffer.fromJson(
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
    return Query$GetDelivery$getDelivery$acceptedOffer(
      amount: (l$amount as String),
      createdAt: (l$createdAt as String),
      id: (l$id as String),
      partner: Query$GetDelivery$getDelivery$acceptedOffer$partner.fromJson(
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

  final Query$GetDelivery$getDelivery$acceptedOffer$partner partner;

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
    if (other is! Query$GetDelivery$getDelivery$acceptedOffer ||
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

extension UtilityExtension$Query$GetDelivery$getDelivery$acceptedOffer
    on Query$GetDelivery$getDelivery$acceptedOffer {
  CopyWith$Query$GetDelivery$getDelivery$acceptedOffer<
    Query$GetDelivery$getDelivery$acceptedOffer
  >
  get copyWith =>
      CopyWith$Query$GetDelivery$getDelivery$acceptedOffer(this, (i) => i);
}

abstract class CopyWith$Query$GetDelivery$getDelivery$acceptedOffer<TRes> {
  factory CopyWith$Query$GetDelivery$getDelivery$acceptedOffer(
    Query$GetDelivery$getDelivery$acceptedOffer instance,
    TRes Function(Query$GetDelivery$getDelivery$acceptedOffer) then,
  ) = _CopyWithImpl$Query$GetDelivery$getDelivery$acceptedOffer;

  factory CopyWith$Query$GetDelivery$getDelivery$acceptedOffer.stub(TRes res) =
      _CopyWithStubImpl$Query$GetDelivery$getDelivery$acceptedOffer;

  TRes call({
    String? amount,
    String? createdAt,
    String? id,
    Query$GetDelivery$getDelivery$acceptedOffer$partner? partner,
    Enum$OfferStatus? partnerStatus,
    String? updatedAt,
    Enum$OfferStatus? userStatus,
    String? $__typename,
  });
  CopyWith$Query$GetDelivery$getDelivery$acceptedOffer$partner<TRes>
  get partner;
}

class _CopyWithImpl$Query$GetDelivery$getDelivery$acceptedOffer<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$acceptedOffer<TRes> {
  _CopyWithImpl$Query$GetDelivery$getDelivery$acceptedOffer(
    this._instance,
    this._then,
  );

  final Query$GetDelivery$getDelivery$acceptedOffer _instance;

  final TRes Function(Query$GetDelivery$getDelivery$acceptedOffer) _then;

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
    Query$GetDelivery$getDelivery$acceptedOffer(
      amount: amount == _undefined || amount == null
          ? _instance.amount
          : (amount as String),
      createdAt: createdAt == _undefined || createdAt == null
          ? _instance.createdAt
          : (createdAt as String),
      id: id == _undefined || id == null ? _instance.id : (id as String),
      partner: partner == _undefined || partner == null
          ? _instance.partner
          : (partner as Query$GetDelivery$getDelivery$acceptedOffer$partner),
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

  CopyWith$Query$GetDelivery$getDelivery$acceptedOffer$partner<TRes>
  get partner {
    final local$partner = _instance.partner;
    return CopyWith$Query$GetDelivery$getDelivery$acceptedOffer$partner(
      local$partner,
      (e) => call(partner: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetDelivery$getDelivery$acceptedOffer<TRes>
    implements CopyWith$Query$GetDelivery$getDelivery$acceptedOffer<TRes> {
  _CopyWithStubImpl$Query$GetDelivery$getDelivery$acceptedOffer(this._res);

  TRes _res;

  call({
    String? amount,
    String? createdAt,
    String? id,
    Query$GetDelivery$getDelivery$acceptedOffer$partner? partner,
    Enum$OfferStatus? partnerStatus,
    String? updatedAt,
    Enum$OfferStatus? userStatus,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetDelivery$getDelivery$acceptedOffer$partner<TRes>
  get partner =>
      CopyWith$Query$GetDelivery$getDelivery$acceptedOffer$partner.stub(_res);
}

class Query$GetDelivery$getDelivery$acceptedOffer$partner {
  Query$GetDelivery$getDelivery$acceptedOffer$partner({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    required this.email,
    this.$__typename = 'User',
  });

  factory Query$GetDelivery$getDelivery$acceptedOffer$partner.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$phoneNumber = json['phoneNumber'];
    final l$email = json['email'];
    final l$$__typename = json['__typename'];
    return Query$GetDelivery$getDelivery$acceptedOffer$partner(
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
    if (other is! Query$GetDelivery$getDelivery$acceptedOffer$partner ||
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

extension UtilityExtension$Query$GetDelivery$getDelivery$acceptedOffer$partner
    on Query$GetDelivery$getDelivery$acceptedOffer$partner {
  CopyWith$Query$GetDelivery$getDelivery$acceptedOffer$partner<
    Query$GetDelivery$getDelivery$acceptedOffer$partner
  >
  get copyWith => CopyWith$Query$GetDelivery$getDelivery$acceptedOffer$partner(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Query$GetDelivery$getDelivery$acceptedOffer$partner<
  TRes
> {
  factory CopyWith$Query$GetDelivery$getDelivery$acceptedOffer$partner(
    Query$GetDelivery$getDelivery$acceptedOffer$partner instance,
    TRes Function(Query$GetDelivery$getDelivery$acceptedOffer$partner) then,
  ) = _CopyWithImpl$Query$GetDelivery$getDelivery$acceptedOffer$partner;

  factory CopyWith$Query$GetDelivery$getDelivery$acceptedOffer$partner.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetDelivery$getDelivery$acceptedOffer$partner;

  TRes call({
    String? id,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? email,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetDelivery$getDelivery$acceptedOffer$partner<TRes>
    implements
        CopyWith$Query$GetDelivery$getDelivery$acceptedOffer$partner<TRes> {
  _CopyWithImpl$Query$GetDelivery$getDelivery$acceptedOffer$partner(
    this._instance,
    this._then,
  );

  final Query$GetDelivery$getDelivery$acceptedOffer$partner _instance;

  final TRes Function(Query$GetDelivery$getDelivery$acceptedOffer$partner)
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
    Query$GetDelivery$getDelivery$acceptedOffer$partner(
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

class _CopyWithStubImpl$Query$GetDelivery$getDelivery$acceptedOffer$partner<
  TRes
>
    implements
        CopyWith$Query$GetDelivery$getDelivery$acceptedOffer$partner<TRes> {
  _CopyWithStubImpl$Query$GetDelivery$getDelivery$acceptedOffer$partner(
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

class Variables$Query$PaymentTest {
  factory Variables$Query$PaymentTest({
    required String accountNumber,
    required String amount,
  }) => Variables$Query$PaymentTest._({
    r'accountNumber': accountNumber,
    r'amount': amount,
  });

  Variables$Query$PaymentTest._(this._$data);

  factory Variables$Query$PaymentTest.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$accountNumber = data['accountNumber'];
    result$data['accountNumber'] = (l$accountNumber as String);
    final l$amount = data['amount'];
    result$data['amount'] = (l$amount as String);
    return Variables$Query$PaymentTest._(result$data);
  }

  Map<String, dynamic> _$data;

  String get accountNumber => (_$data['accountNumber'] as String);

  String get amount => (_$data['amount'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$accountNumber = accountNumber;
    result$data['accountNumber'] = l$accountNumber;
    final l$amount = amount;
    result$data['amount'] = l$amount;
    return result$data;
  }

  CopyWith$Variables$Query$PaymentTest<Variables$Query$PaymentTest>
  get copyWith => CopyWith$Variables$Query$PaymentTest(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Query$PaymentTest ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$accountNumber = accountNumber;
    final lOther$accountNumber = other.accountNumber;
    if (l$accountNumber != lOther$accountNumber) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$accountNumber = accountNumber;
    final l$amount = amount;
    return Object.hashAll([l$accountNumber, l$amount]);
  }
}

abstract class CopyWith$Variables$Query$PaymentTest<TRes> {
  factory CopyWith$Variables$Query$PaymentTest(
    Variables$Query$PaymentTest instance,
    TRes Function(Variables$Query$PaymentTest) then,
  ) = _CopyWithImpl$Variables$Query$PaymentTest;

  factory CopyWith$Variables$Query$PaymentTest.stub(TRes res) =
      _CopyWithStubImpl$Variables$Query$PaymentTest;

  TRes call({String? accountNumber, String? amount});
}

class _CopyWithImpl$Variables$Query$PaymentTest<TRes>
    implements CopyWith$Variables$Query$PaymentTest<TRes> {
  _CopyWithImpl$Variables$Query$PaymentTest(this._instance, this._then);

  final Variables$Query$PaymentTest _instance;

  final TRes Function(Variables$Query$PaymentTest) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? accountNumber = _undefined,
    Object? amount = _undefined,
  }) => _then(
    Variables$Query$PaymentTest._({
      ..._instance._$data,
      if (accountNumber != _undefined && accountNumber != null)
        'accountNumber': (accountNumber as String),
      if (amount != _undefined && amount != null) 'amount': (amount as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Query$PaymentTest<TRes>
    implements CopyWith$Variables$Query$PaymentTest<TRes> {
  _CopyWithStubImpl$Variables$Query$PaymentTest(this._res);

  TRes _res;

  call({String? accountNumber, String? amount}) => _res;
}

class Query$PaymentTest {
  Query$PaymentTest({required this.paymentTest, this.$__typename = 'Query'});

  factory Query$PaymentTest.fromJson(Map<String, dynamic> json) {
    final l$paymentTest = json['paymentTest'];
    final l$$__typename = json['__typename'];
    return Query$PaymentTest(
      paymentTest: (l$paymentTest as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String paymentTest;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$paymentTest = paymentTest;
    _resultData['paymentTest'] = l$paymentTest;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$paymentTest = paymentTest;
    final l$$__typename = $__typename;
    return Object.hashAll([l$paymentTest, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$PaymentTest || runtimeType != other.runtimeType) {
      return false;
    }
    final l$paymentTest = paymentTest;
    final lOther$paymentTest = other.paymentTest;
    if (l$paymentTest != lOther$paymentTest) {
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

extension UtilityExtension$Query$PaymentTest on Query$PaymentTest {
  CopyWith$Query$PaymentTest<Query$PaymentTest> get copyWith =>
      CopyWith$Query$PaymentTest(this, (i) => i);
}

abstract class CopyWith$Query$PaymentTest<TRes> {
  factory CopyWith$Query$PaymentTest(
    Query$PaymentTest instance,
    TRes Function(Query$PaymentTest) then,
  ) = _CopyWithImpl$Query$PaymentTest;

  factory CopyWith$Query$PaymentTest.stub(TRes res) =
      _CopyWithStubImpl$Query$PaymentTest;

  TRes call({String? paymentTest, String? $__typename});
}

class _CopyWithImpl$Query$PaymentTest<TRes>
    implements CopyWith$Query$PaymentTest<TRes> {
  _CopyWithImpl$Query$PaymentTest(this._instance, this._then);

  final Query$PaymentTest _instance;

  final TRes Function(Query$PaymentTest) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? paymentTest = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$PaymentTest(
      paymentTest: paymentTest == _undefined || paymentTest == null
          ? _instance.paymentTest
          : (paymentTest as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$PaymentTest<TRes>
    implements CopyWith$Query$PaymentTest<TRes> {
  _CopyWithStubImpl$Query$PaymentTest(this._res);

  TRes _res;

  call({String? paymentTest, String? $__typename}) => _res;
}

const documentNodeQueryPaymentTest = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'PaymentTest'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'accountNumber')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'amount')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'paymentTest'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'accountNumber'),
                value: VariableNode(name: NameNode(value: 'accountNumber')),
              ),
              ArgumentNode(
                name: NameNode(value: 'amount'),
                value: VariableNode(name: NameNode(value: 'amount')),
              ),
            ],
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
  ],
);
Query$PaymentTest _parserFn$Query$PaymentTest(Map<String, dynamic> data) =>
    Query$PaymentTest.fromJson(data);
typedef OnQueryComplete$Query$PaymentTest =
    FutureOr<void> Function(Map<String, dynamic>?, Query$PaymentTest?);

class Options$Query$PaymentTest
    extends graphql.QueryOptions<Query$PaymentTest> {
  Options$Query$PaymentTest({
    String? operationName,
    required Variables$Query$PaymentTest variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$PaymentTest? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$PaymentTest? onComplete,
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
                 data == null ? null : _parserFn$Query$PaymentTest(data),
               ),
         onError: onError,
         document: documentNodeQueryPaymentTest,
         parserFn: _parserFn$Query$PaymentTest,
       );

  final OnQueryComplete$Query$PaymentTest? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$PaymentTest
    extends graphql.WatchQueryOptions<Query$PaymentTest> {
  WatchOptions$Query$PaymentTest({
    String? operationName,
    required Variables$Query$PaymentTest variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$PaymentTest? typedOptimisticResult,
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
         document: documentNodeQueryPaymentTest,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$PaymentTest,
       );
}

class FetchMoreOptions$Query$PaymentTest extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$PaymentTest({
    required graphql.UpdateQuery updateQuery,
    required Variables$Query$PaymentTest variables,
  }) : super(
         updateQuery: updateQuery,
         variables: variables.toJson(),
         document: documentNodeQueryPaymentTest,
       );
}

extension ClientExtension$Query$PaymentTest on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$PaymentTest>> query$PaymentTest(
    Options$Query$PaymentTest options,
  ) async => await this.query(options);

  graphql.ObservableQuery<Query$PaymentTest> watchQuery$PaymentTest(
    WatchOptions$Query$PaymentTest options,
  ) => this.watchQuery(options);

  void writeQuery$PaymentTest({
    required Query$PaymentTest data,
    required Variables$Query$PaymentTest variables,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(document: documentNodeQueryPaymentTest),
      variables: variables.toJson(),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$PaymentTest? readQuery$PaymentTest({
    required Variables$Query$PaymentTest variables,
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryPaymentTest),
        variables: variables.toJson(),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$PaymentTest.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$PaymentTest> useQuery$PaymentTest(
  Options$Query$PaymentTest options,
) => graphql_flutter.useQuery(options);
graphql.ObservableQuery<Query$PaymentTest> useWatchQuery$PaymentTest(
  WatchOptions$Query$PaymentTest options,
) => graphql_flutter.useWatchQuery(options);

class Query$PaymentTest$Widget
    extends graphql_flutter.Query<Query$PaymentTest> {
  Query$PaymentTest$Widget({
    widgets.Key? key,
    required Options$Query$PaymentTest options,
    required graphql_flutter.QueryBuilder<Query$PaymentTest> builder,
  }) : super(key: key, options: options, builder: builder);
}
