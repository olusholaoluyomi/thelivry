import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$GetPartnerDetails {
  Query$GetPartnerDetails({
    required this.getPartnerDetails,
    this.$__typename = 'Query',
  });

  factory Query$GetPartnerDetails.fromJson(Map<String, dynamic> json) {
    final l$getPartnerDetails = json['getPartnerDetails'];
    final l$$__typename = json['__typename'];
    return Query$GetPartnerDetails(
      getPartnerDetails: Query$GetPartnerDetails$getPartnerDetails.fromJson(
        (l$getPartnerDetails as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetPartnerDetails$getPartnerDetails getPartnerDetails;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getPartnerDetails = getPartnerDetails;
    _resultData['getPartnerDetails'] = l$getPartnerDetails.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getPartnerDetails = getPartnerDetails;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getPartnerDetails, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetPartnerDetails || runtimeType != other.runtimeType) {
      return false;
    }
    final l$getPartnerDetails = getPartnerDetails;
    final lOther$getPartnerDetails = other.getPartnerDetails;
    if (l$getPartnerDetails != lOther$getPartnerDetails) {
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

extension UtilityExtension$Query$GetPartnerDetails on Query$GetPartnerDetails {
  CopyWith$Query$GetPartnerDetails<Query$GetPartnerDetails> get copyWith =>
      CopyWith$Query$GetPartnerDetails(this, (i) => i);
}

abstract class CopyWith$Query$GetPartnerDetails<TRes> {
  factory CopyWith$Query$GetPartnerDetails(
    Query$GetPartnerDetails instance,
    TRes Function(Query$GetPartnerDetails) then,
  ) = _CopyWithImpl$Query$GetPartnerDetails;

  factory CopyWith$Query$GetPartnerDetails.stub(TRes res) =
      _CopyWithStubImpl$Query$GetPartnerDetails;

  TRes call({
    Query$GetPartnerDetails$getPartnerDetails? getPartnerDetails,
    String? $__typename,
  });
  CopyWith$Query$GetPartnerDetails$getPartnerDetails<TRes>
  get getPartnerDetails;
}

class _CopyWithImpl$Query$GetPartnerDetails<TRes>
    implements CopyWith$Query$GetPartnerDetails<TRes> {
  _CopyWithImpl$Query$GetPartnerDetails(this._instance, this._then);

  final Query$GetPartnerDetails _instance;

  final TRes Function(Query$GetPartnerDetails) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? getPartnerDetails = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetPartnerDetails(
      getPartnerDetails:
          getPartnerDetails == _undefined || getPartnerDetails == null
          ? _instance.getPartnerDetails
          : (getPartnerDetails as Query$GetPartnerDetails$getPartnerDetails),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Query$GetPartnerDetails$getPartnerDetails<TRes>
  get getPartnerDetails {
    final local$getPartnerDetails = _instance.getPartnerDetails;
    return CopyWith$Query$GetPartnerDetails$getPartnerDetails(
      local$getPartnerDetails,
      (e) => call(getPartnerDetails: e),
    );
  }
}

class _CopyWithStubImpl$Query$GetPartnerDetails<TRes>
    implements CopyWith$Query$GetPartnerDetails<TRes> {
  _CopyWithStubImpl$Query$GetPartnerDetails(this._res);

  TRes _res;

  call({
    Query$GetPartnerDetails$getPartnerDetails? getPartnerDetails,
    String? $__typename,
  }) => _res;

  CopyWith$Query$GetPartnerDetails$getPartnerDetails<TRes>
  get getPartnerDetails =>
      CopyWith$Query$GetPartnerDetails$getPartnerDetails.stub(_res);
}

const documentNodeQueryGetPartnerDetails = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetPartnerDetails'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getPartnerDetails'),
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
                  name: NameNode(value: 'availability'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'day'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'time'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: SelectionSetNode(
                          selections: [
                            FieldNode(
                              name: NameNode(value: 'from'),
                              alias: null,
                              arguments: [],
                              directives: [],
                              selectionSet: null,
                            ),
                            FieldNode(
                              name: NameNode(value: 'to'),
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
                  name: NameNode(value: 'bloodGroup'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'emergencyNumber'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'operationAreaLGA'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'operationAreaRegion'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'operationAreaState'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'transportation'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: SelectionSetNode(
                    selections: [
                      FieldNode(
                        name: NameNode(value: 'color'),
                        alias: null,
                        arguments: [],
                        directives: [],
                        selectionSet: null,
                      ),
                      FieldNode(
                        name: NameNode(value: 'manufactureYear'),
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
                        name: NameNode(value: 'registerationNumber'),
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
                        name: NameNode(value: 'weightType'),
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
Query$GetPartnerDetails _parserFn$Query$GetPartnerDetails(
  Map<String, dynamic> data,
) => Query$GetPartnerDetails.fromJson(data);
typedef OnQueryComplete$Query$GetPartnerDetails =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetPartnerDetails?);

class Options$Query$GetPartnerDetails
    extends graphql.QueryOptions<Query$GetPartnerDetails> {
  Options$Query$GetPartnerDetails({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetPartnerDetails? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetPartnerDetails? onComplete,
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
                 data == null ? null : _parserFn$Query$GetPartnerDetails(data),
               ),
         onError: onError,
         document: documentNodeQueryGetPartnerDetails,
         parserFn: _parserFn$Query$GetPartnerDetails,
       );

  final OnQueryComplete$Query$GetPartnerDetails? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetPartnerDetails
    extends graphql.WatchQueryOptions<Query$GetPartnerDetails> {
  WatchOptions$Query$GetPartnerDetails({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetPartnerDetails? typedOptimisticResult,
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
         document: documentNodeQueryGetPartnerDetails,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetPartnerDetails,
       );
}

class FetchMoreOptions$Query$GetPartnerDetails
    extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetPartnerDetails({
    required graphql.UpdateQuery updateQuery,
  }) : super(
         updateQuery: updateQuery,
         document: documentNodeQueryGetPartnerDetails,
       );
}

extension ClientExtension$Query$GetPartnerDetails on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetPartnerDetails>> query$GetPartnerDetails([
    Options$Query$GetPartnerDetails? options,
  ]) async => await this.query(options ?? Options$Query$GetPartnerDetails());

  graphql.ObservableQuery<Query$GetPartnerDetails>
  watchQuery$GetPartnerDetails([
    WatchOptions$Query$GetPartnerDetails? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$GetPartnerDetails());

  void writeQuery$GetPartnerDetails({
    required Query$GetPartnerDetails data,
    bool broadcast = true,
  }) => this.writeQuery(
    graphql.Request(
      operation: graphql.Operation(
        document: documentNodeQueryGetPartnerDetails,
      ),
    ),
    data: data.toJson(),
    broadcast: broadcast,
  );

  Query$GetPartnerDetails? readQuery$GetPartnerDetails({
    bool optimistic = true,
  }) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(
          document: documentNodeQueryGetPartnerDetails,
        ),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetPartnerDetails.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetPartnerDetails>
useQuery$GetPartnerDetails([Options$Query$GetPartnerDetails? options]) =>
    graphql_flutter.useQuery(options ?? Options$Query$GetPartnerDetails());
graphql.ObservableQuery<Query$GetPartnerDetails>
useWatchQuery$GetPartnerDetails([
  WatchOptions$Query$GetPartnerDetails? options,
]) => graphql_flutter.useWatchQuery(
  options ?? WatchOptions$Query$GetPartnerDetails(),
);

class Query$GetPartnerDetails$Widget
    extends graphql_flutter.Query<Query$GetPartnerDetails> {
  Query$GetPartnerDetails$Widget({
    widgets.Key? key,
    Options$Query$GetPartnerDetails? options,
    required graphql_flutter.QueryBuilder<Query$GetPartnerDetails> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetPartnerDetails(),
         builder: builder,
       );
}

class Query$GetPartnerDetails$getPartnerDetails {
  Query$GetPartnerDetails$getPartnerDetails({
    required this.id,
    this.availability,
    this.bloodGroup,
    this.emergencyNumber,
    this.operationAreaLGA,
    this.operationAreaRegion,
    this.operationAreaState,
    this.transportation,
    required this.createdAt,
    required this.updatedAt,
    this.$__typename = 'PartnerDetails',
  });

  factory Query$GetPartnerDetails$getPartnerDetails.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$availability = json['availability'];
    final l$bloodGroup = json['bloodGroup'];
    final l$emergencyNumber = json['emergencyNumber'];
    final l$operationAreaLGA = json['operationAreaLGA'];
    final l$operationAreaRegion = json['operationAreaRegion'];
    final l$operationAreaState = json['operationAreaState'];
    final l$transportation = json['transportation'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$GetPartnerDetails$getPartnerDetails(
      id: (l$id as String),
      availability: (l$availability as List<dynamic>?)
          ?.map(
            (e) =>
                Query$GetPartnerDetails$getPartnerDetails$availability.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      bloodGroup: l$bloodGroup == null
          ? null
          : fromJson$Enum$BloodGroup((l$bloodGroup as String)),
      emergencyNumber: (l$emergencyNumber as String?),
      operationAreaLGA: (l$operationAreaLGA as String?),
      operationAreaRegion: (l$operationAreaRegion as String?),
      operationAreaState: (l$operationAreaState as String?),
      transportation: l$transportation == null
          ? null
          : Query$GetPartnerDetails$getPartnerDetails$transportation.fromJson(
              (l$transportation as Map<String, dynamic>),
            ),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final List<Query$GetPartnerDetails$getPartnerDetails$availability>?
  availability;

  final Enum$BloodGroup? bloodGroup;

  final String? emergencyNumber;

  final String? operationAreaLGA;

  final String? operationAreaRegion;

  final String? operationAreaState;

  final Query$GetPartnerDetails$getPartnerDetails$transportation?
  transportation;

  final String createdAt;

  final String updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$availability = availability;
    _resultData['availability'] = l$availability
        ?.map((e) => e.toJson())
        .toList();
    final l$bloodGroup = bloodGroup;
    _resultData['bloodGroup'] = l$bloodGroup == null
        ? null
        : toJson$Enum$BloodGroup(l$bloodGroup);
    final l$emergencyNumber = emergencyNumber;
    _resultData['emergencyNumber'] = l$emergencyNumber;
    final l$operationAreaLGA = operationAreaLGA;
    _resultData['operationAreaLGA'] = l$operationAreaLGA;
    final l$operationAreaRegion = operationAreaRegion;
    _resultData['operationAreaRegion'] = l$operationAreaRegion;
    final l$operationAreaState = operationAreaState;
    _resultData['operationAreaState'] = l$operationAreaState;
    final l$transportation = transportation;
    _resultData['transportation'] = l$transportation?.toJson();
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
    final l$availability = availability;
    final l$bloodGroup = bloodGroup;
    final l$emergencyNumber = emergencyNumber;
    final l$operationAreaLGA = operationAreaLGA;
    final l$operationAreaRegion = operationAreaRegion;
    final l$operationAreaState = operationAreaState;
    final l$transportation = transportation;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$availability == null
          ? null
          : Object.hashAll(l$availability.map((v) => v)),
      l$bloodGroup,
      l$emergencyNumber,
      l$operationAreaLGA,
      l$operationAreaRegion,
      l$operationAreaState,
      l$transportation,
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
    if (other is! Query$GetPartnerDetails$getPartnerDetails ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$availability = availability;
    final lOther$availability = other.availability;
    if (l$availability != null && lOther$availability != null) {
      if (l$availability.length != lOther$availability.length) {
        return false;
      }
      for (int i = 0; i < l$availability.length; i++) {
        final l$availability$entry = l$availability[i];
        final lOther$availability$entry = lOther$availability[i];
        if (l$availability$entry != lOther$availability$entry) {
          return false;
        }
      }
    } else if (l$availability != lOther$availability) {
      return false;
    }
    final l$bloodGroup = bloodGroup;
    final lOther$bloodGroup = other.bloodGroup;
    if (l$bloodGroup != lOther$bloodGroup) {
      return false;
    }
    final l$emergencyNumber = emergencyNumber;
    final lOther$emergencyNumber = other.emergencyNumber;
    if (l$emergencyNumber != lOther$emergencyNumber) {
      return false;
    }
    final l$operationAreaLGA = operationAreaLGA;
    final lOther$operationAreaLGA = other.operationAreaLGA;
    if (l$operationAreaLGA != lOther$operationAreaLGA) {
      return false;
    }
    final l$operationAreaRegion = operationAreaRegion;
    final lOther$operationAreaRegion = other.operationAreaRegion;
    if (l$operationAreaRegion != lOther$operationAreaRegion) {
      return false;
    }
    final l$operationAreaState = operationAreaState;
    final lOther$operationAreaState = other.operationAreaState;
    if (l$operationAreaState != lOther$operationAreaState) {
      return false;
    }
    final l$transportation = transportation;
    final lOther$transportation = other.transportation;
    if (l$transportation != lOther$transportation) {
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

extension UtilityExtension$Query$GetPartnerDetails$getPartnerDetails
    on Query$GetPartnerDetails$getPartnerDetails {
  CopyWith$Query$GetPartnerDetails$getPartnerDetails<
    Query$GetPartnerDetails$getPartnerDetails
  >
  get copyWith =>
      CopyWith$Query$GetPartnerDetails$getPartnerDetails(this, (i) => i);
}

abstract class CopyWith$Query$GetPartnerDetails$getPartnerDetails<TRes> {
  factory CopyWith$Query$GetPartnerDetails$getPartnerDetails(
    Query$GetPartnerDetails$getPartnerDetails instance,
    TRes Function(Query$GetPartnerDetails$getPartnerDetails) then,
  ) = _CopyWithImpl$Query$GetPartnerDetails$getPartnerDetails;

  factory CopyWith$Query$GetPartnerDetails$getPartnerDetails.stub(TRes res) =
      _CopyWithStubImpl$Query$GetPartnerDetails$getPartnerDetails;

  TRes call({
    String? id,
    List<Query$GetPartnerDetails$getPartnerDetails$availability>? availability,
    Enum$BloodGroup? bloodGroup,
    String? emergencyNumber,
    String? operationAreaLGA,
    String? operationAreaRegion,
    String? operationAreaState,
    Query$GetPartnerDetails$getPartnerDetails$transportation? transportation,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  });
  TRes availability(
    Iterable<Query$GetPartnerDetails$getPartnerDetails$availability>? Function(
      Iterable<
        CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability<
          Query$GetPartnerDetails$getPartnerDetails$availability
        >
      >?,
    )
    _fn,
  );
  CopyWith$Query$GetPartnerDetails$getPartnerDetails$transportation<TRes>
  get transportation;
}

class _CopyWithImpl$Query$GetPartnerDetails$getPartnerDetails<TRes>
    implements CopyWith$Query$GetPartnerDetails$getPartnerDetails<TRes> {
  _CopyWithImpl$Query$GetPartnerDetails$getPartnerDetails(
    this._instance,
    this._then,
  );

  final Query$GetPartnerDetails$getPartnerDetails _instance;

  final TRes Function(Query$GetPartnerDetails$getPartnerDetails) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? availability = _undefined,
    Object? bloodGroup = _undefined,
    Object? emergencyNumber = _undefined,
    Object? operationAreaLGA = _undefined,
    Object? operationAreaRegion = _undefined,
    Object? operationAreaState = _undefined,
    Object? transportation = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetPartnerDetails$getPartnerDetails(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      availability: availability == _undefined
          ? _instance.availability
          : (availability
                as List<
                  Query$GetPartnerDetails$getPartnerDetails$availability
                >?),
      bloodGroup: bloodGroup == _undefined
          ? _instance.bloodGroup
          : (bloodGroup as Enum$BloodGroup?),
      emergencyNumber: emergencyNumber == _undefined
          ? _instance.emergencyNumber
          : (emergencyNumber as String?),
      operationAreaLGA: operationAreaLGA == _undefined
          ? _instance.operationAreaLGA
          : (operationAreaLGA as String?),
      operationAreaRegion: operationAreaRegion == _undefined
          ? _instance.operationAreaRegion
          : (operationAreaRegion as String?),
      operationAreaState: operationAreaState == _undefined
          ? _instance.operationAreaState
          : (operationAreaState as String?),
      transportation: transportation == _undefined
          ? _instance.transportation
          : (transportation
                as Query$GetPartnerDetails$getPartnerDetails$transportation?),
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

  TRes availability(
    Iterable<Query$GetPartnerDetails$getPartnerDetails$availability>? Function(
      Iterable<
        CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability<
          Query$GetPartnerDetails$getPartnerDetails$availability
        >
      >?,
    )
    _fn,
  ) => call(
    availability: _fn(
      _instance.availability?.map(
        (e) => CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability(
          e,
          (i) => i,
        ),
      ),
    )?.toList(),
  );

  CopyWith$Query$GetPartnerDetails$getPartnerDetails$transportation<TRes>
  get transportation {
    final local$transportation = _instance.transportation;
    return local$transportation == null
        ? CopyWith$Query$GetPartnerDetails$getPartnerDetails$transportation.stub(
            _then(_instance),
          )
        : CopyWith$Query$GetPartnerDetails$getPartnerDetails$transportation(
            local$transportation,
            (e) => call(transportation: e),
          );
  }
}

class _CopyWithStubImpl$Query$GetPartnerDetails$getPartnerDetails<TRes>
    implements CopyWith$Query$GetPartnerDetails$getPartnerDetails<TRes> {
  _CopyWithStubImpl$Query$GetPartnerDetails$getPartnerDetails(this._res);

  TRes _res;

  call({
    String? id,
    List<Query$GetPartnerDetails$getPartnerDetails$availability>? availability,
    Enum$BloodGroup? bloodGroup,
    String? emergencyNumber,
    String? operationAreaLGA,
    String? operationAreaRegion,
    String? operationAreaState,
    Query$GetPartnerDetails$getPartnerDetails$transportation? transportation,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  }) => _res;

  availability(_fn) => _res;

  CopyWith$Query$GetPartnerDetails$getPartnerDetails$transportation<TRes>
  get transportation =>
      CopyWith$Query$GetPartnerDetails$getPartnerDetails$transportation.stub(
        _res,
      );
}

class Query$GetPartnerDetails$getPartnerDetails$availability {
  Query$GetPartnerDetails$getPartnerDetails$availability({
    required this.day,
    required this.time,
    this.$__typename = 'Availability',
  });

  factory Query$GetPartnerDetails$getPartnerDetails$availability.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$day = json['day'];
    final l$time = json['time'];
    final l$$__typename = json['__typename'];
    return Query$GetPartnerDetails$getPartnerDetails$availability(
      day: (l$day as String),
      time: (l$time as List<dynamic>)
          .map(
            (e) =>
                Query$GetPartnerDetails$getPartnerDetails$availability$time.fromJson(
                  (e as Map<String, dynamic>),
                ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String day;

  final List<Query$GetPartnerDetails$getPartnerDetails$availability$time> time;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$day = day;
    _resultData['day'] = l$day;
    final l$time = time;
    _resultData['time'] = l$time.map((e) => e.toJson()).toList();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$day = day;
    final l$time = time;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$day,
      Object.hashAll(l$time.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetPartnerDetails$getPartnerDetails$availability ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$day = day;
    final lOther$day = other.day;
    if (l$day != lOther$day) {
      return false;
    }
    final l$time = time;
    final lOther$time = other.time;
    if (l$time.length != lOther$time.length) {
      return false;
    }
    for (int i = 0; i < l$time.length; i++) {
      final l$time$entry = l$time[i];
      final lOther$time$entry = lOther$time[i];
      if (l$time$entry != lOther$time$entry) {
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

extension UtilityExtension$Query$GetPartnerDetails$getPartnerDetails$availability
    on Query$GetPartnerDetails$getPartnerDetails$availability {
  CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability<
    Query$GetPartnerDetails$getPartnerDetails$availability
  >
  get copyWith =>
      CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability<
  TRes
> {
  factory CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability(
    Query$GetPartnerDetails$getPartnerDetails$availability instance,
    TRes Function(Query$GetPartnerDetails$getPartnerDetails$availability) then,
  ) = _CopyWithImpl$Query$GetPartnerDetails$getPartnerDetails$availability;

  factory CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetPartnerDetails$getPartnerDetails$availability;

  TRes call({
    String? day,
    List<Query$GetPartnerDetails$getPartnerDetails$availability$time>? time,
    String? $__typename,
  });
  TRes time(
    Iterable<Query$GetPartnerDetails$getPartnerDetails$availability$time>
    Function(
      Iterable<
        CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability$time<
          Query$GetPartnerDetails$getPartnerDetails$availability$time
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Query$GetPartnerDetails$getPartnerDetails$availability<TRes>
    implements
        CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability<TRes> {
  _CopyWithImpl$Query$GetPartnerDetails$getPartnerDetails$availability(
    this._instance,
    this._then,
  );

  final Query$GetPartnerDetails$getPartnerDetails$availability _instance;

  final TRes Function(Query$GetPartnerDetails$getPartnerDetails$availability)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? day = _undefined,
    Object? time = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetPartnerDetails$getPartnerDetails$availability(
      day: day == _undefined || day == null ? _instance.day : (day as String),
      time: time == _undefined || time == null
          ? _instance.time
          : (time
                as List<
                  Query$GetPartnerDetails$getPartnerDetails$availability$time
                >),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  TRes time(
    Iterable<Query$GetPartnerDetails$getPartnerDetails$availability$time>
    Function(
      Iterable<
        CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability$time<
          Query$GetPartnerDetails$getPartnerDetails$availability$time
        >
      >,
    )
    _fn,
  ) => call(
    time: _fn(
      _instance.time.map(
        (e) =>
            CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability$time(
              e,
              (i) => i,
            ),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Query$GetPartnerDetails$getPartnerDetails$availability<
  TRes
>
    implements
        CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability<TRes> {
  _CopyWithStubImpl$Query$GetPartnerDetails$getPartnerDetails$availability(
    this._res,
  );

  TRes _res;

  call({
    String? day,
    List<Query$GetPartnerDetails$getPartnerDetails$availability$time>? time,
    String? $__typename,
  }) => _res;

  time(_fn) => _res;
}

class Query$GetPartnerDetails$getPartnerDetails$availability$time {
  Query$GetPartnerDetails$getPartnerDetails$availability$time({
    required this.from,
    required this.to,
    this.$__typename = 'AvailabilityTime',
  });

  factory Query$GetPartnerDetails$getPartnerDetails$availability$time.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$from = json['from'];
    final l$to = json['to'];
    final l$$__typename = json['__typename'];
    return Query$GetPartnerDetails$getPartnerDetails$availability$time(
      from: (l$from as String),
      to: (l$to as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String from;

  final String to;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$from = from;
    _resultData['from'] = l$from;
    final l$to = to;
    _resultData['to'] = l$to;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$from = from;
    final l$to = to;
    final l$$__typename = $__typename;
    return Object.hashAll([l$from, l$to, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetPartnerDetails$getPartnerDetails$availability$time ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$from = from;
    final lOther$from = other.from;
    if (l$from != lOther$from) {
      return false;
    }
    final l$to = to;
    final lOther$to = other.to;
    if (l$to != lOther$to) {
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

extension UtilityExtension$Query$GetPartnerDetails$getPartnerDetails$availability$time
    on Query$GetPartnerDetails$getPartnerDetails$availability$time {
  CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability$time<
    Query$GetPartnerDetails$getPartnerDetails$availability$time
  >
  get copyWith =>
      CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability$time(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability$time<
  TRes
> {
  factory CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability$time(
    Query$GetPartnerDetails$getPartnerDetails$availability$time instance,
    TRes Function(Query$GetPartnerDetails$getPartnerDetails$availability$time)
    then,
  ) = _CopyWithImpl$Query$GetPartnerDetails$getPartnerDetails$availability$time;

  factory CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability$time.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetPartnerDetails$getPartnerDetails$availability$time;

  TRes call({String? from, String? to, String? $__typename});
}

class _CopyWithImpl$Query$GetPartnerDetails$getPartnerDetails$availability$time<
  TRes
>
    implements
        CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability$time<
          TRes
        > {
  _CopyWithImpl$Query$GetPartnerDetails$getPartnerDetails$availability$time(
    this._instance,
    this._then,
  );

  final Query$GetPartnerDetails$getPartnerDetails$availability$time _instance;

  final TRes Function(
    Query$GetPartnerDetails$getPartnerDetails$availability$time,
  )
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? from = _undefined,
    Object? to = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetPartnerDetails$getPartnerDetails$availability$time(
      from: from == _undefined || from == null
          ? _instance.from
          : (from as String),
      to: to == _undefined || to == null ? _instance.to : (to as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetPartnerDetails$getPartnerDetails$availability$time<
  TRes
>
    implements
        CopyWith$Query$GetPartnerDetails$getPartnerDetails$availability$time<
          TRes
        > {
  _CopyWithStubImpl$Query$GetPartnerDetails$getPartnerDetails$availability$time(
    this._res,
  );

  TRes _res;

  call({String? from, String? to, String? $__typename}) => _res;
}

class Query$GetPartnerDetails$getPartnerDetails$transportation {
  Query$GetPartnerDetails$getPartnerDetails$transportation({
    required this.color,
    required this.manufactureYear,
    required this.photoUrl,
    required this.registerationNumber,
    required this.type,
    required this.weightType,
    this.$__typename = 'Transportation',
  });

  factory Query$GetPartnerDetails$getPartnerDetails$transportation.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$color = json['color'];
    final l$manufactureYear = json['manufactureYear'];
    final l$photoUrl = json['photoUrl'];
    final l$registerationNumber = json['registerationNumber'];
    final l$type = json['type'];
    final l$weightType = json['weightType'];
    final l$$__typename = json['__typename'];
    return Query$GetPartnerDetails$getPartnerDetails$transportation(
      color: (l$color as String),
      manufactureYear: (l$manufactureYear as num).toDouble(),
      photoUrl: (l$photoUrl as List<dynamic>)
          .map((e) => (e as String))
          .toList(),
      registerationNumber: (l$registerationNumber as String),
      type: fromJson$Enum$VehicleType((l$type as String)),
      weightType: fromJson$Enum$WeightType((l$weightType as String)),
      $__typename: (l$$__typename as String),
    );
  }

  final String color;

  final double manufactureYear;

  final List<String> photoUrl;

  final String registerationNumber;

  final Enum$VehicleType type;

  final Enum$WeightType weightType;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$color = color;
    _resultData['color'] = l$color;
    final l$manufactureYear = manufactureYear;
    _resultData['manufactureYear'] = l$manufactureYear;
    final l$photoUrl = photoUrl;
    _resultData['photoUrl'] = l$photoUrl.map((e) => e).toList();
    final l$registerationNumber = registerationNumber;
    _resultData['registerationNumber'] = l$registerationNumber;
    final l$type = type;
    _resultData['type'] = toJson$Enum$VehicleType(l$type);
    final l$weightType = weightType;
    _resultData['weightType'] = toJson$Enum$WeightType(l$weightType);
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$color = color;
    final l$manufactureYear = manufactureYear;
    final l$photoUrl = photoUrl;
    final l$registerationNumber = registerationNumber;
    final l$type = type;
    final l$weightType = weightType;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$color,
      l$manufactureYear,
      Object.hashAll(l$photoUrl.map((v) => v)),
      l$registerationNumber,
      l$type,
      l$weightType,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetPartnerDetails$getPartnerDetails$transportation ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$color = color;
    final lOther$color = other.color;
    if (l$color != lOther$color) {
      return false;
    }
    final l$manufactureYear = manufactureYear;
    final lOther$manufactureYear = other.manufactureYear;
    if (l$manufactureYear != lOther$manufactureYear) {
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
    final l$registerationNumber = registerationNumber;
    final lOther$registerationNumber = other.registerationNumber;
    if (l$registerationNumber != lOther$registerationNumber) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    final l$weightType = weightType;
    final lOther$weightType = other.weightType;
    if (l$weightType != lOther$weightType) {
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

extension UtilityExtension$Query$GetPartnerDetails$getPartnerDetails$transportation
    on Query$GetPartnerDetails$getPartnerDetails$transportation {
  CopyWith$Query$GetPartnerDetails$getPartnerDetails$transportation<
    Query$GetPartnerDetails$getPartnerDetails$transportation
  >
  get copyWith =>
      CopyWith$Query$GetPartnerDetails$getPartnerDetails$transportation(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Query$GetPartnerDetails$getPartnerDetails$transportation<
  TRes
> {
  factory CopyWith$Query$GetPartnerDetails$getPartnerDetails$transportation(
    Query$GetPartnerDetails$getPartnerDetails$transportation instance,
    TRes Function(Query$GetPartnerDetails$getPartnerDetails$transportation)
    then,
  ) = _CopyWithImpl$Query$GetPartnerDetails$getPartnerDetails$transportation;

  factory CopyWith$Query$GetPartnerDetails$getPartnerDetails$transportation.stub(
    TRes res,
  ) = _CopyWithStubImpl$Query$GetPartnerDetails$getPartnerDetails$transportation;

  TRes call({
    String? color,
    double? manufactureYear,
    List<String>? photoUrl,
    String? registerationNumber,
    Enum$VehicleType? type,
    Enum$WeightType? weightType,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetPartnerDetails$getPartnerDetails$transportation<
  TRes
>
    implements
        CopyWith$Query$GetPartnerDetails$getPartnerDetails$transportation<
          TRes
        > {
  _CopyWithImpl$Query$GetPartnerDetails$getPartnerDetails$transportation(
    this._instance,
    this._then,
  );

  final Query$GetPartnerDetails$getPartnerDetails$transportation _instance;

  final TRes Function(Query$GetPartnerDetails$getPartnerDetails$transportation)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? color = _undefined,
    Object? manufactureYear = _undefined,
    Object? photoUrl = _undefined,
    Object? registerationNumber = _undefined,
    Object? type = _undefined,
    Object? weightType = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetPartnerDetails$getPartnerDetails$transportation(
      color: color == _undefined || color == null
          ? _instance.color
          : (color as String),
      manufactureYear: manufactureYear == _undefined || manufactureYear == null
          ? _instance.manufactureYear
          : (manufactureYear as double),
      photoUrl: photoUrl == _undefined || photoUrl == null
          ? _instance.photoUrl
          : (photoUrl as List<String>),
      registerationNumber:
          registerationNumber == _undefined || registerationNumber == null
          ? _instance.registerationNumber
          : (registerationNumber as String),
      type: type == _undefined || type == null
          ? _instance.type
          : (type as Enum$VehicleType),
      weightType: weightType == _undefined || weightType == null
          ? _instance.weightType
          : (weightType as Enum$WeightType),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Query$GetPartnerDetails$getPartnerDetails$transportation<
  TRes
>
    implements
        CopyWith$Query$GetPartnerDetails$getPartnerDetails$transportation<
          TRes
        > {
  _CopyWithStubImpl$Query$GetPartnerDetails$getPartnerDetails$transportation(
    this._res,
  );

  TRes _res;

  call({
    String? color,
    double? manufactureYear,
    List<String>? photoUrl,
    String? registerationNumber,
    Enum$VehicleType? type,
    Enum$WeightType? weightType,
    String? $__typename,
  }) => _res;
}
