import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Query$GetMe {
  Query$GetMe({required this.getMe, this.$__typename = 'Query'});

  factory Query$GetMe.fromJson(Map<String, dynamic> json) {
    final l$getMe = json['getMe'];
    final l$$__typename = json['__typename'];
    return Query$GetMe(
      getMe: Query$GetMe$getMe.fromJson((l$getMe as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Query$GetMe$getMe getMe;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$getMe = getMe;
    _resultData['getMe'] = l$getMe.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$getMe = getMe;
    final l$$__typename = $__typename;
    return Object.hashAll([l$getMe, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Query$GetMe || runtimeType != other.runtimeType) {
      return false;
    }
    final l$getMe = getMe;
    final lOther$getMe = other.getMe;
    if (l$getMe != lOther$getMe) {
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

extension UtilityExtension$Query$GetMe on Query$GetMe {
  CopyWith$Query$GetMe<Query$GetMe> get copyWith =>
      CopyWith$Query$GetMe(this, (i) => i);
}

abstract class CopyWith$Query$GetMe<TRes> {
  factory CopyWith$Query$GetMe(
    Query$GetMe instance,
    TRes Function(Query$GetMe) then,
  ) = _CopyWithImpl$Query$GetMe;

  factory CopyWith$Query$GetMe.stub(TRes res) = _CopyWithStubImpl$Query$GetMe;

  TRes call({Query$GetMe$getMe? getMe, String? $__typename});
  CopyWith$Query$GetMe$getMe<TRes> get getMe;
}

class _CopyWithImpl$Query$GetMe<TRes> implements CopyWith$Query$GetMe<TRes> {
  _CopyWithImpl$Query$GetMe(this._instance, this._then);

  final Query$GetMe _instance;

  final TRes Function(Query$GetMe) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? getMe = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Query$GetMe(
          getMe: getMe == _undefined || getMe == null
              ? _instance.getMe
              : (getMe as Query$GetMe$getMe),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Query$GetMe$getMe<TRes> get getMe {
    final local$getMe = _instance.getMe;
    return CopyWith$Query$GetMe$getMe(local$getMe, (e) => call(getMe: e));
  }
}

class _CopyWithStubImpl$Query$GetMe<TRes>
    implements CopyWith$Query$GetMe<TRes> {
  _CopyWithStubImpl$Query$GetMe(this._res);

  TRes _res;

  call({Query$GetMe$getMe? getMe, String? $__typename}) => _res;

  CopyWith$Query$GetMe$getMe<TRes> get getMe =>
      CopyWith$Query$GetMe$getMe.stub(_res);
}

const documentNodeQueryGetMe = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.query,
      name: NameNode(value: 'GetMe'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'getMe'),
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
                  name: NameNode(value: 'accountTypes'),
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
                  name: NameNode(value: 'isEmailVerified'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'isPhoneVerified'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'isActive'),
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
                  name: NameNode(value: 'roles'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'dateOfBirth'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'gender'),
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
Query$GetMe _parserFn$Query$GetMe(Map<String, dynamic> data) =>
    Query$GetMe.fromJson(data);
typedef OnQueryComplete$Query$GetMe =
    FutureOr<void> Function(Map<String, dynamic>?, Query$GetMe?);

class Options$Query$GetMe extends graphql.QueryOptions<Query$GetMe> {
  Options$Query$GetMe({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetMe? typedOptimisticResult,
    Duration? pollInterval,
    graphql.Context? context,
    OnQueryComplete$Query$GetMe? onComplete,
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
                 data == null ? null : _parserFn$Query$GetMe(data),
               ),
         onError: onError,
         document: documentNodeQueryGetMe,
         parserFn: _parserFn$Query$GetMe,
       );

  final OnQueryComplete$Query$GetMe? onCompleteWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onComplete == null
        ? super.properties
        : super.properties.where((property) => property != onComplete),
    onCompleteWithParsed,
  ];
}

class WatchOptions$Query$GetMe extends graphql.WatchQueryOptions<Query$GetMe> {
  WatchOptions$Query$GetMe({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Query$GetMe? typedOptimisticResult,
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
         document: documentNodeQueryGetMe,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Query$GetMe,
       );
}

class FetchMoreOptions$Query$GetMe extends graphql.FetchMoreOptions {
  FetchMoreOptions$Query$GetMe({required graphql.UpdateQuery updateQuery})
    : super(updateQuery: updateQuery, document: documentNodeQueryGetMe);
}

extension ClientExtension$Query$GetMe on graphql.GraphQLClient {
  Future<graphql.QueryResult<Query$GetMe>> query$GetMe([
    Options$Query$GetMe? options,
  ]) async => await this.query(options ?? Options$Query$GetMe());

  graphql.ObservableQuery<Query$GetMe> watchQuery$GetMe([
    WatchOptions$Query$GetMe? options,
  ]) => this.watchQuery(options ?? WatchOptions$Query$GetMe());

  void writeQuery$GetMe({required Query$GetMe data, bool broadcast = true}) =>
      this.writeQuery(
        graphql.Request(
          operation: graphql.Operation(document: documentNodeQueryGetMe),
        ),
        data: data.toJson(),
        broadcast: broadcast,
      );

  Query$GetMe? readQuery$GetMe({bool optimistic = true}) {
    final result = this.readQuery(
      graphql.Request(
        operation: graphql.Operation(document: documentNodeQueryGetMe),
      ),
      optimistic: optimistic,
    );
    return result == null ? null : Query$GetMe.fromJson(result);
  }
}

graphql_flutter.QueryHookResult<Query$GetMe> useQuery$GetMe([
  Options$Query$GetMe? options,
]) => graphql_flutter.useQuery(options ?? Options$Query$GetMe());
graphql.ObservableQuery<Query$GetMe> useWatchQuery$GetMe([
  WatchOptions$Query$GetMe? options,
]) => graphql_flutter.useWatchQuery(options ?? WatchOptions$Query$GetMe());

class Query$GetMe$Widget extends graphql_flutter.Query<Query$GetMe> {
  Query$GetMe$Widget({
    widgets.Key? key,
    Options$Query$GetMe? options,
    required graphql_flutter.QueryBuilder<Query$GetMe> builder,
  }) : super(
         key: key,
         options: options ?? Options$Query$GetMe(),
         builder: builder,
       );
}

class Query$GetMe$getMe {
  Query$GetMe$getMe({
    required this.id,
    required this.accountTypes,
    required this.email,
    required this.firstName,
    required this.isEmailVerified,
    required this.isPhoneVerified,
    required this.isActive,
    required this.lastName,
    this.phoneNumber,
    required this.roles,
    this.dateOfBirth,
    this.gender,
    required this.createdAt,
    required this.updatedAt,
    this.$__typename = 'User',
  });

  factory Query$GetMe$getMe.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$accountTypes = json['accountTypes'];
    final l$email = json['email'];
    final l$firstName = json['firstName'];
    final l$isEmailVerified = json['isEmailVerified'];
    final l$isPhoneVerified = json['isPhoneVerified'];
    final l$isActive = json['isActive'];
    final l$lastName = json['lastName'];
    final l$phoneNumber = json['phoneNumber'];
    final l$roles = json['roles'];
    final l$dateOfBirth = json['dateOfBirth'];
    final l$gender = json['gender'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$$__typename = json['__typename'];
    return Query$GetMe$getMe(
      id: (l$id as String),
      accountTypes: (l$accountTypes as List<dynamic>)
          .map((e) => fromJson$Enum$AccountType((e as String)))
          .toList(),
      email: (l$email as String),
      firstName: (l$firstName as String),
      isEmailVerified: (l$isEmailVerified as bool),
      isPhoneVerified: (l$isPhoneVerified as bool),
      isActive: (l$isActive as bool),
      lastName: (l$lastName as String),
      phoneNumber: (l$phoneNumber as String?),
      roles: (l$roles as List<dynamic>)
          .map((e) => fromJson$Enum$UserRoles((e as String)))
          .toList(),
      dateOfBirth: (l$dateOfBirth as String?),
      gender: l$gender == null
          ? null
          : fromJson$Enum$Gender((l$gender as String)),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final List<Enum$AccountType> accountTypes;

  final String email;

  final String firstName;

  final bool isEmailVerified;

  final bool isPhoneVerified;

  final bool isActive;

  final String lastName;

  final String? phoneNumber;

  final List<Enum$UserRoles> roles;

  final String? dateOfBirth;

  final Enum$Gender? gender;

  final String createdAt;

  final String updatedAt;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$id = id;
    _resultData['id'] = l$id;
    final l$accountTypes = accountTypes;
    _resultData['accountTypes'] = l$accountTypes
        .map((e) => toJson$Enum$AccountType(e))
        .toList();
    final l$email = email;
    _resultData['email'] = l$email;
    final l$firstName = firstName;
    _resultData['firstName'] = l$firstName;
    final l$isEmailVerified = isEmailVerified;
    _resultData['isEmailVerified'] = l$isEmailVerified;
    final l$isPhoneVerified = isPhoneVerified;
    _resultData['isPhoneVerified'] = l$isPhoneVerified;
    final l$isActive = isActive;
    _resultData['isActive'] = l$isActive;
    final l$lastName = lastName;
    _resultData['lastName'] = l$lastName;
    final l$phoneNumber = phoneNumber;
    _resultData['phoneNumber'] = l$phoneNumber;
    final l$roles = roles;
    _resultData['roles'] = l$roles
        .map((e) => toJson$Enum$UserRoles(e))
        .toList();
    final l$dateOfBirth = dateOfBirth;
    _resultData['dateOfBirth'] = l$dateOfBirth;
    final l$gender = gender;
    _resultData['gender'] = l$gender == null
        ? null
        : toJson$Enum$Gender(l$gender);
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
    final l$accountTypes = accountTypes;
    final l$email = email;
    final l$firstName = firstName;
    final l$isEmailVerified = isEmailVerified;
    final l$isPhoneVerified = isPhoneVerified;
    final l$isActive = isActive;
    final l$lastName = lastName;
    final l$phoneNumber = phoneNumber;
    final l$roles = roles;
    final l$dateOfBirth = dateOfBirth;
    final l$gender = gender;
    final l$createdAt = createdAt;
    final l$updatedAt = updatedAt;
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      Object.hashAll(l$accountTypes.map((v) => v)),
      l$email,
      l$firstName,
      l$isEmailVerified,
      l$isPhoneVerified,
      l$isActive,
      l$lastName,
      l$phoneNumber,
      Object.hashAll(l$roles.map((v) => v)),
      l$dateOfBirth,
      l$gender,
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
    if (other is! Query$GetMe$getMe || runtimeType != other.runtimeType) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$accountTypes = accountTypes;
    final lOther$accountTypes = other.accountTypes;
    if (l$accountTypes.length != lOther$accountTypes.length) {
      return false;
    }
    for (int i = 0; i < l$accountTypes.length; i++) {
      final l$accountTypes$entry = l$accountTypes[i];
      final lOther$accountTypes$entry = lOther$accountTypes[i];
      if (l$accountTypes$entry != lOther$accountTypes$entry) {
        return false;
      }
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
    final l$isEmailVerified = isEmailVerified;
    final lOther$isEmailVerified = other.isEmailVerified;
    if (l$isEmailVerified != lOther$isEmailVerified) {
      return false;
    }
    final l$isPhoneVerified = isPhoneVerified;
    final lOther$isPhoneVerified = other.isPhoneVerified;
    if (l$isPhoneVerified != lOther$isPhoneVerified) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (l$isActive != lOther$isActive) {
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
    final l$roles = roles;
    final lOther$roles = other.roles;
    if (l$roles.length != lOther$roles.length) {
      return false;
    }
    for (int i = 0; i < l$roles.length; i++) {
      final l$roles$entry = l$roles[i];
      final lOther$roles$entry = lOther$roles[i];
      if (l$roles$entry != lOther$roles$entry) {
        return false;
      }
    }
    final l$dateOfBirth = dateOfBirth;
    final lOther$dateOfBirth = other.dateOfBirth;
    if (l$dateOfBirth != lOther$dateOfBirth) {
      return false;
    }
    final l$gender = gender;
    final lOther$gender = other.gender;
    if (l$gender != lOther$gender) {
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

extension UtilityExtension$Query$GetMe$getMe on Query$GetMe$getMe {
  CopyWith$Query$GetMe$getMe<Query$GetMe$getMe> get copyWith =>
      CopyWith$Query$GetMe$getMe(this, (i) => i);
}

abstract class CopyWith$Query$GetMe$getMe<TRes> {
  factory CopyWith$Query$GetMe$getMe(
    Query$GetMe$getMe instance,
    TRes Function(Query$GetMe$getMe) then,
  ) = _CopyWithImpl$Query$GetMe$getMe;

  factory CopyWith$Query$GetMe$getMe.stub(TRes res) =
      _CopyWithStubImpl$Query$GetMe$getMe;

  TRes call({
    String? id,
    List<Enum$AccountType>? accountTypes,
    String? email,
    String? firstName,
    bool? isEmailVerified,
    bool? isPhoneVerified,
    bool? isActive,
    String? lastName,
    String? phoneNumber,
    List<Enum$UserRoles>? roles,
    String? dateOfBirth,
    Enum$Gender? gender,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  });
}

class _CopyWithImpl$Query$GetMe$getMe<TRes>
    implements CopyWith$Query$GetMe$getMe<TRes> {
  _CopyWithImpl$Query$GetMe$getMe(this._instance, this._then);

  final Query$GetMe$getMe _instance;

  final TRes Function(Query$GetMe$getMe) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? accountTypes = _undefined,
    Object? email = _undefined,
    Object? firstName = _undefined,
    Object? isEmailVerified = _undefined,
    Object? isPhoneVerified = _undefined,
    Object? isActive = _undefined,
    Object? lastName = _undefined,
    Object? phoneNumber = _undefined,
    Object? roles = _undefined,
    Object? dateOfBirth = _undefined,
    Object? gender = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Query$GetMe$getMe(
      id: id == _undefined || id == null ? _instance.id : (id as String),
      accountTypes: accountTypes == _undefined || accountTypes == null
          ? _instance.accountTypes
          : (accountTypes as List<Enum$AccountType>),
      email: email == _undefined || email == null
          ? _instance.email
          : (email as String),
      firstName: firstName == _undefined || firstName == null
          ? _instance.firstName
          : (firstName as String),
      isEmailVerified: isEmailVerified == _undefined || isEmailVerified == null
          ? _instance.isEmailVerified
          : (isEmailVerified as bool),
      isPhoneVerified: isPhoneVerified == _undefined || isPhoneVerified == null
          ? _instance.isPhoneVerified
          : (isPhoneVerified as bool),
      isActive: isActive == _undefined || isActive == null
          ? _instance.isActive
          : (isActive as bool),
      lastName: lastName == _undefined || lastName == null
          ? _instance.lastName
          : (lastName as String),
      phoneNumber: phoneNumber == _undefined
          ? _instance.phoneNumber
          : (phoneNumber as String?),
      roles: roles == _undefined || roles == null
          ? _instance.roles
          : (roles as List<Enum$UserRoles>),
      dateOfBirth: dateOfBirth == _undefined
          ? _instance.dateOfBirth
          : (dateOfBirth as String?),
      gender: gender == _undefined
          ? _instance.gender
          : (gender as Enum$Gender?),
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

class _CopyWithStubImpl$Query$GetMe$getMe<TRes>
    implements CopyWith$Query$GetMe$getMe<TRes> {
  _CopyWithStubImpl$Query$GetMe$getMe(this._res);

  TRes _res;

  call({
    String? id,
    List<Enum$AccountType>? accountTypes,
    String? email,
    String? firstName,
    bool? isEmailVerified,
    bool? isPhoneVerified,
    bool? isActive,
    String? lastName,
    String? phoneNumber,
    List<Enum$UserRoles>? roles,
    String? dateOfBirth,
    Enum$Gender? gender,
    String? createdAt,
    String? updatedAt,
    String? $__typename,
  }) => _res;
}
