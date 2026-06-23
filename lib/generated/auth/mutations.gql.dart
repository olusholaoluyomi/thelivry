import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$Login {
  factory Variables$Mutation$Login({required Input$LoginInput loginInput}) =>
      Variables$Mutation$Login._({r'loginInput': loginInput});

  Variables$Mutation$Login._(this._$data);

  factory Variables$Mutation$Login.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$loginInput = data['loginInput'];
    result$data['loginInput'] = Input$LoginInput.fromJson(
      (l$loginInput as Map<String, dynamic>),
    );
    return Variables$Mutation$Login._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$LoginInput get loginInput => (_$data['loginInput'] as Input$LoginInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$loginInput = loginInput;
    result$data['loginInput'] = l$loginInput.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$Login<Variables$Mutation$Login> get copyWith =>
      CopyWith$Variables$Mutation$Login(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$Login ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$loginInput = loginInput;
    final lOther$loginInput = other.loginInput;
    if (l$loginInput != lOther$loginInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$loginInput = loginInput;
    return Object.hashAll([l$loginInput]);
  }
}

abstract class CopyWith$Variables$Mutation$Login<TRes> {
  factory CopyWith$Variables$Mutation$Login(
    Variables$Mutation$Login instance,
    TRes Function(Variables$Mutation$Login) then,
  ) = _CopyWithImpl$Variables$Mutation$Login;

  factory CopyWith$Variables$Mutation$Login.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$Login;

  TRes call({Input$LoginInput? loginInput});
}

class _CopyWithImpl$Variables$Mutation$Login<TRes>
    implements CopyWith$Variables$Mutation$Login<TRes> {
  _CopyWithImpl$Variables$Mutation$Login(this._instance, this._then);

  final Variables$Mutation$Login _instance;

  final TRes Function(Variables$Mutation$Login) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? loginInput = _undefined}) => _then(
    Variables$Mutation$Login._({
      ..._instance._$data,
      if (loginInput != _undefined && loginInput != null)
        'loginInput': (loginInput as Input$LoginInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$Login<TRes>
    implements CopyWith$Variables$Mutation$Login<TRes> {
  _CopyWithStubImpl$Variables$Mutation$Login(this._res);

  TRes _res;

  call({Input$LoginInput? loginInput}) => _res;
}

class Mutation$Login {
  Mutation$Login({required this.login, this.$__typename = 'Mutation'});

  factory Mutation$Login.fromJson(Map<String, dynamic> json) {
    final l$login = json['login'];
    final l$$__typename = json['__typename'];
    return Mutation$Login(
      login: Mutation$Login$login.fromJson((l$login as Map<String, dynamic>)),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$Login$login login;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$login = login;
    _resultData['login'] = l$login.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$login = login;
    final l$$__typename = $__typename;
    return Object.hashAll([l$login, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$Login || runtimeType != other.runtimeType) {
      return false;
    }
    final l$login = login;
    final lOther$login = other.login;
    if (l$login != lOther$login) {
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

extension UtilityExtension$Mutation$Login on Mutation$Login {
  CopyWith$Mutation$Login<Mutation$Login> get copyWith =>
      CopyWith$Mutation$Login(this, (i) => i);
}

abstract class CopyWith$Mutation$Login<TRes> {
  factory CopyWith$Mutation$Login(
    Mutation$Login instance,
    TRes Function(Mutation$Login) then,
  ) = _CopyWithImpl$Mutation$Login;

  factory CopyWith$Mutation$Login.stub(TRes res) =
      _CopyWithStubImpl$Mutation$Login;

  TRes call({Mutation$Login$login? login, String? $__typename});
  CopyWith$Mutation$Login$login<TRes> get login;
}

class _CopyWithImpl$Mutation$Login<TRes>
    implements CopyWith$Mutation$Login<TRes> {
  _CopyWithImpl$Mutation$Login(this._instance, this._then);

  final Mutation$Login _instance;

  final TRes Function(Mutation$Login) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? login = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$Login(
          login: login == _undefined || login == null
              ? _instance.login
              : (login as Mutation$Login$login),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Mutation$Login$login<TRes> get login {
    final local$login = _instance.login;
    return CopyWith$Mutation$Login$login(local$login, (e) => call(login: e));
  }
}

class _CopyWithStubImpl$Mutation$Login<TRes>
    implements CopyWith$Mutation$Login<TRes> {
  _CopyWithStubImpl$Mutation$Login(this._res);

  TRes _res;

  call({Mutation$Login$login? login, String? $__typename}) => _res;

  CopyWith$Mutation$Login$login<TRes> get login =>
      CopyWith$Mutation$Login$login.stub(_res);
}

const documentNodeMutationLogin = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'Login'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'loginInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'LoginInput'),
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
            name: NameNode(value: 'login'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'loginInput'),
                value: VariableNode(name: NameNode(value: 'loginInput')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'roles'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'accessToken'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'refreshToken'),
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
Mutation$Login _parserFn$Mutation$Login(Map<String, dynamic> data) =>
    Mutation$Login.fromJson(data);
typedef OnMutationCompleted$Mutation$Login =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$Login?);

class Options$Mutation$Login extends graphql.MutationOptions<Mutation$Login> {
  Options$Mutation$Login({
    String? operationName,
    required Variables$Mutation$Login variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$Login? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$Login? onCompleted,
    graphql.OnMutationUpdate<Mutation$Login>? update,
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
                 data == null ? null : _parserFn$Mutation$Login(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationLogin,
         parserFn: _parserFn$Mutation$Login,
       );

  final OnMutationCompleted$Mutation$Login? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$Login
    extends graphql.WatchQueryOptions<Mutation$Login> {
  WatchOptions$Mutation$Login({
    String? operationName,
    required Variables$Mutation$Login variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$Login? typedOptimisticResult,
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
         document: documentNodeMutationLogin,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$Login,
       );
}

extension ClientExtension$Mutation$Login on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$Login>> mutate$Login(
    Options$Mutation$Login options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$Login> watchMutation$Login(
    WatchOptions$Mutation$Login options,
  ) => this.watchMutation(options);
}

class Mutation$Login$HookResult {
  Mutation$Login$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$Login runMutation;

  final graphql.QueryResult<Mutation$Login> result;
}

Mutation$Login$HookResult useMutation$Login([
  WidgetOptions$Mutation$Login? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$Login(),
  );
  return Mutation$Login$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$Login> useWatchMutation$Login(
  WatchOptions$Mutation$Login options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$Login
    extends graphql.MutationOptions<Mutation$Login> {
  WidgetOptions$Mutation$Login({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$Login? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$Login? onCompleted,
    graphql.OnMutationUpdate<Mutation$Login>? update,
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
                 data == null ? null : _parserFn$Mutation$Login(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationLogin,
         parserFn: _parserFn$Mutation$Login,
       );

  final OnMutationCompleted$Mutation$Login? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$Login =
    graphql.MultiSourceResult<Mutation$Login> Function(
      Variables$Mutation$Login, {
      Object? optimisticResult,
      Mutation$Login? typedOptimisticResult,
    });
typedef Builder$Mutation$Login =
    widgets.Widget Function(
      RunMutation$Mutation$Login,
      graphql.QueryResult<Mutation$Login>?,
    );

class Mutation$Login$Widget extends graphql_flutter.Mutation<Mutation$Login> {
  Mutation$Login$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$Login? options,
    required Builder$Mutation$Login builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$Login(),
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

class Mutation$Login$login {
  Mutation$Login$login({
    required this.roles,
    required this.accessToken,
    required this.refreshToken,
    this.$__typename = 'LoginOutput',
  });

  factory Mutation$Login$login.fromJson(Map<String, dynamic> json) {
    final l$roles = json['roles'];
    final l$accessToken = json['accessToken'];
    final l$refreshToken = json['refreshToken'];
    final l$$__typename = json['__typename'];
    return Mutation$Login$login(
      roles: (l$roles as List<dynamic>)
          .map((e) => fromJson$Enum$UserRoles((e as String)))
          .toList(),
      accessToken: (l$accessToken as String),
      refreshToken: (l$refreshToken as String),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Enum$UserRoles> roles;

  final String accessToken;

  final String refreshToken;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$roles = roles;
    _resultData['roles'] = l$roles
        .map((e) => toJson$Enum$UserRoles(e))
        .toList();
    final l$accessToken = accessToken;
    _resultData['accessToken'] = l$accessToken;
    final l$refreshToken = refreshToken;
    _resultData['refreshToken'] = l$refreshToken;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$roles = roles;
    final l$accessToken = accessToken;
    final l$refreshToken = refreshToken;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$roles.map((v) => v)),
      l$accessToken,
      l$refreshToken,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$Login$login || runtimeType != other.runtimeType) {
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
    final l$accessToken = accessToken;
    final lOther$accessToken = other.accessToken;
    if (l$accessToken != lOther$accessToken) {
      return false;
    }
    final l$refreshToken = refreshToken;
    final lOther$refreshToken = other.refreshToken;
    if (l$refreshToken != lOther$refreshToken) {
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

extension UtilityExtension$Mutation$Login$login on Mutation$Login$login {
  CopyWith$Mutation$Login$login<Mutation$Login$login> get copyWith =>
      CopyWith$Mutation$Login$login(this, (i) => i);
}

abstract class CopyWith$Mutation$Login$login<TRes> {
  factory CopyWith$Mutation$Login$login(
    Mutation$Login$login instance,
    TRes Function(Mutation$Login$login) then,
  ) = _CopyWithImpl$Mutation$Login$login;

  factory CopyWith$Mutation$Login$login.stub(TRes res) =
      _CopyWithStubImpl$Mutation$Login$login;

  TRes call({
    List<Enum$UserRoles>? roles,
    String? accessToken,
    String? refreshToken,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$Login$login<TRes>
    implements CopyWith$Mutation$Login$login<TRes> {
  _CopyWithImpl$Mutation$Login$login(this._instance, this._then);

  final Mutation$Login$login _instance;

  final TRes Function(Mutation$Login$login) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? roles = _undefined,
    Object? accessToken = _undefined,
    Object? refreshToken = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$Login$login(
      roles: roles == _undefined || roles == null
          ? _instance.roles
          : (roles as List<Enum$UserRoles>),
      accessToken: accessToken == _undefined || accessToken == null
          ? _instance.accessToken
          : (accessToken as String),
      refreshToken: refreshToken == _undefined || refreshToken == null
          ? _instance.refreshToken
          : (refreshToken as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$Login$login<TRes>
    implements CopyWith$Mutation$Login$login<TRes> {
  _CopyWithStubImpl$Mutation$Login$login(this._res);

  TRes _res;

  call({
    List<Enum$UserRoles>? roles,
    String? accessToken,
    String? refreshToken,
    String? $__typename,
  }) => _res;
}

class Variables$Mutation$GoogleAuth {
  factory Variables$Mutation$GoogleAuth({
    required Input$GoogleAuthInput googleAuthInput,
  }) => Variables$Mutation$GoogleAuth._({r'googleAuthInput': googleAuthInput});

  Variables$Mutation$GoogleAuth._(this._$data);

  factory Variables$Mutation$GoogleAuth.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$googleAuthInput = data['googleAuthInput'];
    result$data['googleAuthInput'] = Input$GoogleAuthInput.fromJson(
      (l$googleAuthInput as Map<String, dynamic>),
    );
    return Variables$Mutation$GoogleAuth._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$GoogleAuthInput get googleAuthInput =>
      (_$data['googleAuthInput'] as Input$GoogleAuthInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$googleAuthInput = googleAuthInput;
    result$data['googleAuthInput'] = l$googleAuthInput.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$GoogleAuth<Variables$Mutation$GoogleAuth>
  get copyWith => CopyWith$Variables$Mutation$GoogleAuth(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$GoogleAuth ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$googleAuthInput = googleAuthInput;
    final lOther$googleAuthInput = other.googleAuthInput;
    if (l$googleAuthInput != lOther$googleAuthInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$googleAuthInput = googleAuthInput;
    return Object.hashAll([l$googleAuthInput]);
  }
}

abstract class CopyWith$Variables$Mutation$GoogleAuth<TRes> {
  factory CopyWith$Variables$Mutation$GoogleAuth(
    Variables$Mutation$GoogleAuth instance,
    TRes Function(Variables$Mutation$GoogleAuth) then,
  ) = _CopyWithImpl$Variables$Mutation$GoogleAuth;

  factory CopyWith$Variables$Mutation$GoogleAuth.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$GoogleAuth;

  TRes call({Input$GoogleAuthInput? googleAuthInput});
}

class _CopyWithImpl$Variables$Mutation$GoogleAuth<TRes>
    implements CopyWith$Variables$Mutation$GoogleAuth<TRes> {
  _CopyWithImpl$Variables$Mutation$GoogleAuth(this._instance, this._then);

  final Variables$Mutation$GoogleAuth _instance;

  final TRes Function(Variables$Mutation$GoogleAuth) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? googleAuthInput = _undefined}) => _then(
    Variables$Mutation$GoogleAuth._({
      ..._instance._$data,
      if (googleAuthInput != _undefined && googleAuthInput != null)
        'googleAuthInput': (googleAuthInput as Input$GoogleAuthInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$GoogleAuth<TRes>
    implements CopyWith$Variables$Mutation$GoogleAuth<TRes> {
  _CopyWithStubImpl$Variables$Mutation$GoogleAuth(this._res);

  TRes _res;

  call({Input$GoogleAuthInput? googleAuthInput}) => _res;
}

class Mutation$GoogleAuth {
  Mutation$GoogleAuth({
    required this.googleAuth,
    this.$__typename = 'Mutation',
  });

  factory Mutation$GoogleAuth.fromJson(Map<String, dynamic> json) {
    final l$googleAuth = json['googleAuth'];
    final l$$__typename = json['__typename'];
    return Mutation$GoogleAuth(
      googleAuth: Mutation$GoogleAuth$googleAuth.fromJson(
        (l$googleAuth as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$GoogleAuth$googleAuth googleAuth;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$googleAuth = googleAuth;
    _resultData['googleAuth'] = l$googleAuth.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$googleAuth = googleAuth;
    final l$$__typename = $__typename;
    return Object.hashAll([l$googleAuth, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$GoogleAuth || runtimeType != other.runtimeType) {
      return false;
    }
    final l$googleAuth = googleAuth;
    final lOther$googleAuth = other.googleAuth;
    if (l$googleAuth != lOther$googleAuth) {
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

extension UtilityExtension$Mutation$GoogleAuth on Mutation$GoogleAuth {
  CopyWith$Mutation$GoogleAuth<Mutation$GoogleAuth> get copyWith =>
      CopyWith$Mutation$GoogleAuth(this, (i) => i);
}

abstract class CopyWith$Mutation$GoogleAuth<TRes> {
  factory CopyWith$Mutation$GoogleAuth(
    Mutation$GoogleAuth instance,
    TRes Function(Mutation$GoogleAuth) then,
  ) = _CopyWithImpl$Mutation$GoogleAuth;

  factory CopyWith$Mutation$GoogleAuth.stub(TRes res) =
      _CopyWithStubImpl$Mutation$GoogleAuth;

  TRes call({Mutation$GoogleAuth$googleAuth? googleAuth, String? $__typename});
  CopyWith$Mutation$GoogleAuth$googleAuth<TRes> get googleAuth;
}

class _CopyWithImpl$Mutation$GoogleAuth<TRes>
    implements CopyWith$Mutation$GoogleAuth<TRes> {
  _CopyWithImpl$Mutation$GoogleAuth(this._instance, this._then);

  final Mutation$GoogleAuth _instance;

  final TRes Function(Mutation$GoogleAuth) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? googleAuth = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$GoogleAuth(
      googleAuth: googleAuth == _undefined || googleAuth == null
          ? _instance.googleAuth
          : (googleAuth as Mutation$GoogleAuth$googleAuth),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$GoogleAuth$googleAuth<TRes> get googleAuth {
    final local$googleAuth = _instance.googleAuth;
    return CopyWith$Mutation$GoogleAuth$googleAuth(
      local$googleAuth,
      (e) => call(googleAuth: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$GoogleAuth<TRes>
    implements CopyWith$Mutation$GoogleAuth<TRes> {
  _CopyWithStubImpl$Mutation$GoogleAuth(this._res);

  TRes _res;

  call({Mutation$GoogleAuth$googleAuth? googleAuth, String? $__typename}) =>
      _res;

  CopyWith$Mutation$GoogleAuth$googleAuth<TRes> get googleAuth =>
      CopyWith$Mutation$GoogleAuth$googleAuth.stub(_res);
}

const documentNodeMutationGoogleAuth = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'GoogleAuth'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'googleAuthInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'GoogleAuthInput'),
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
            name: NameNode(value: 'googleAuth'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'googleAuthInput'),
                value: VariableNode(name: NameNode(value: 'googleAuthInput')),
              ),
            ],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'roles'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'accessToken'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'refreshToken'),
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
Mutation$GoogleAuth _parserFn$Mutation$GoogleAuth(Map<String, dynamic> data) =>
    Mutation$GoogleAuth.fromJson(data);
typedef OnMutationCompleted$Mutation$GoogleAuth =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$GoogleAuth?);

class Options$Mutation$GoogleAuth
    extends graphql.MutationOptions<Mutation$GoogleAuth> {
  Options$Mutation$GoogleAuth({
    String? operationName,
    required Variables$Mutation$GoogleAuth variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$GoogleAuth? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$GoogleAuth? onCompleted,
    graphql.OnMutationUpdate<Mutation$GoogleAuth>? update,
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
                 data == null ? null : _parserFn$Mutation$GoogleAuth(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationGoogleAuth,
         parserFn: _parserFn$Mutation$GoogleAuth,
       );

  final OnMutationCompleted$Mutation$GoogleAuth? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$GoogleAuth
    extends graphql.WatchQueryOptions<Mutation$GoogleAuth> {
  WatchOptions$Mutation$GoogleAuth({
    String? operationName,
    required Variables$Mutation$GoogleAuth variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$GoogleAuth? typedOptimisticResult,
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
         document: documentNodeMutationGoogleAuth,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$GoogleAuth,
       );
}

extension ClientExtension$Mutation$GoogleAuth on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$GoogleAuth>> mutate$GoogleAuth(
    Options$Mutation$GoogleAuth options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$GoogleAuth> watchMutation$GoogleAuth(
    WatchOptions$Mutation$GoogleAuth options,
  ) => this.watchMutation(options);
}

class Mutation$GoogleAuth$HookResult {
  Mutation$GoogleAuth$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$GoogleAuth runMutation;

  final graphql.QueryResult<Mutation$GoogleAuth> result;
}

Mutation$GoogleAuth$HookResult useMutation$GoogleAuth([
  WidgetOptions$Mutation$GoogleAuth? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$GoogleAuth(),
  );
  return Mutation$GoogleAuth$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$GoogleAuth> useWatchMutation$GoogleAuth(
  WatchOptions$Mutation$GoogleAuth options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$GoogleAuth
    extends graphql.MutationOptions<Mutation$GoogleAuth> {
  WidgetOptions$Mutation$GoogleAuth({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$GoogleAuth? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$GoogleAuth? onCompleted,
    graphql.OnMutationUpdate<Mutation$GoogleAuth>? update,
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
                 data == null ? null : _parserFn$Mutation$GoogleAuth(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationGoogleAuth,
         parserFn: _parserFn$Mutation$GoogleAuth,
       );

  final OnMutationCompleted$Mutation$GoogleAuth? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$GoogleAuth =
    graphql.MultiSourceResult<Mutation$GoogleAuth> Function(
      Variables$Mutation$GoogleAuth, {
      Object? optimisticResult,
      Mutation$GoogleAuth? typedOptimisticResult,
    });
typedef Builder$Mutation$GoogleAuth =
    widgets.Widget Function(
      RunMutation$Mutation$GoogleAuth,
      graphql.QueryResult<Mutation$GoogleAuth>?,
    );

class Mutation$GoogleAuth$Widget
    extends graphql_flutter.Mutation<Mutation$GoogleAuth> {
  Mutation$GoogleAuth$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$GoogleAuth? options,
    required Builder$Mutation$GoogleAuth builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$GoogleAuth(),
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

class Mutation$GoogleAuth$googleAuth {
  Mutation$GoogleAuth$googleAuth({
    required this.roles,
    required this.accessToken,
    required this.refreshToken,
    this.$__typename = 'LoginOutput',
  });

  factory Mutation$GoogleAuth$googleAuth.fromJson(Map<String, dynamic> json) {
    final l$roles = json['roles'];
    final l$accessToken = json['accessToken'];
    final l$refreshToken = json['refreshToken'];
    final l$$__typename = json['__typename'];
    return Mutation$GoogleAuth$googleAuth(
      roles: (l$roles as List<dynamic>)
          .map((e) => fromJson$Enum$UserRoles((e as String)))
          .toList(),
      accessToken: (l$accessToken as String),
      refreshToken: (l$refreshToken as String),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Enum$UserRoles> roles;

  final String accessToken;

  final String refreshToken;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$roles = roles;
    _resultData['roles'] = l$roles
        .map((e) => toJson$Enum$UserRoles(e))
        .toList();
    final l$accessToken = accessToken;
    _resultData['accessToken'] = l$accessToken;
    final l$refreshToken = refreshToken;
    _resultData['refreshToken'] = l$refreshToken;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$roles = roles;
    final l$accessToken = accessToken;
    final l$refreshToken = refreshToken;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$roles.map((v) => v)),
      l$accessToken,
      l$refreshToken,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$GoogleAuth$googleAuth ||
        runtimeType != other.runtimeType) {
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
    final l$accessToken = accessToken;
    final lOther$accessToken = other.accessToken;
    if (l$accessToken != lOther$accessToken) {
      return false;
    }
    final l$refreshToken = refreshToken;
    final lOther$refreshToken = other.refreshToken;
    if (l$refreshToken != lOther$refreshToken) {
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

extension UtilityExtension$Mutation$GoogleAuth$googleAuth
    on Mutation$GoogleAuth$googleAuth {
  CopyWith$Mutation$GoogleAuth$googleAuth<Mutation$GoogleAuth$googleAuth>
  get copyWith => CopyWith$Mutation$GoogleAuth$googleAuth(this, (i) => i);
}

abstract class CopyWith$Mutation$GoogleAuth$googleAuth<TRes> {
  factory CopyWith$Mutation$GoogleAuth$googleAuth(
    Mutation$GoogleAuth$googleAuth instance,
    TRes Function(Mutation$GoogleAuth$googleAuth) then,
  ) = _CopyWithImpl$Mutation$GoogleAuth$googleAuth;

  factory CopyWith$Mutation$GoogleAuth$googleAuth.stub(TRes res) =
      _CopyWithStubImpl$Mutation$GoogleAuth$googleAuth;

  TRes call({
    List<Enum$UserRoles>? roles,
    String? accessToken,
    String? refreshToken,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$GoogleAuth$googleAuth<TRes>
    implements CopyWith$Mutation$GoogleAuth$googleAuth<TRes> {
  _CopyWithImpl$Mutation$GoogleAuth$googleAuth(this._instance, this._then);

  final Mutation$GoogleAuth$googleAuth _instance;

  final TRes Function(Mutation$GoogleAuth$googleAuth) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? roles = _undefined,
    Object? accessToken = _undefined,
    Object? refreshToken = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$GoogleAuth$googleAuth(
      roles: roles == _undefined || roles == null
          ? _instance.roles
          : (roles as List<Enum$UserRoles>),
      accessToken: accessToken == _undefined || accessToken == null
          ? _instance.accessToken
          : (accessToken as String),
      refreshToken: refreshToken == _undefined || refreshToken == null
          ? _instance.refreshToken
          : (refreshToken as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$GoogleAuth$googleAuth<TRes>
    implements CopyWith$Mutation$GoogleAuth$googleAuth<TRes> {
  _CopyWithStubImpl$Mutation$GoogleAuth$googleAuth(this._res);

  TRes _res;

  call({
    List<Enum$UserRoles>? roles,
    String? accessToken,
    String? refreshToken,
    String? $__typename,
  }) => _res;
}

class Mutation$RefreshTokens {
  Mutation$RefreshTokens({
    required this.refreshTokens,
    this.$__typename = 'Mutation',
  });

  factory Mutation$RefreshTokens.fromJson(Map<String, dynamic> json) {
    final l$refreshTokens = json['refreshTokens'];
    final l$$__typename = json['__typename'];
    return Mutation$RefreshTokens(
      refreshTokens: Mutation$RefreshTokens$refreshTokens.fromJson(
        (l$refreshTokens as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$RefreshTokens$refreshTokens refreshTokens;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$refreshTokens = refreshTokens;
    _resultData['refreshTokens'] = l$refreshTokens.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$refreshTokens = refreshTokens;
    final l$$__typename = $__typename;
    return Object.hashAll([l$refreshTokens, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RefreshTokens || runtimeType != other.runtimeType) {
      return false;
    }
    final l$refreshTokens = refreshTokens;
    final lOther$refreshTokens = other.refreshTokens;
    if (l$refreshTokens != lOther$refreshTokens) {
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

extension UtilityExtension$Mutation$RefreshTokens on Mutation$RefreshTokens {
  CopyWith$Mutation$RefreshTokens<Mutation$RefreshTokens> get copyWith =>
      CopyWith$Mutation$RefreshTokens(this, (i) => i);
}

abstract class CopyWith$Mutation$RefreshTokens<TRes> {
  factory CopyWith$Mutation$RefreshTokens(
    Mutation$RefreshTokens instance,
    TRes Function(Mutation$RefreshTokens) then,
  ) = _CopyWithImpl$Mutation$RefreshTokens;

  factory CopyWith$Mutation$RefreshTokens.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RefreshTokens;

  TRes call({
    Mutation$RefreshTokens$refreshTokens? refreshTokens,
    String? $__typename,
  });
  CopyWith$Mutation$RefreshTokens$refreshTokens<TRes> get refreshTokens;
}

class _CopyWithImpl$Mutation$RefreshTokens<TRes>
    implements CopyWith$Mutation$RefreshTokens<TRes> {
  _CopyWithImpl$Mutation$RefreshTokens(this._instance, this._then);

  final Mutation$RefreshTokens _instance;

  final TRes Function(Mutation$RefreshTokens) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? refreshTokens = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RefreshTokens(
      refreshTokens: refreshTokens == _undefined || refreshTokens == null
          ? _instance.refreshTokens
          : (refreshTokens as Mutation$RefreshTokens$refreshTokens),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$RefreshTokens$refreshTokens<TRes> get refreshTokens {
    final local$refreshTokens = _instance.refreshTokens;
    return CopyWith$Mutation$RefreshTokens$refreshTokens(
      local$refreshTokens,
      (e) => call(refreshTokens: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$RefreshTokens<TRes>
    implements CopyWith$Mutation$RefreshTokens<TRes> {
  _CopyWithStubImpl$Mutation$RefreshTokens(this._res);

  TRes _res;

  call({
    Mutation$RefreshTokens$refreshTokens? refreshTokens,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$RefreshTokens$refreshTokens<TRes> get refreshTokens =>
      CopyWith$Mutation$RefreshTokens$refreshTokens.stub(_res);
}

const documentNodeMutationRefreshTokens = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'RefreshTokens'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'refreshTokens'),
            alias: null,
            arguments: [],
            directives: [],
            selectionSet: SelectionSetNode(
              selections: [
                FieldNode(
                  name: NameNode(value: 'roles'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'accessToken'),
                  alias: null,
                  arguments: [],
                  directives: [],
                  selectionSet: null,
                ),
                FieldNode(
                  name: NameNode(value: 'refreshToken'),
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
Mutation$RefreshTokens _parserFn$Mutation$RefreshTokens(
  Map<String, dynamic> data,
) => Mutation$RefreshTokens.fromJson(data);
typedef OnMutationCompleted$Mutation$RefreshTokens =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$RefreshTokens?);

class Options$Mutation$RefreshTokens
    extends graphql.MutationOptions<Mutation$RefreshTokens> {
  Options$Mutation$RefreshTokens({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RefreshTokens? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$RefreshTokens? onCompleted,
    graphql.OnMutationUpdate<Mutation$RefreshTokens>? update,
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
                 data == null ? null : _parserFn$Mutation$RefreshTokens(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationRefreshTokens,
         parserFn: _parserFn$Mutation$RefreshTokens,
       );

  final OnMutationCompleted$Mutation$RefreshTokens? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$RefreshTokens
    extends graphql.WatchQueryOptions<Mutation$RefreshTokens> {
  WatchOptions$Mutation$RefreshTokens({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RefreshTokens? typedOptimisticResult,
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
         document: documentNodeMutationRefreshTokens,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$RefreshTokens,
       );
}

extension ClientExtension$Mutation$RefreshTokens on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$RefreshTokens>> mutate$RefreshTokens([
    Options$Mutation$RefreshTokens? options,
  ]) async => await this.mutate(options ?? Options$Mutation$RefreshTokens());

  graphql.ObservableQuery<Mutation$RefreshTokens> watchMutation$RefreshTokens([
    WatchOptions$Mutation$RefreshTokens? options,
  ]) => this.watchMutation(options ?? WatchOptions$Mutation$RefreshTokens());
}

class Mutation$RefreshTokens$HookResult {
  Mutation$RefreshTokens$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$RefreshTokens runMutation;

  final graphql.QueryResult<Mutation$RefreshTokens> result;
}

Mutation$RefreshTokens$HookResult useMutation$RefreshTokens([
  WidgetOptions$Mutation$RefreshTokens? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$RefreshTokens(),
  );
  return Mutation$RefreshTokens$HookResult(
    ({optimisticResult, typedOptimisticResult}) => result.runMutation(
      const {},
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$RefreshTokens> useWatchMutation$RefreshTokens([
  WatchOptions$Mutation$RefreshTokens? options,
]) => graphql_flutter.useWatchMutation(
  options ?? WatchOptions$Mutation$RefreshTokens(),
);

class WidgetOptions$Mutation$RefreshTokens
    extends graphql.MutationOptions<Mutation$RefreshTokens> {
  WidgetOptions$Mutation$RefreshTokens({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$RefreshTokens? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$RefreshTokens? onCompleted,
    graphql.OnMutationUpdate<Mutation$RefreshTokens>? update,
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
                 data == null ? null : _parserFn$Mutation$RefreshTokens(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationRefreshTokens,
         parserFn: _parserFn$Mutation$RefreshTokens,
       );

  final OnMutationCompleted$Mutation$RefreshTokens? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$RefreshTokens =
    graphql.MultiSourceResult<Mutation$RefreshTokens> Function({
      Object? optimisticResult,
      Mutation$RefreshTokens? typedOptimisticResult,
    });
typedef Builder$Mutation$RefreshTokens =
    widgets.Widget Function(
      RunMutation$Mutation$RefreshTokens,
      graphql.QueryResult<Mutation$RefreshTokens>?,
    );

class Mutation$RefreshTokens$Widget
    extends graphql_flutter.Mutation<Mutation$RefreshTokens> {
  Mutation$RefreshTokens$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$RefreshTokens? options,
    required Builder$Mutation$RefreshTokens builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$RefreshTokens(),
         builder: (run, result) => builder(
           ({optimisticResult, typedOptimisticResult}) => run(
             const {},
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}

class Mutation$RefreshTokens$refreshTokens {
  Mutation$RefreshTokens$refreshTokens({
    required this.roles,
    required this.accessToken,
    required this.refreshToken,
    this.$__typename = 'LoginOutput',
  });

  factory Mutation$RefreshTokens$refreshTokens.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$roles = json['roles'];
    final l$accessToken = json['accessToken'];
    final l$refreshToken = json['refreshToken'];
    final l$$__typename = json['__typename'];
    return Mutation$RefreshTokens$refreshTokens(
      roles: (l$roles as List<dynamic>)
          .map((e) => fromJson$Enum$UserRoles((e as String)))
          .toList(),
      accessToken: (l$accessToken as String),
      refreshToken: (l$refreshToken as String),
      $__typename: (l$$__typename as String),
    );
  }

  final List<Enum$UserRoles> roles;

  final String accessToken;

  final String refreshToken;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$roles = roles;
    _resultData['roles'] = l$roles
        .map((e) => toJson$Enum$UserRoles(e))
        .toList();
    final l$accessToken = accessToken;
    _resultData['accessToken'] = l$accessToken;
    final l$refreshToken = refreshToken;
    _resultData['refreshToken'] = l$refreshToken;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$roles = roles;
    final l$accessToken = accessToken;
    final l$refreshToken = refreshToken;
    final l$$__typename = $__typename;
    return Object.hashAll([
      Object.hashAll(l$roles.map((v) => v)),
      l$accessToken,
      l$refreshToken,
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$RefreshTokens$refreshTokens ||
        runtimeType != other.runtimeType) {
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
    final l$accessToken = accessToken;
    final lOther$accessToken = other.accessToken;
    if (l$accessToken != lOther$accessToken) {
      return false;
    }
    final l$refreshToken = refreshToken;
    final lOther$refreshToken = other.refreshToken;
    if (l$refreshToken != lOther$refreshToken) {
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

extension UtilityExtension$Mutation$RefreshTokens$refreshTokens
    on Mutation$RefreshTokens$refreshTokens {
  CopyWith$Mutation$RefreshTokens$refreshTokens<
    Mutation$RefreshTokens$refreshTokens
  >
  get copyWith => CopyWith$Mutation$RefreshTokens$refreshTokens(this, (i) => i);
}

abstract class CopyWith$Mutation$RefreshTokens$refreshTokens<TRes> {
  factory CopyWith$Mutation$RefreshTokens$refreshTokens(
    Mutation$RefreshTokens$refreshTokens instance,
    TRes Function(Mutation$RefreshTokens$refreshTokens) then,
  ) = _CopyWithImpl$Mutation$RefreshTokens$refreshTokens;

  factory CopyWith$Mutation$RefreshTokens$refreshTokens.stub(TRes res) =
      _CopyWithStubImpl$Mutation$RefreshTokens$refreshTokens;

  TRes call({
    List<Enum$UserRoles>? roles,
    String? accessToken,
    String? refreshToken,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$RefreshTokens$refreshTokens<TRes>
    implements CopyWith$Mutation$RefreshTokens$refreshTokens<TRes> {
  _CopyWithImpl$Mutation$RefreshTokens$refreshTokens(
    this._instance,
    this._then,
  );

  final Mutation$RefreshTokens$refreshTokens _instance;

  final TRes Function(Mutation$RefreshTokens$refreshTokens) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? roles = _undefined,
    Object? accessToken = _undefined,
    Object? refreshToken = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$RefreshTokens$refreshTokens(
      roles: roles == _undefined || roles == null
          ? _instance.roles
          : (roles as List<Enum$UserRoles>),
      accessToken: accessToken == _undefined || accessToken == null
          ? _instance.accessToken
          : (accessToken as String),
      refreshToken: refreshToken == _undefined || refreshToken == null
          ? _instance.refreshToken
          : (refreshToken as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$RefreshTokens$refreshTokens<TRes>
    implements CopyWith$Mutation$RefreshTokens$refreshTokens<TRes> {
  _CopyWithStubImpl$Mutation$RefreshTokens$refreshTokens(this._res);

  TRes _res;

  call({
    List<Enum$UserRoles>? roles,
    String? accessToken,
    String? refreshToken,
    String? $__typename,
  }) => _res;
}

class Variables$Mutation$Register {
  factory Variables$Mutation$Register({
    required Input$RegisterInput registerInput,
  }) => Variables$Mutation$Register._({r'registerInput': registerInput});

  Variables$Mutation$Register._(this._$data);

  factory Variables$Mutation$Register.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$registerInput = data['registerInput'];
    result$data['registerInput'] = Input$RegisterInput.fromJson(
      (l$registerInput as Map<String, dynamic>),
    );
    return Variables$Mutation$Register._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$RegisterInput get registerInput =>
      (_$data['registerInput'] as Input$RegisterInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$registerInput = registerInput;
    result$data['registerInput'] = l$registerInput.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$Register<Variables$Mutation$Register>
  get copyWith => CopyWith$Variables$Mutation$Register(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$Register ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$registerInput = registerInput;
    final lOther$registerInput = other.registerInput;
    if (l$registerInput != lOther$registerInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$registerInput = registerInput;
    return Object.hashAll([l$registerInput]);
  }
}

abstract class CopyWith$Variables$Mutation$Register<TRes> {
  factory CopyWith$Variables$Mutation$Register(
    Variables$Mutation$Register instance,
    TRes Function(Variables$Mutation$Register) then,
  ) = _CopyWithImpl$Variables$Mutation$Register;

  factory CopyWith$Variables$Mutation$Register.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$Register;

  TRes call({Input$RegisterInput? registerInput});
}

class _CopyWithImpl$Variables$Mutation$Register<TRes>
    implements CopyWith$Variables$Mutation$Register<TRes> {
  _CopyWithImpl$Variables$Mutation$Register(this._instance, this._then);

  final Variables$Mutation$Register _instance;

  final TRes Function(Variables$Mutation$Register) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? registerInput = _undefined}) => _then(
    Variables$Mutation$Register._({
      ..._instance._$data,
      if (registerInput != _undefined && registerInput != null)
        'registerInput': (registerInput as Input$RegisterInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$Register<TRes>
    implements CopyWith$Variables$Mutation$Register<TRes> {
  _CopyWithStubImpl$Variables$Mutation$Register(this._res);

  TRes _res;

  call({Input$RegisterInput? registerInput}) => _res;
}

class Mutation$Register {
  Mutation$Register({required this.register, this.$__typename = 'Mutation'});

  factory Mutation$Register.fromJson(Map<String, dynamic> json) {
    final l$register = json['register'];
    final l$$__typename = json['__typename'];
    return Mutation$Register(
      register: Mutation$Register$register.fromJson(
        (l$register as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$Register$register register;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$register = register;
    _resultData['register'] = l$register.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$register = register;
    final l$$__typename = $__typename;
    return Object.hashAll([l$register, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$Register || runtimeType != other.runtimeType) {
      return false;
    }
    final l$register = register;
    final lOther$register = other.register;
    if (l$register != lOther$register) {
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

extension UtilityExtension$Mutation$Register on Mutation$Register {
  CopyWith$Mutation$Register<Mutation$Register> get copyWith =>
      CopyWith$Mutation$Register(this, (i) => i);
}

abstract class CopyWith$Mutation$Register<TRes> {
  factory CopyWith$Mutation$Register(
    Mutation$Register instance,
    TRes Function(Mutation$Register) then,
  ) = _CopyWithImpl$Mutation$Register;

  factory CopyWith$Mutation$Register.stub(TRes res) =
      _CopyWithStubImpl$Mutation$Register;

  TRes call({Mutation$Register$register? register, String? $__typename});
  CopyWith$Mutation$Register$register<TRes> get register;
}

class _CopyWithImpl$Mutation$Register<TRes>
    implements CopyWith$Mutation$Register<TRes> {
  _CopyWithImpl$Mutation$Register(this._instance, this._then);

  final Mutation$Register _instance;

  final TRes Function(Mutation$Register) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? register = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$Register(
      register: register == _undefined || register == null
          ? _instance.register
          : (register as Mutation$Register$register),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$Register$register<TRes> get register {
    final local$register = _instance.register;
    return CopyWith$Mutation$Register$register(
      local$register,
      (e) => call(register: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$Register<TRes>
    implements CopyWith$Mutation$Register<TRes> {
  _CopyWithStubImpl$Mutation$Register(this._res);

  TRes _res;

  call({Mutation$Register$register? register, String? $__typename}) => _res;

  CopyWith$Mutation$Register$register<TRes> get register =>
      CopyWith$Mutation$Register$register.stub(_res);
}

const documentNodeMutationRegister = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'Register'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'registerInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'RegisterInput'),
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
            name: NameNode(value: 'register'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'registerInput'),
                value: VariableNode(name: NameNode(value: 'registerInput')),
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
Mutation$Register _parserFn$Mutation$Register(Map<String, dynamic> data) =>
    Mutation$Register.fromJson(data);
typedef OnMutationCompleted$Mutation$Register =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$Register?);

class Options$Mutation$Register
    extends graphql.MutationOptions<Mutation$Register> {
  Options$Mutation$Register({
    String? operationName,
    required Variables$Mutation$Register variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$Register? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$Register? onCompleted,
    graphql.OnMutationUpdate<Mutation$Register>? update,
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
                 data == null ? null : _parserFn$Mutation$Register(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationRegister,
         parserFn: _parserFn$Mutation$Register,
       );

  final OnMutationCompleted$Mutation$Register? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$Register
    extends graphql.WatchQueryOptions<Mutation$Register> {
  WatchOptions$Mutation$Register({
    String? operationName,
    required Variables$Mutation$Register variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$Register? typedOptimisticResult,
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
         document: documentNodeMutationRegister,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$Register,
       );
}

extension ClientExtension$Mutation$Register on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$Register>> mutate$Register(
    Options$Mutation$Register options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$Register> watchMutation$Register(
    WatchOptions$Mutation$Register options,
  ) => this.watchMutation(options);
}

class Mutation$Register$HookResult {
  Mutation$Register$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$Register runMutation;

  final graphql.QueryResult<Mutation$Register> result;
}

Mutation$Register$HookResult useMutation$Register([
  WidgetOptions$Mutation$Register? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$Register(),
  );
  return Mutation$Register$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$Register> useWatchMutation$Register(
  WatchOptions$Mutation$Register options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$Register
    extends graphql.MutationOptions<Mutation$Register> {
  WidgetOptions$Mutation$Register({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$Register? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$Register? onCompleted,
    graphql.OnMutationUpdate<Mutation$Register>? update,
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
                 data == null ? null : _parserFn$Mutation$Register(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationRegister,
         parserFn: _parserFn$Mutation$Register,
       );

  final OnMutationCompleted$Mutation$Register? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$Register =
    graphql.MultiSourceResult<Mutation$Register> Function(
      Variables$Mutation$Register, {
      Object? optimisticResult,
      Mutation$Register? typedOptimisticResult,
    });
typedef Builder$Mutation$Register =
    widgets.Widget Function(
      RunMutation$Mutation$Register,
      graphql.QueryResult<Mutation$Register>?,
    );

class Mutation$Register$Widget
    extends graphql_flutter.Mutation<Mutation$Register> {
  Mutation$Register$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$Register? options,
    required Builder$Mutation$Register builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$Register(),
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

class Mutation$Register$register {
  Mutation$Register$register({required this.id, this.$__typename = 'User'});

  factory Mutation$Register$register.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$Register$register(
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
    if (other is! Mutation$Register$register ||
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

extension UtilityExtension$Mutation$Register$register
    on Mutation$Register$register {
  CopyWith$Mutation$Register$register<Mutation$Register$register>
  get copyWith => CopyWith$Mutation$Register$register(this, (i) => i);
}

abstract class CopyWith$Mutation$Register$register<TRes> {
  factory CopyWith$Mutation$Register$register(
    Mutation$Register$register instance,
    TRes Function(Mutation$Register$register) then,
  ) = _CopyWithImpl$Mutation$Register$register;

  factory CopyWith$Mutation$Register$register.stub(TRes res) =
      _CopyWithStubImpl$Mutation$Register$register;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$Register$register<TRes>
    implements CopyWith$Mutation$Register$register<TRes> {
  _CopyWithImpl$Mutation$Register$register(this._instance, this._then);

  final Mutation$Register$register _instance;

  final TRes Function(Mutation$Register$register) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$Register$register(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$Register$register<TRes>
    implements CopyWith$Mutation$Register$register<TRes> {
  _CopyWithStubImpl$Mutation$Register$register(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$SendOtp {
  factory Variables$Mutation$SendOtp({
    required Input$SendOtpInput sendOtpInput,
  }) => Variables$Mutation$SendOtp._({r'sendOtpInput': sendOtpInput});

  Variables$Mutation$SendOtp._(this._$data);

  factory Variables$Mutation$SendOtp.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$sendOtpInput = data['sendOtpInput'];
    result$data['sendOtpInput'] = Input$SendOtpInput.fromJson(
      (l$sendOtpInput as Map<String, dynamic>),
    );
    return Variables$Mutation$SendOtp._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$SendOtpInput get sendOtpInput =>
      (_$data['sendOtpInput'] as Input$SendOtpInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$sendOtpInput = sendOtpInput;
    result$data['sendOtpInput'] = l$sendOtpInput.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$SendOtp<Variables$Mutation$SendOtp>
  get copyWith => CopyWith$Variables$Mutation$SendOtp(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$SendOtp ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sendOtpInput = sendOtpInput;
    final lOther$sendOtpInput = other.sendOtpInput;
    if (l$sendOtpInput != lOther$sendOtpInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$sendOtpInput = sendOtpInput;
    return Object.hashAll([l$sendOtpInput]);
  }
}

abstract class CopyWith$Variables$Mutation$SendOtp<TRes> {
  factory CopyWith$Variables$Mutation$SendOtp(
    Variables$Mutation$SendOtp instance,
    TRes Function(Variables$Mutation$SendOtp) then,
  ) = _CopyWithImpl$Variables$Mutation$SendOtp;

  factory CopyWith$Variables$Mutation$SendOtp.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$SendOtp;

  TRes call({Input$SendOtpInput? sendOtpInput});
}

class _CopyWithImpl$Variables$Mutation$SendOtp<TRes>
    implements CopyWith$Variables$Mutation$SendOtp<TRes> {
  _CopyWithImpl$Variables$Mutation$SendOtp(this._instance, this._then);

  final Variables$Mutation$SendOtp _instance;

  final TRes Function(Variables$Mutation$SendOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? sendOtpInput = _undefined}) => _then(
    Variables$Mutation$SendOtp._({
      ..._instance._$data,
      if (sendOtpInput != _undefined && sendOtpInput != null)
        'sendOtpInput': (sendOtpInput as Input$SendOtpInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$SendOtp<TRes>
    implements CopyWith$Variables$Mutation$SendOtp<TRes> {
  _CopyWithStubImpl$Variables$Mutation$SendOtp(this._res);

  TRes _res;

  call({Input$SendOtpInput? sendOtpInput}) => _res;
}

class Mutation$SendOtp {
  Mutation$SendOtp({required this.sendOtp, this.$__typename = 'Mutation'});

  factory Mutation$SendOtp.fromJson(Map<String, dynamic> json) {
    final l$sendOtp = json['sendOtp'];
    final l$$__typename = json['__typename'];
    return Mutation$SendOtp(
      sendOtp: Mutation$SendOtp$sendOtp.fromJson(
        (l$sendOtp as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$SendOtp$sendOtp sendOtp;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sendOtp = sendOtp;
    _resultData['sendOtp'] = l$sendOtp.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sendOtp = sendOtp;
    final l$$__typename = $__typename;
    return Object.hashAll([l$sendOtp, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$SendOtp || runtimeType != other.runtimeType) {
      return false;
    }
    final l$sendOtp = sendOtp;
    final lOther$sendOtp = other.sendOtp;
    if (l$sendOtp != lOther$sendOtp) {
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

extension UtilityExtension$Mutation$SendOtp on Mutation$SendOtp {
  CopyWith$Mutation$SendOtp<Mutation$SendOtp> get copyWith =>
      CopyWith$Mutation$SendOtp(this, (i) => i);
}

abstract class CopyWith$Mutation$SendOtp<TRes> {
  factory CopyWith$Mutation$SendOtp(
    Mutation$SendOtp instance,
    TRes Function(Mutation$SendOtp) then,
  ) = _CopyWithImpl$Mutation$SendOtp;

  factory CopyWith$Mutation$SendOtp.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SendOtp;

  TRes call({Mutation$SendOtp$sendOtp? sendOtp, String? $__typename});
  CopyWith$Mutation$SendOtp$sendOtp<TRes> get sendOtp;
}

class _CopyWithImpl$Mutation$SendOtp<TRes>
    implements CopyWith$Mutation$SendOtp<TRes> {
  _CopyWithImpl$Mutation$SendOtp(this._instance, this._then);

  final Mutation$SendOtp _instance;

  final TRes Function(Mutation$SendOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? sendOtp = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$SendOtp(
          sendOtp: sendOtp == _undefined || sendOtp == null
              ? _instance.sendOtp
              : (sendOtp as Mutation$SendOtp$sendOtp),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );

  CopyWith$Mutation$SendOtp$sendOtp<TRes> get sendOtp {
    final local$sendOtp = _instance.sendOtp;
    return CopyWith$Mutation$SendOtp$sendOtp(
      local$sendOtp,
      (e) => call(sendOtp: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$SendOtp<TRes>
    implements CopyWith$Mutation$SendOtp<TRes> {
  _CopyWithStubImpl$Mutation$SendOtp(this._res);

  TRes _res;

  call({Mutation$SendOtp$sendOtp? sendOtp, String? $__typename}) => _res;

  CopyWith$Mutation$SendOtp$sendOtp<TRes> get sendOtp =>
      CopyWith$Mutation$SendOtp$sendOtp.stub(_res);
}

const documentNodeMutationSendOtp = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'SendOtp'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'sendOtpInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'SendOtpInput'),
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
            name: NameNode(value: 'sendOtp'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'sendOtpInput'),
                value: VariableNode(name: NameNode(value: 'sendOtpInput')),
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
Mutation$SendOtp _parserFn$Mutation$SendOtp(Map<String, dynamic> data) =>
    Mutation$SendOtp.fromJson(data);
typedef OnMutationCompleted$Mutation$SendOtp =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$SendOtp?);

class Options$Mutation$SendOtp
    extends graphql.MutationOptions<Mutation$SendOtp> {
  Options$Mutation$SendOtp({
    String? operationName,
    required Variables$Mutation$SendOtp variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$SendOtp? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$SendOtp? onCompleted,
    graphql.OnMutationUpdate<Mutation$SendOtp>? update,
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
                 data == null ? null : _parserFn$Mutation$SendOtp(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationSendOtp,
         parserFn: _parserFn$Mutation$SendOtp,
       );

  final OnMutationCompleted$Mutation$SendOtp? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$SendOtp
    extends graphql.WatchQueryOptions<Mutation$SendOtp> {
  WatchOptions$Mutation$SendOtp({
    String? operationName,
    required Variables$Mutation$SendOtp variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$SendOtp? typedOptimisticResult,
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
         document: documentNodeMutationSendOtp,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$SendOtp,
       );
}

extension ClientExtension$Mutation$SendOtp on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$SendOtp>> mutate$SendOtp(
    Options$Mutation$SendOtp options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$SendOtp> watchMutation$SendOtp(
    WatchOptions$Mutation$SendOtp options,
  ) => this.watchMutation(options);
}

class Mutation$SendOtp$HookResult {
  Mutation$SendOtp$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$SendOtp runMutation;

  final graphql.QueryResult<Mutation$SendOtp> result;
}

Mutation$SendOtp$HookResult useMutation$SendOtp([
  WidgetOptions$Mutation$SendOtp? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$SendOtp(),
  );
  return Mutation$SendOtp$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$SendOtp> useWatchMutation$SendOtp(
  WatchOptions$Mutation$SendOtp options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$SendOtp
    extends graphql.MutationOptions<Mutation$SendOtp> {
  WidgetOptions$Mutation$SendOtp({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$SendOtp? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$SendOtp? onCompleted,
    graphql.OnMutationUpdate<Mutation$SendOtp>? update,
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
                 data == null ? null : _parserFn$Mutation$SendOtp(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationSendOtp,
         parserFn: _parserFn$Mutation$SendOtp,
       );

  final OnMutationCompleted$Mutation$SendOtp? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$SendOtp =
    graphql.MultiSourceResult<Mutation$SendOtp> Function(
      Variables$Mutation$SendOtp, {
      Object? optimisticResult,
      Mutation$SendOtp? typedOptimisticResult,
    });
typedef Builder$Mutation$SendOtp =
    widgets.Widget Function(
      RunMutation$Mutation$SendOtp,
      graphql.QueryResult<Mutation$SendOtp>?,
    );

class Mutation$SendOtp$Widget
    extends graphql_flutter.Mutation<Mutation$SendOtp> {
  Mutation$SendOtp$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$SendOtp? options,
    required Builder$Mutation$SendOtp builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$SendOtp(),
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

class Mutation$SendOtp$sendOtp {
  Mutation$SendOtp$sendOtp({required this.id, this.$__typename = 'User'});

  factory Mutation$SendOtp$sendOtp.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$SendOtp$sendOtp(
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
    if (other is! Mutation$SendOtp$sendOtp ||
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

extension UtilityExtension$Mutation$SendOtp$sendOtp
    on Mutation$SendOtp$sendOtp {
  CopyWith$Mutation$SendOtp$sendOtp<Mutation$SendOtp$sendOtp> get copyWith =>
      CopyWith$Mutation$SendOtp$sendOtp(this, (i) => i);
}

abstract class CopyWith$Mutation$SendOtp$sendOtp<TRes> {
  factory CopyWith$Mutation$SendOtp$sendOtp(
    Mutation$SendOtp$sendOtp instance,
    TRes Function(Mutation$SendOtp$sendOtp) then,
  ) = _CopyWithImpl$Mutation$SendOtp$sendOtp;

  factory CopyWith$Mutation$SendOtp$sendOtp.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SendOtp$sendOtp;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$SendOtp$sendOtp<TRes>
    implements CopyWith$Mutation$SendOtp$sendOtp<TRes> {
  _CopyWithImpl$Mutation$SendOtp$sendOtp(this._instance, this._then);

  final Mutation$SendOtp$sendOtp _instance;

  final TRes Function(Mutation$SendOtp$sendOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$SendOtp$sendOtp(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$SendOtp$sendOtp<TRes>
    implements CopyWith$Mutation$SendOtp$sendOtp<TRes> {
  _CopyWithStubImpl$Mutation$SendOtp$sendOtp(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$VerifyOtp {
  factory Variables$Mutation$VerifyOtp({
    required Input$VerifyOtpInput verifyOtpInput,
  }) => Variables$Mutation$VerifyOtp._({r'verifyOtpInput': verifyOtpInput});

  Variables$Mutation$VerifyOtp._(this._$data);

  factory Variables$Mutation$VerifyOtp.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$verifyOtpInput = data['verifyOtpInput'];
    result$data['verifyOtpInput'] = Input$VerifyOtpInput.fromJson(
      (l$verifyOtpInput as Map<String, dynamic>),
    );
    return Variables$Mutation$VerifyOtp._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$VerifyOtpInput get verifyOtpInput =>
      (_$data['verifyOtpInput'] as Input$VerifyOtpInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$verifyOtpInput = verifyOtpInput;
    result$data['verifyOtpInput'] = l$verifyOtpInput.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$VerifyOtp<Variables$Mutation$VerifyOtp>
  get copyWith => CopyWith$Variables$Mutation$VerifyOtp(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$VerifyOtp ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$verifyOtpInput = verifyOtpInput;
    final lOther$verifyOtpInput = other.verifyOtpInput;
    if (l$verifyOtpInput != lOther$verifyOtpInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$verifyOtpInput = verifyOtpInput;
    return Object.hashAll([l$verifyOtpInput]);
  }
}

abstract class CopyWith$Variables$Mutation$VerifyOtp<TRes> {
  factory CopyWith$Variables$Mutation$VerifyOtp(
    Variables$Mutation$VerifyOtp instance,
    TRes Function(Variables$Mutation$VerifyOtp) then,
  ) = _CopyWithImpl$Variables$Mutation$VerifyOtp;

  factory CopyWith$Variables$Mutation$VerifyOtp.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$VerifyOtp;

  TRes call({Input$VerifyOtpInput? verifyOtpInput});
}

class _CopyWithImpl$Variables$Mutation$VerifyOtp<TRes>
    implements CopyWith$Variables$Mutation$VerifyOtp<TRes> {
  _CopyWithImpl$Variables$Mutation$VerifyOtp(this._instance, this._then);

  final Variables$Mutation$VerifyOtp _instance;

  final TRes Function(Variables$Mutation$VerifyOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? verifyOtpInput = _undefined}) => _then(
    Variables$Mutation$VerifyOtp._({
      ..._instance._$data,
      if (verifyOtpInput != _undefined && verifyOtpInput != null)
        'verifyOtpInput': (verifyOtpInput as Input$VerifyOtpInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$VerifyOtp<TRes>
    implements CopyWith$Variables$Mutation$VerifyOtp<TRes> {
  _CopyWithStubImpl$Variables$Mutation$VerifyOtp(this._res);

  TRes _res;

  call({Input$VerifyOtpInput? verifyOtpInput}) => _res;
}

class Mutation$VerifyOtp {
  Mutation$VerifyOtp({required this.verifyOtp, this.$__typename = 'Mutation'});

  factory Mutation$VerifyOtp.fromJson(Map<String, dynamic> json) {
    final l$verifyOtp = json['verifyOtp'];
    final l$$__typename = json['__typename'];
    return Mutation$VerifyOtp(
      verifyOtp: Mutation$VerifyOtp$verifyOtp.fromJson(
        (l$verifyOtp as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$VerifyOtp$verifyOtp verifyOtp;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$verifyOtp = verifyOtp;
    _resultData['verifyOtp'] = l$verifyOtp.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$verifyOtp = verifyOtp;
    final l$$__typename = $__typename;
    return Object.hashAll([l$verifyOtp, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$VerifyOtp || runtimeType != other.runtimeType) {
      return false;
    }
    final l$verifyOtp = verifyOtp;
    final lOther$verifyOtp = other.verifyOtp;
    if (l$verifyOtp != lOther$verifyOtp) {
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

extension UtilityExtension$Mutation$VerifyOtp on Mutation$VerifyOtp {
  CopyWith$Mutation$VerifyOtp<Mutation$VerifyOtp> get copyWith =>
      CopyWith$Mutation$VerifyOtp(this, (i) => i);
}

abstract class CopyWith$Mutation$VerifyOtp<TRes> {
  factory CopyWith$Mutation$VerifyOtp(
    Mutation$VerifyOtp instance,
    TRes Function(Mutation$VerifyOtp) then,
  ) = _CopyWithImpl$Mutation$VerifyOtp;

  factory CopyWith$Mutation$VerifyOtp.stub(TRes res) =
      _CopyWithStubImpl$Mutation$VerifyOtp;

  TRes call({Mutation$VerifyOtp$verifyOtp? verifyOtp, String? $__typename});
  CopyWith$Mutation$VerifyOtp$verifyOtp<TRes> get verifyOtp;
}

class _CopyWithImpl$Mutation$VerifyOtp<TRes>
    implements CopyWith$Mutation$VerifyOtp<TRes> {
  _CopyWithImpl$Mutation$VerifyOtp(this._instance, this._then);

  final Mutation$VerifyOtp _instance;

  final TRes Function(Mutation$VerifyOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? verifyOtp = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$VerifyOtp(
      verifyOtp: verifyOtp == _undefined || verifyOtp == null
          ? _instance.verifyOtp
          : (verifyOtp as Mutation$VerifyOtp$verifyOtp),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$VerifyOtp$verifyOtp<TRes> get verifyOtp {
    final local$verifyOtp = _instance.verifyOtp;
    return CopyWith$Mutation$VerifyOtp$verifyOtp(
      local$verifyOtp,
      (e) => call(verifyOtp: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$VerifyOtp<TRes>
    implements CopyWith$Mutation$VerifyOtp<TRes> {
  _CopyWithStubImpl$Mutation$VerifyOtp(this._res);

  TRes _res;

  call({Mutation$VerifyOtp$verifyOtp? verifyOtp, String? $__typename}) => _res;

  CopyWith$Mutation$VerifyOtp$verifyOtp<TRes> get verifyOtp =>
      CopyWith$Mutation$VerifyOtp$verifyOtp.stub(_res);
}

const documentNodeMutationVerifyOtp = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'VerifyOtp'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'verifyOtpInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'VerifyOtpInput'),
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
            name: NameNode(value: 'verifyOtp'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'verifyOtpInput'),
                value: VariableNode(name: NameNode(value: 'verifyOtpInput')),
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
Mutation$VerifyOtp _parserFn$Mutation$VerifyOtp(Map<String, dynamic> data) =>
    Mutation$VerifyOtp.fromJson(data);
typedef OnMutationCompleted$Mutation$VerifyOtp =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$VerifyOtp?);

class Options$Mutation$VerifyOtp
    extends graphql.MutationOptions<Mutation$VerifyOtp> {
  Options$Mutation$VerifyOtp({
    String? operationName,
    required Variables$Mutation$VerifyOtp variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$VerifyOtp? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$VerifyOtp? onCompleted,
    graphql.OnMutationUpdate<Mutation$VerifyOtp>? update,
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
                 data == null ? null : _parserFn$Mutation$VerifyOtp(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationVerifyOtp,
         parserFn: _parserFn$Mutation$VerifyOtp,
       );

  final OnMutationCompleted$Mutation$VerifyOtp? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$VerifyOtp
    extends graphql.WatchQueryOptions<Mutation$VerifyOtp> {
  WatchOptions$Mutation$VerifyOtp({
    String? operationName,
    required Variables$Mutation$VerifyOtp variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$VerifyOtp? typedOptimisticResult,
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
         document: documentNodeMutationVerifyOtp,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$VerifyOtp,
       );
}

extension ClientExtension$Mutation$VerifyOtp on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$VerifyOtp>> mutate$VerifyOtp(
    Options$Mutation$VerifyOtp options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$VerifyOtp> watchMutation$VerifyOtp(
    WatchOptions$Mutation$VerifyOtp options,
  ) => this.watchMutation(options);
}

class Mutation$VerifyOtp$HookResult {
  Mutation$VerifyOtp$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$VerifyOtp runMutation;

  final graphql.QueryResult<Mutation$VerifyOtp> result;
}

Mutation$VerifyOtp$HookResult useMutation$VerifyOtp([
  WidgetOptions$Mutation$VerifyOtp? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$VerifyOtp(),
  );
  return Mutation$VerifyOtp$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$VerifyOtp> useWatchMutation$VerifyOtp(
  WatchOptions$Mutation$VerifyOtp options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$VerifyOtp
    extends graphql.MutationOptions<Mutation$VerifyOtp> {
  WidgetOptions$Mutation$VerifyOtp({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$VerifyOtp? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$VerifyOtp? onCompleted,
    graphql.OnMutationUpdate<Mutation$VerifyOtp>? update,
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
                 data == null ? null : _parserFn$Mutation$VerifyOtp(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationVerifyOtp,
         parserFn: _parserFn$Mutation$VerifyOtp,
       );

  final OnMutationCompleted$Mutation$VerifyOtp? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$VerifyOtp =
    graphql.MultiSourceResult<Mutation$VerifyOtp> Function(
      Variables$Mutation$VerifyOtp, {
      Object? optimisticResult,
      Mutation$VerifyOtp? typedOptimisticResult,
    });
typedef Builder$Mutation$VerifyOtp =
    widgets.Widget Function(
      RunMutation$Mutation$VerifyOtp,
      graphql.QueryResult<Mutation$VerifyOtp>?,
    );

class Mutation$VerifyOtp$Widget
    extends graphql_flutter.Mutation<Mutation$VerifyOtp> {
  Mutation$VerifyOtp$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$VerifyOtp? options,
    required Builder$Mutation$VerifyOtp builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$VerifyOtp(),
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

class Mutation$VerifyOtp$verifyOtp {
  Mutation$VerifyOtp$verifyOtp({required this.id, this.$__typename = 'User'});

  factory Mutation$VerifyOtp$verifyOtp.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$VerifyOtp$verifyOtp(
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
    if (other is! Mutation$VerifyOtp$verifyOtp ||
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

extension UtilityExtension$Mutation$VerifyOtp$verifyOtp
    on Mutation$VerifyOtp$verifyOtp {
  CopyWith$Mutation$VerifyOtp$verifyOtp<Mutation$VerifyOtp$verifyOtp>
  get copyWith => CopyWith$Mutation$VerifyOtp$verifyOtp(this, (i) => i);
}

abstract class CopyWith$Mutation$VerifyOtp$verifyOtp<TRes> {
  factory CopyWith$Mutation$VerifyOtp$verifyOtp(
    Mutation$VerifyOtp$verifyOtp instance,
    TRes Function(Mutation$VerifyOtp$verifyOtp) then,
  ) = _CopyWithImpl$Mutation$VerifyOtp$verifyOtp;

  factory CopyWith$Mutation$VerifyOtp$verifyOtp.stub(TRes res) =
      _CopyWithStubImpl$Mutation$VerifyOtp$verifyOtp;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$VerifyOtp$verifyOtp<TRes>
    implements CopyWith$Mutation$VerifyOtp$verifyOtp<TRes> {
  _CopyWithImpl$Mutation$VerifyOtp$verifyOtp(this._instance, this._then);

  final Mutation$VerifyOtp$verifyOtp _instance;

  final TRes Function(Mutation$VerifyOtp$verifyOtp) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$VerifyOtp$verifyOtp(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$VerifyOtp$verifyOtp<TRes>
    implements CopyWith$Mutation$VerifyOtp$verifyOtp<TRes> {
  _CopyWithStubImpl$Mutation$VerifyOtp$verifyOtp(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$ForgotPassword {
  factory Variables$Mutation$ForgotPassword({required String email}) =>
      Variables$Mutation$ForgotPassword._({r'email': email});

  Variables$Mutation$ForgotPassword._(this._$data);

  factory Variables$Mutation$ForgotPassword.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    return Variables$Mutation$ForgotPassword._(result$data);
  }

  Map<String, dynamic> _$data;

  String get email => (_$data['email'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$email = email;
    result$data['email'] = l$email;
    return result$data;
  }

  CopyWith$Variables$Mutation$ForgotPassword<Variables$Mutation$ForgotPassword>
  get copyWith => CopyWith$Variables$Mutation$ForgotPassword(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$ForgotPassword ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$email = email;
    return Object.hashAll([l$email]);
  }
}

abstract class CopyWith$Variables$Mutation$ForgotPassword<TRes> {
  factory CopyWith$Variables$Mutation$ForgotPassword(
    Variables$Mutation$ForgotPassword instance,
    TRes Function(Variables$Mutation$ForgotPassword) then,
  ) = _CopyWithImpl$Variables$Mutation$ForgotPassword;

  factory CopyWith$Variables$Mutation$ForgotPassword.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$ForgotPassword;

  TRes call({String? email});
}

class _CopyWithImpl$Variables$Mutation$ForgotPassword<TRes>
    implements CopyWith$Variables$Mutation$ForgotPassword<TRes> {
  _CopyWithImpl$Variables$Mutation$ForgotPassword(this._instance, this._then);

  final Variables$Mutation$ForgotPassword _instance;

  final TRes Function(Variables$Mutation$ForgotPassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? email = _undefined}) => _then(
    Variables$Mutation$ForgotPassword._({
      ..._instance._$data,
      if (email != _undefined && email != null) 'email': (email as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$ForgotPassword<TRes>
    implements CopyWith$Variables$Mutation$ForgotPassword<TRes> {
  _CopyWithStubImpl$Variables$Mutation$ForgotPassword(this._res);

  TRes _res;

  call({String? email}) => _res;
}

class Mutation$ForgotPassword {
  Mutation$ForgotPassword({
    required this.forgotPassword,
    this.$__typename = 'Mutation',
  });

  factory Mutation$ForgotPassword.fromJson(Map<String, dynamic> json) {
    final l$forgotPassword = json['forgotPassword'];
    final l$$__typename = json['__typename'];
    return Mutation$ForgotPassword(
      forgotPassword: Mutation$ForgotPassword$forgotPassword.fromJson(
        (l$forgotPassword as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$ForgotPassword$forgotPassword forgotPassword;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$forgotPassword = forgotPassword;
    _resultData['forgotPassword'] = l$forgotPassword.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$forgotPassword = forgotPassword;
    final l$$__typename = $__typename;
    return Object.hashAll([l$forgotPassword, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$ForgotPassword || runtimeType != other.runtimeType) {
      return false;
    }
    final l$forgotPassword = forgotPassword;
    final lOther$forgotPassword = other.forgotPassword;
    if (l$forgotPassword != lOther$forgotPassword) {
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

extension UtilityExtension$Mutation$ForgotPassword on Mutation$ForgotPassword {
  CopyWith$Mutation$ForgotPassword<Mutation$ForgotPassword> get copyWith =>
      CopyWith$Mutation$ForgotPassword(this, (i) => i);
}

abstract class CopyWith$Mutation$ForgotPassword<TRes> {
  factory CopyWith$Mutation$ForgotPassword(
    Mutation$ForgotPassword instance,
    TRes Function(Mutation$ForgotPassword) then,
  ) = _CopyWithImpl$Mutation$ForgotPassword;

  factory CopyWith$Mutation$ForgotPassword.stub(TRes res) =
      _CopyWithStubImpl$Mutation$ForgotPassword;

  TRes call({
    Mutation$ForgotPassword$forgotPassword? forgotPassword,
    String? $__typename,
  });
  CopyWith$Mutation$ForgotPassword$forgotPassword<TRes> get forgotPassword;
}

class _CopyWithImpl$Mutation$ForgotPassword<TRes>
    implements CopyWith$Mutation$ForgotPassword<TRes> {
  _CopyWithImpl$Mutation$ForgotPassword(this._instance, this._then);

  final Mutation$ForgotPassword _instance;

  final TRes Function(Mutation$ForgotPassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? forgotPassword = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$ForgotPassword(
      forgotPassword: forgotPassword == _undefined || forgotPassword == null
          ? _instance.forgotPassword
          : (forgotPassword as Mutation$ForgotPassword$forgotPassword),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$ForgotPassword$forgotPassword<TRes> get forgotPassword {
    final local$forgotPassword = _instance.forgotPassword;
    return CopyWith$Mutation$ForgotPassword$forgotPassword(
      local$forgotPassword,
      (e) => call(forgotPassword: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$ForgotPassword<TRes>
    implements CopyWith$Mutation$ForgotPassword<TRes> {
  _CopyWithStubImpl$Mutation$ForgotPassword(this._res);

  TRes _res;

  call({
    Mutation$ForgotPassword$forgotPassword? forgotPassword,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$ForgotPassword$forgotPassword<TRes> get forgotPassword =>
      CopyWith$Mutation$ForgotPassword$forgotPassword.stub(_res);
}

const documentNodeMutationForgotPassword = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'ForgotPassword'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'email')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'forgotPassword'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'email'),
                value: VariableNode(name: NameNode(value: 'email')),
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
Mutation$ForgotPassword _parserFn$Mutation$ForgotPassword(
  Map<String, dynamic> data,
) => Mutation$ForgotPassword.fromJson(data);
typedef OnMutationCompleted$Mutation$ForgotPassword =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$ForgotPassword?);

class Options$Mutation$ForgotPassword
    extends graphql.MutationOptions<Mutation$ForgotPassword> {
  Options$Mutation$ForgotPassword({
    String? operationName,
    required Variables$Mutation$ForgotPassword variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ForgotPassword? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$ForgotPassword? onCompleted,
    graphql.OnMutationUpdate<Mutation$ForgotPassword>? update,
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
                 data == null ? null : _parserFn$Mutation$ForgotPassword(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationForgotPassword,
         parserFn: _parserFn$Mutation$ForgotPassword,
       );

  final OnMutationCompleted$Mutation$ForgotPassword? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$ForgotPassword
    extends graphql.WatchQueryOptions<Mutation$ForgotPassword> {
  WatchOptions$Mutation$ForgotPassword({
    String? operationName,
    required Variables$Mutation$ForgotPassword variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ForgotPassword? typedOptimisticResult,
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
         document: documentNodeMutationForgotPassword,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$ForgotPassword,
       );
}

extension ClientExtension$Mutation$ForgotPassword on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$ForgotPassword>> mutate$ForgotPassword(
    Options$Mutation$ForgotPassword options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$ForgotPassword> watchMutation$ForgotPassword(
    WatchOptions$Mutation$ForgotPassword options,
  ) => this.watchMutation(options);
}

class Mutation$ForgotPassword$HookResult {
  Mutation$ForgotPassword$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$ForgotPassword runMutation;

  final graphql.QueryResult<Mutation$ForgotPassword> result;
}

Mutation$ForgotPassword$HookResult useMutation$ForgotPassword([
  WidgetOptions$Mutation$ForgotPassword? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$ForgotPassword(),
  );
  return Mutation$ForgotPassword$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$ForgotPassword>
useWatchMutation$ForgotPassword(WatchOptions$Mutation$ForgotPassword options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$ForgotPassword
    extends graphql.MutationOptions<Mutation$ForgotPassword> {
  WidgetOptions$Mutation$ForgotPassword({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ForgotPassword? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$ForgotPassword? onCompleted,
    graphql.OnMutationUpdate<Mutation$ForgotPassword>? update,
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
                 data == null ? null : _parserFn$Mutation$ForgotPassword(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationForgotPassword,
         parserFn: _parserFn$Mutation$ForgotPassword,
       );

  final OnMutationCompleted$Mutation$ForgotPassword? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$ForgotPassword =
    graphql.MultiSourceResult<Mutation$ForgotPassword> Function(
      Variables$Mutation$ForgotPassword, {
      Object? optimisticResult,
      Mutation$ForgotPassword? typedOptimisticResult,
    });
typedef Builder$Mutation$ForgotPassword =
    widgets.Widget Function(
      RunMutation$Mutation$ForgotPassword,
      graphql.QueryResult<Mutation$ForgotPassword>?,
    );

class Mutation$ForgotPassword$Widget
    extends graphql_flutter.Mutation<Mutation$ForgotPassword> {
  Mutation$ForgotPassword$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$ForgotPassword? options,
    required Builder$Mutation$ForgotPassword builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$ForgotPassword(),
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

class Mutation$ForgotPassword$forgotPassword {
  Mutation$ForgotPassword$forgotPassword({
    required this.id,
    this.$__typename = 'User',
  });

  factory Mutation$ForgotPassword$forgotPassword.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$ForgotPassword$forgotPassword(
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
    if (other is! Mutation$ForgotPassword$forgotPassword ||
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

extension UtilityExtension$Mutation$ForgotPassword$forgotPassword
    on Mutation$ForgotPassword$forgotPassword {
  CopyWith$Mutation$ForgotPassword$forgotPassword<
    Mutation$ForgotPassword$forgotPassword
  >
  get copyWith =>
      CopyWith$Mutation$ForgotPassword$forgotPassword(this, (i) => i);
}

abstract class CopyWith$Mutation$ForgotPassword$forgotPassword<TRes> {
  factory CopyWith$Mutation$ForgotPassword$forgotPassword(
    Mutation$ForgotPassword$forgotPassword instance,
    TRes Function(Mutation$ForgotPassword$forgotPassword) then,
  ) = _CopyWithImpl$Mutation$ForgotPassword$forgotPassword;

  factory CopyWith$Mutation$ForgotPassword$forgotPassword.stub(TRes res) =
      _CopyWithStubImpl$Mutation$ForgotPassword$forgotPassword;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$ForgotPassword$forgotPassword<TRes>
    implements CopyWith$Mutation$ForgotPassword$forgotPassword<TRes> {
  _CopyWithImpl$Mutation$ForgotPassword$forgotPassword(
    this._instance,
    this._then,
  );

  final Mutation$ForgotPassword$forgotPassword _instance;

  final TRes Function(Mutation$ForgotPassword$forgotPassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$ForgotPassword$forgotPassword(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$ForgotPassword$forgotPassword<TRes>
    implements CopyWith$Mutation$ForgotPassword$forgotPassword<TRes> {
  _CopyWithStubImpl$Mutation$ForgotPassword$forgotPassword(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$ResetPassword {
  factory Variables$Mutation$ResetPassword({
    required Input$ResetPasswordInput resetPasswordInput,
  }) => Variables$Mutation$ResetPassword._({
    r'resetPasswordInput': resetPasswordInput,
  });

  Variables$Mutation$ResetPassword._(this._$data);

  factory Variables$Mutation$ResetPassword.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$resetPasswordInput = data['resetPasswordInput'];
    result$data['resetPasswordInput'] = Input$ResetPasswordInput.fromJson(
      (l$resetPasswordInput as Map<String, dynamic>),
    );
    return Variables$Mutation$ResetPassword._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$ResetPasswordInput get resetPasswordInput =>
      (_$data['resetPasswordInput'] as Input$ResetPasswordInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$resetPasswordInput = resetPasswordInput;
    result$data['resetPasswordInput'] = l$resetPasswordInput.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$ResetPassword<Variables$Mutation$ResetPassword>
  get copyWith => CopyWith$Variables$Mutation$ResetPassword(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$ResetPassword ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$resetPasswordInput = resetPasswordInput;
    final lOther$resetPasswordInput = other.resetPasswordInput;
    if (l$resetPasswordInput != lOther$resetPasswordInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$resetPasswordInput = resetPasswordInput;
    return Object.hashAll([l$resetPasswordInput]);
  }
}

abstract class CopyWith$Variables$Mutation$ResetPassword<TRes> {
  factory CopyWith$Variables$Mutation$ResetPassword(
    Variables$Mutation$ResetPassword instance,
    TRes Function(Variables$Mutation$ResetPassword) then,
  ) = _CopyWithImpl$Variables$Mutation$ResetPassword;

  factory CopyWith$Variables$Mutation$ResetPassword.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$ResetPassword;

  TRes call({Input$ResetPasswordInput? resetPasswordInput});
}

class _CopyWithImpl$Variables$Mutation$ResetPassword<TRes>
    implements CopyWith$Variables$Mutation$ResetPassword<TRes> {
  _CopyWithImpl$Variables$Mutation$ResetPassword(this._instance, this._then);

  final Variables$Mutation$ResetPassword _instance;

  final TRes Function(Variables$Mutation$ResetPassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? resetPasswordInput = _undefined}) => _then(
    Variables$Mutation$ResetPassword._({
      ..._instance._$data,
      if (resetPasswordInput != _undefined && resetPasswordInput != null)
        'resetPasswordInput': (resetPasswordInput as Input$ResetPasswordInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$ResetPassword<TRes>
    implements CopyWith$Variables$Mutation$ResetPassword<TRes> {
  _CopyWithStubImpl$Variables$Mutation$ResetPassword(this._res);

  TRes _res;

  call({Input$ResetPasswordInput? resetPasswordInput}) => _res;
}

class Mutation$ResetPassword {
  Mutation$ResetPassword({
    required this.resetPassword,
    this.$__typename = 'Mutation',
  });

  factory Mutation$ResetPassword.fromJson(Map<String, dynamic> json) {
    final l$resetPassword = json['resetPassword'];
    final l$$__typename = json['__typename'];
    return Mutation$ResetPassword(
      resetPassword: Mutation$ResetPassword$resetPassword.fromJson(
        (l$resetPassword as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$ResetPassword$resetPassword resetPassword;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$resetPassword = resetPassword;
    _resultData['resetPassword'] = l$resetPassword.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$resetPassword = resetPassword;
    final l$$__typename = $__typename;
    return Object.hashAll([l$resetPassword, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$ResetPassword || runtimeType != other.runtimeType) {
      return false;
    }
    final l$resetPassword = resetPassword;
    final lOther$resetPassword = other.resetPassword;
    if (l$resetPassword != lOther$resetPassword) {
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

extension UtilityExtension$Mutation$ResetPassword on Mutation$ResetPassword {
  CopyWith$Mutation$ResetPassword<Mutation$ResetPassword> get copyWith =>
      CopyWith$Mutation$ResetPassword(this, (i) => i);
}

abstract class CopyWith$Mutation$ResetPassword<TRes> {
  factory CopyWith$Mutation$ResetPassword(
    Mutation$ResetPassword instance,
    TRes Function(Mutation$ResetPassword) then,
  ) = _CopyWithImpl$Mutation$ResetPassword;

  factory CopyWith$Mutation$ResetPassword.stub(TRes res) =
      _CopyWithStubImpl$Mutation$ResetPassword;

  TRes call({
    Mutation$ResetPassword$resetPassword? resetPassword,
    String? $__typename,
  });
  CopyWith$Mutation$ResetPassword$resetPassword<TRes> get resetPassword;
}

class _CopyWithImpl$Mutation$ResetPassword<TRes>
    implements CopyWith$Mutation$ResetPassword<TRes> {
  _CopyWithImpl$Mutation$ResetPassword(this._instance, this._then);

  final Mutation$ResetPassword _instance;

  final TRes Function(Mutation$ResetPassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? resetPassword = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$ResetPassword(
      resetPassword: resetPassword == _undefined || resetPassword == null
          ? _instance.resetPassword
          : (resetPassword as Mutation$ResetPassword$resetPassword),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$ResetPassword$resetPassword<TRes> get resetPassword {
    final local$resetPassword = _instance.resetPassword;
    return CopyWith$Mutation$ResetPassword$resetPassword(
      local$resetPassword,
      (e) => call(resetPassword: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$ResetPassword<TRes>
    implements CopyWith$Mutation$ResetPassword<TRes> {
  _CopyWithStubImpl$Mutation$ResetPassword(this._res);

  TRes _res;

  call({
    Mutation$ResetPassword$resetPassword? resetPassword,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$ResetPassword$resetPassword<TRes> get resetPassword =>
      CopyWith$Mutation$ResetPassword$resetPassword.stub(_res);
}

const documentNodeMutationResetPassword = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'ResetPassword'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'resetPasswordInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'ResetPasswordInput'),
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
            name: NameNode(value: 'resetPassword'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'resetPasswordInput'),
                value: VariableNode(
                  name: NameNode(value: 'resetPasswordInput'),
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
Mutation$ResetPassword _parserFn$Mutation$ResetPassword(
  Map<String, dynamic> data,
) => Mutation$ResetPassword.fromJson(data);
typedef OnMutationCompleted$Mutation$ResetPassword =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$ResetPassword?);

class Options$Mutation$ResetPassword
    extends graphql.MutationOptions<Mutation$ResetPassword> {
  Options$Mutation$ResetPassword({
    String? operationName,
    required Variables$Mutation$ResetPassword variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ResetPassword? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$ResetPassword? onCompleted,
    graphql.OnMutationUpdate<Mutation$ResetPassword>? update,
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
                 data == null ? null : _parserFn$Mutation$ResetPassword(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationResetPassword,
         parserFn: _parserFn$Mutation$ResetPassword,
       );

  final OnMutationCompleted$Mutation$ResetPassword? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$ResetPassword
    extends graphql.WatchQueryOptions<Mutation$ResetPassword> {
  WatchOptions$Mutation$ResetPassword({
    String? operationName,
    required Variables$Mutation$ResetPassword variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ResetPassword? typedOptimisticResult,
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
         document: documentNodeMutationResetPassword,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$ResetPassword,
       );
}

extension ClientExtension$Mutation$ResetPassword on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$ResetPassword>> mutate$ResetPassword(
    Options$Mutation$ResetPassword options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$ResetPassword> watchMutation$ResetPassword(
    WatchOptions$Mutation$ResetPassword options,
  ) => this.watchMutation(options);
}

class Mutation$ResetPassword$HookResult {
  Mutation$ResetPassword$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$ResetPassword runMutation;

  final graphql.QueryResult<Mutation$ResetPassword> result;
}

Mutation$ResetPassword$HookResult useMutation$ResetPassword([
  WidgetOptions$Mutation$ResetPassword? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$ResetPassword(),
  );
  return Mutation$ResetPassword$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$ResetPassword> useWatchMutation$ResetPassword(
  WatchOptions$Mutation$ResetPassword options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$ResetPassword
    extends graphql.MutationOptions<Mutation$ResetPassword> {
  WidgetOptions$Mutation$ResetPassword({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ResetPassword? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$ResetPassword? onCompleted,
    graphql.OnMutationUpdate<Mutation$ResetPassword>? update,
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
                 data == null ? null : _parserFn$Mutation$ResetPassword(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationResetPassword,
         parserFn: _parserFn$Mutation$ResetPassword,
       );

  final OnMutationCompleted$Mutation$ResetPassword? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$ResetPassword =
    graphql.MultiSourceResult<Mutation$ResetPassword> Function(
      Variables$Mutation$ResetPassword, {
      Object? optimisticResult,
      Mutation$ResetPassword? typedOptimisticResult,
    });
typedef Builder$Mutation$ResetPassword =
    widgets.Widget Function(
      RunMutation$Mutation$ResetPassword,
      graphql.QueryResult<Mutation$ResetPassword>?,
    );

class Mutation$ResetPassword$Widget
    extends graphql_flutter.Mutation<Mutation$ResetPassword> {
  Mutation$ResetPassword$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$ResetPassword? options,
    required Builder$Mutation$ResetPassword builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$ResetPassword(),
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

class Mutation$ResetPassword$resetPassword {
  Mutation$ResetPassword$resetPassword({
    required this.id,
    this.$__typename = 'User',
  });

  factory Mutation$ResetPassword$resetPassword.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$ResetPassword$resetPassword(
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
    if (other is! Mutation$ResetPassword$resetPassword ||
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

extension UtilityExtension$Mutation$ResetPassword$resetPassword
    on Mutation$ResetPassword$resetPassword {
  CopyWith$Mutation$ResetPassword$resetPassword<
    Mutation$ResetPassword$resetPassword
  >
  get copyWith => CopyWith$Mutation$ResetPassword$resetPassword(this, (i) => i);
}

abstract class CopyWith$Mutation$ResetPassword$resetPassword<TRes> {
  factory CopyWith$Mutation$ResetPassword$resetPassword(
    Mutation$ResetPassword$resetPassword instance,
    TRes Function(Mutation$ResetPassword$resetPassword) then,
  ) = _CopyWithImpl$Mutation$ResetPassword$resetPassword;

  factory CopyWith$Mutation$ResetPassword$resetPassword.stub(TRes res) =
      _CopyWithStubImpl$Mutation$ResetPassword$resetPassword;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$ResetPassword$resetPassword<TRes>
    implements CopyWith$Mutation$ResetPassword$resetPassword<TRes> {
  _CopyWithImpl$Mutation$ResetPassword$resetPassword(
    this._instance,
    this._then,
  );

  final Mutation$ResetPassword$resetPassword _instance;

  final TRes Function(Mutation$ResetPassword$resetPassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$ResetPassword$resetPassword(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$ResetPassword$resetPassword<TRes>
    implements CopyWith$Mutation$ResetPassword$resetPassword<TRes> {
  _CopyWithStubImpl$Mutation$ResetPassword$resetPassword(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Mutation$DeleteAccount {
  Mutation$DeleteAccount({
    required this.deletedAccount,
    this.$__typename = 'Mutation',
  });

  factory Mutation$DeleteAccount.fromJson(Map<String, dynamic> json) {
    final l$deletedAccount = json['deletedAccount'];
    final l$$__typename = json['__typename'];
    return Mutation$DeleteAccount(
      deletedAccount: (l$deletedAccount as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String deletedAccount;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$deletedAccount = deletedAccount;
    _resultData['deletedAccount'] = l$deletedAccount;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$deletedAccount = deletedAccount;
    final l$$__typename = $__typename;
    return Object.hashAll([l$deletedAccount, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$DeleteAccount || runtimeType != other.runtimeType) {
      return false;
    }
    final l$deletedAccount = deletedAccount;
    final lOther$deletedAccount = other.deletedAccount;
    if (l$deletedAccount != lOther$deletedAccount) {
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

extension UtilityExtension$Mutation$DeleteAccount on Mutation$DeleteAccount {
  CopyWith$Mutation$DeleteAccount<Mutation$DeleteAccount> get copyWith =>
      CopyWith$Mutation$DeleteAccount(this, (i) => i);
}

abstract class CopyWith$Mutation$DeleteAccount<TRes> {
  factory CopyWith$Mutation$DeleteAccount(
    Mutation$DeleteAccount instance,
    TRes Function(Mutation$DeleteAccount) then,
  ) = _CopyWithImpl$Mutation$DeleteAccount;

  factory CopyWith$Mutation$DeleteAccount.stub(TRes res) =
      _CopyWithStubImpl$Mutation$DeleteAccount;

  TRes call({String? deletedAccount, String? $__typename});
}

class _CopyWithImpl$Mutation$DeleteAccount<TRes>
    implements CopyWith$Mutation$DeleteAccount<TRes> {
  _CopyWithImpl$Mutation$DeleteAccount(this._instance, this._then);

  final Mutation$DeleteAccount _instance;

  final TRes Function(Mutation$DeleteAccount) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? deletedAccount = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$DeleteAccount(
      deletedAccount: deletedAccount == _undefined || deletedAccount == null
          ? _instance.deletedAccount
          : (deletedAccount as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$DeleteAccount<TRes>
    implements CopyWith$Mutation$DeleteAccount<TRes> {
  _CopyWithStubImpl$Mutation$DeleteAccount(this._res);

  TRes _res;

  call({String? deletedAccount, String? $__typename}) => _res;
}

const documentNodeMutationDeleteAccount = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'DeleteAccount'),
      variableDefinitions: [],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'deletedAccount'),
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
  ],
);
Mutation$DeleteAccount _parserFn$Mutation$DeleteAccount(
  Map<String, dynamic> data,
) => Mutation$DeleteAccount.fromJson(data);
typedef OnMutationCompleted$Mutation$DeleteAccount =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$DeleteAccount?);

class Options$Mutation$DeleteAccount
    extends graphql.MutationOptions<Mutation$DeleteAccount> {
  Options$Mutation$DeleteAccount({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$DeleteAccount? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$DeleteAccount? onCompleted,
    graphql.OnMutationUpdate<Mutation$DeleteAccount>? update,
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
                 data == null ? null : _parserFn$Mutation$DeleteAccount(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationDeleteAccount,
         parserFn: _parserFn$Mutation$DeleteAccount,
       );

  final OnMutationCompleted$Mutation$DeleteAccount? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$DeleteAccount
    extends graphql.WatchQueryOptions<Mutation$DeleteAccount> {
  WatchOptions$Mutation$DeleteAccount({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$DeleteAccount? typedOptimisticResult,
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
         document: documentNodeMutationDeleteAccount,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$DeleteAccount,
       );
}

extension ClientExtension$Mutation$DeleteAccount on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$DeleteAccount>> mutate$DeleteAccount([
    Options$Mutation$DeleteAccount? options,
  ]) async => await this.mutate(options ?? Options$Mutation$DeleteAccount());

  graphql.ObservableQuery<Mutation$DeleteAccount> watchMutation$DeleteAccount([
    WatchOptions$Mutation$DeleteAccount? options,
  ]) => this.watchMutation(options ?? WatchOptions$Mutation$DeleteAccount());
}

class Mutation$DeleteAccount$HookResult {
  Mutation$DeleteAccount$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$DeleteAccount runMutation;

  final graphql.QueryResult<Mutation$DeleteAccount> result;
}

Mutation$DeleteAccount$HookResult useMutation$DeleteAccount([
  WidgetOptions$Mutation$DeleteAccount? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$DeleteAccount(),
  );
  return Mutation$DeleteAccount$HookResult(
    ({optimisticResult, typedOptimisticResult}) => result.runMutation(
      const {},
      optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
    ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$DeleteAccount> useWatchMutation$DeleteAccount([
  WatchOptions$Mutation$DeleteAccount? options,
]) => graphql_flutter.useWatchMutation(
  options ?? WatchOptions$Mutation$DeleteAccount(),
);

class WidgetOptions$Mutation$DeleteAccount
    extends graphql.MutationOptions<Mutation$DeleteAccount> {
  WidgetOptions$Mutation$DeleteAccount({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$DeleteAccount? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$DeleteAccount? onCompleted,
    graphql.OnMutationUpdate<Mutation$DeleteAccount>? update,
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
                 data == null ? null : _parserFn$Mutation$DeleteAccount(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationDeleteAccount,
         parserFn: _parserFn$Mutation$DeleteAccount,
       );

  final OnMutationCompleted$Mutation$DeleteAccount? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$DeleteAccount =
    graphql.MultiSourceResult<Mutation$DeleteAccount> Function({
      Object? optimisticResult,
      Mutation$DeleteAccount? typedOptimisticResult,
    });
typedef Builder$Mutation$DeleteAccount =
    widgets.Widget Function(
      RunMutation$Mutation$DeleteAccount,
      graphql.QueryResult<Mutation$DeleteAccount>?,
    );

class Mutation$DeleteAccount$Widget
    extends graphql_flutter.Mutation<Mutation$DeleteAccount> {
  Mutation$DeleteAccount$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$DeleteAccount? options,
    required Builder$Mutation$DeleteAccount builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$DeleteAccount(),
         builder: (run, result) => builder(
           ({optimisticResult, typedOptimisticResult}) => run(
             const {},
             optimisticResult:
                 optimisticResult ?? typedOptimisticResult?.toJson(),
           ),
           result,
         ),
       );
}

class Variables$Mutation$ChangePassword {
  factory Variables$Mutation$ChangePassword({
    required String newPassword,
    required String oldPassword,
  }) => Variables$Mutation$ChangePassword._({
    r'newPassword': newPassword,
    r'oldPassword': oldPassword,
  });

  Variables$Mutation$ChangePassword._(this._$data);

  factory Variables$Mutation$ChangePassword.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$newPassword = data['newPassword'];
    result$data['newPassword'] = (l$newPassword as String);
    final l$oldPassword = data['oldPassword'];
    result$data['oldPassword'] = (l$oldPassword as String);
    return Variables$Mutation$ChangePassword._(result$data);
  }

  Map<String, dynamic> _$data;

  String get newPassword => (_$data['newPassword'] as String);

  String get oldPassword => (_$data['oldPassword'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$newPassword = newPassword;
    result$data['newPassword'] = l$newPassword;
    final l$oldPassword = oldPassword;
    result$data['oldPassword'] = l$oldPassword;
    return result$data;
  }

  CopyWith$Variables$Mutation$ChangePassword<Variables$Mutation$ChangePassword>
  get copyWith => CopyWith$Variables$Mutation$ChangePassword(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$ChangePassword ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$newPassword = newPassword;
    final lOther$newPassword = other.newPassword;
    if (l$newPassword != lOther$newPassword) {
      return false;
    }
    final l$oldPassword = oldPassword;
    final lOther$oldPassword = other.oldPassword;
    if (l$oldPassword != lOther$oldPassword) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$newPassword = newPassword;
    final l$oldPassword = oldPassword;
    return Object.hashAll([l$newPassword, l$oldPassword]);
  }
}

abstract class CopyWith$Variables$Mutation$ChangePassword<TRes> {
  factory CopyWith$Variables$Mutation$ChangePassword(
    Variables$Mutation$ChangePassword instance,
    TRes Function(Variables$Mutation$ChangePassword) then,
  ) = _CopyWithImpl$Variables$Mutation$ChangePassword;

  factory CopyWith$Variables$Mutation$ChangePassword.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$ChangePassword;

  TRes call({String? newPassword, String? oldPassword});
}

class _CopyWithImpl$Variables$Mutation$ChangePassword<TRes>
    implements CopyWith$Variables$Mutation$ChangePassword<TRes> {
  _CopyWithImpl$Variables$Mutation$ChangePassword(this._instance, this._then);

  final Variables$Mutation$ChangePassword _instance;

  final TRes Function(Variables$Mutation$ChangePassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? newPassword = _undefined,
    Object? oldPassword = _undefined,
  }) => _then(
    Variables$Mutation$ChangePassword._({
      ..._instance._$data,
      if (newPassword != _undefined && newPassword != null)
        'newPassword': (newPassword as String),
      if (oldPassword != _undefined && oldPassword != null)
        'oldPassword': (oldPassword as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$ChangePassword<TRes>
    implements CopyWith$Variables$Mutation$ChangePassword<TRes> {
  _CopyWithStubImpl$Variables$Mutation$ChangePassword(this._res);

  TRes _res;

  call({String? newPassword, String? oldPassword}) => _res;
}

class Mutation$ChangePassword {
  Mutation$ChangePassword({
    required this.changePassword,
    this.$__typename = 'Mutation',
  });

  factory Mutation$ChangePassword.fromJson(Map<String, dynamic> json) {
    final l$changePassword = json['changePassword'];
    final l$$__typename = json['__typename'];
    return Mutation$ChangePassword(
      changePassword: (l$changePassword as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String changePassword;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$changePassword = changePassword;
    _resultData['changePassword'] = l$changePassword;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$changePassword = changePassword;
    final l$$__typename = $__typename;
    return Object.hashAll([l$changePassword, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$ChangePassword || runtimeType != other.runtimeType) {
      return false;
    }
    final l$changePassword = changePassword;
    final lOther$changePassword = other.changePassword;
    if (l$changePassword != lOther$changePassword) {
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

extension UtilityExtension$Mutation$ChangePassword on Mutation$ChangePassword {
  CopyWith$Mutation$ChangePassword<Mutation$ChangePassword> get copyWith =>
      CopyWith$Mutation$ChangePassword(this, (i) => i);
}

abstract class CopyWith$Mutation$ChangePassword<TRes> {
  factory CopyWith$Mutation$ChangePassword(
    Mutation$ChangePassword instance,
    TRes Function(Mutation$ChangePassword) then,
  ) = _CopyWithImpl$Mutation$ChangePassword;

  factory CopyWith$Mutation$ChangePassword.stub(TRes res) =
      _CopyWithStubImpl$Mutation$ChangePassword;

  TRes call({String? changePassword, String? $__typename});
}

class _CopyWithImpl$Mutation$ChangePassword<TRes>
    implements CopyWith$Mutation$ChangePassword<TRes> {
  _CopyWithImpl$Mutation$ChangePassword(this._instance, this._then);

  final Mutation$ChangePassword _instance;

  final TRes Function(Mutation$ChangePassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? changePassword = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$ChangePassword(
      changePassword: changePassword == _undefined || changePassword == null
          ? _instance.changePassword
          : (changePassword as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$ChangePassword<TRes>
    implements CopyWith$Mutation$ChangePassword<TRes> {
  _CopyWithStubImpl$Mutation$ChangePassword(this._res);

  TRes _res;

  call({String? changePassword, String? $__typename}) => _res;
}

const documentNodeMutationChangePassword = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'ChangePassword'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'newPassword')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'oldPassword')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'changePassword'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'newPassword'),
                value: VariableNode(name: NameNode(value: 'newPassword')),
              ),
              ArgumentNode(
                name: NameNode(value: 'oldPassword'),
                value: VariableNode(name: NameNode(value: 'oldPassword')),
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
Mutation$ChangePassword _parserFn$Mutation$ChangePassword(
  Map<String, dynamic> data,
) => Mutation$ChangePassword.fromJson(data);
typedef OnMutationCompleted$Mutation$ChangePassword =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$ChangePassword?);

class Options$Mutation$ChangePassword
    extends graphql.MutationOptions<Mutation$ChangePassword> {
  Options$Mutation$ChangePassword({
    String? operationName,
    required Variables$Mutation$ChangePassword variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ChangePassword? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$ChangePassword? onCompleted,
    graphql.OnMutationUpdate<Mutation$ChangePassword>? update,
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
                 data == null ? null : _parserFn$Mutation$ChangePassword(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationChangePassword,
         parserFn: _parserFn$Mutation$ChangePassword,
       );

  final OnMutationCompleted$Mutation$ChangePassword? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$ChangePassword
    extends graphql.WatchQueryOptions<Mutation$ChangePassword> {
  WatchOptions$Mutation$ChangePassword({
    String? operationName,
    required Variables$Mutation$ChangePassword variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ChangePassword? typedOptimisticResult,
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
         document: documentNodeMutationChangePassword,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$ChangePassword,
       );
}

extension ClientExtension$Mutation$ChangePassword on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$ChangePassword>> mutate$ChangePassword(
    Options$Mutation$ChangePassword options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$ChangePassword> watchMutation$ChangePassword(
    WatchOptions$Mutation$ChangePassword options,
  ) => this.watchMutation(options);
}

class Mutation$ChangePassword$HookResult {
  Mutation$ChangePassword$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$ChangePassword runMutation;

  final graphql.QueryResult<Mutation$ChangePassword> result;
}

Mutation$ChangePassword$HookResult useMutation$ChangePassword([
  WidgetOptions$Mutation$ChangePassword? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$ChangePassword(),
  );
  return Mutation$ChangePassword$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$ChangePassword>
useWatchMutation$ChangePassword(WatchOptions$Mutation$ChangePassword options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$ChangePassword
    extends graphql.MutationOptions<Mutation$ChangePassword> {
  WidgetOptions$Mutation$ChangePassword({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ChangePassword? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$ChangePassword? onCompleted,
    graphql.OnMutationUpdate<Mutation$ChangePassword>? update,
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
                 data == null ? null : _parserFn$Mutation$ChangePassword(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationChangePassword,
         parserFn: _parserFn$Mutation$ChangePassword,
       );

  final OnMutationCompleted$Mutation$ChangePassword? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$ChangePassword =
    graphql.MultiSourceResult<Mutation$ChangePassword> Function(
      Variables$Mutation$ChangePassword, {
      Object? optimisticResult,
      Mutation$ChangePassword? typedOptimisticResult,
    });
typedef Builder$Mutation$ChangePassword =
    widgets.Widget Function(
      RunMutation$Mutation$ChangePassword,
      graphql.QueryResult<Mutation$ChangePassword>?,
    );

class Mutation$ChangePassword$Widget
    extends graphql_flutter.Mutation<Mutation$ChangePassword> {
  Mutation$ChangePassword$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$ChangePassword? options,
    required Builder$Mutation$ChangePassword builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$ChangePassword(),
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

class Variables$Mutation$CreatePassword {
  factory Variables$Mutation$CreatePassword({required String password}) =>
      Variables$Mutation$CreatePassword._({r'password': password});

  Variables$Mutation$CreatePassword._(this._$data);

  factory Variables$Mutation$CreatePassword.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$password = data['password'];
    result$data['password'] = (l$password as String);
    return Variables$Mutation$CreatePassword._(result$data);
  }

  Map<String, dynamic> _$data;

  String get password => (_$data['password'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$password = password;
    result$data['password'] = l$password;
    return result$data;
  }

  CopyWith$Variables$Mutation$CreatePassword<Variables$Mutation$CreatePassword>
  get copyWith => CopyWith$Variables$Mutation$CreatePassword(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$CreatePassword ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$password = password;
    final lOther$password = other.password;
    if (l$password != lOther$password) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$password = password;
    return Object.hashAll([l$password]);
  }
}

abstract class CopyWith$Variables$Mutation$CreatePassword<TRes> {
  factory CopyWith$Variables$Mutation$CreatePassword(
    Variables$Mutation$CreatePassword instance,
    TRes Function(Variables$Mutation$CreatePassword) then,
  ) = _CopyWithImpl$Variables$Mutation$CreatePassword;

  factory CopyWith$Variables$Mutation$CreatePassword.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CreatePassword;

  TRes call({String? password});
}

class _CopyWithImpl$Variables$Mutation$CreatePassword<TRes>
    implements CopyWith$Variables$Mutation$CreatePassword<TRes> {
  _CopyWithImpl$Variables$Mutation$CreatePassword(this._instance, this._then);

  final Variables$Mutation$CreatePassword _instance;

  final TRes Function(Variables$Mutation$CreatePassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? password = _undefined}) => _then(
    Variables$Mutation$CreatePassword._({
      ..._instance._$data,
      if (password != _undefined && password != null)
        'password': (password as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$CreatePassword<TRes>
    implements CopyWith$Variables$Mutation$CreatePassword<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CreatePassword(this._res);

  TRes _res;

  call({String? password}) => _res;
}

class Mutation$CreatePassword {
  Mutation$CreatePassword({
    required this.createPassword,
    this.$__typename = 'Mutation',
  });

  factory Mutation$CreatePassword.fromJson(Map<String, dynamic> json) {
    final l$createPassword = json['createPassword'];
    final l$$__typename = json['__typename'];
    return Mutation$CreatePassword(
      createPassword: (l$createPassword as String),
      $__typename: (l$$__typename as String),
    );
  }

  final String createPassword;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createPassword = createPassword;
    _resultData['createPassword'] = l$createPassword;
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createPassword = createPassword;
    final l$$__typename = $__typename;
    return Object.hashAll([l$createPassword, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreatePassword || runtimeType != other.runtimeType) {
      return false;
    }
    final l$createPassword = createPassword;
    final lOther$createPassword = other.createPassword;
    if (l$createPassword != lOther$createPassword) {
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

extension UtilityExtension$Mutation$CreatePassword on Mutation$CreatePassword {
  CopyWith$Mutation$CreatePassword<Mutation$CreatePassword> get copyWith =>
      CopyWith$Mutation$CreatePassword(this, (i) => i);
}

abstract class CopyWith$Mutation$CreatePassword<TRes> {
  factory CopyWith$Mutation$CreatePassword(
    Mutation$CreatePassword instance,
    TRes Function(Mutation$CreatePassword) then,
  ) = _CopyWithImpl$Mutation$CreatePassword;

  factory CopyWith$Mutation$CreatePassword.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreatePassword;

  TRes call({String? createPassword, String? $__typename});
}

class _CopyWithImpl$Mutation$CreatePassword<TRes>
    implements CopyWith$Mutation$CreatePassword<TRes> {
  _CopyWithImpl$Mutation$CreatePassword(this._instance, this._then);

  final Mutation$CreatePassword _instance;

  final TRes Function(Mutation$CreatePassword) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createPassword = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreatePassword(
      createPassword: createPassword == _undefined || createPassword == null
          ? _instance.createPassword
          : (createPassword as String),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );
}

class _CopyWithStubImpl$Mutation$CreatePassword<TRes>
    implements CopyWith$Mutation$CreatePassword<TRes> {
  _CopyWithStubImpl$Mutation$CreatePassword(this._res);

  TRes _res;

  call({String? createPassword, String? $__typename}) => _res;
}

const documentNodeMutationCreatePassword = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'CreatePassword'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'password')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'createPassword'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'password'),
                value: VariableNode(name: NameNode(value: 'password')),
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
Mutation$CreatePassword _parserFn$Mutation$CreatePassword(
  Map<String, dynamic> data,
) => Mutation$CreatePassword.fromJson(data);
typedef OnMutationCompleted$Mutation$CreatePassword =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$CreatePassword?);

class Options$Mutation$CreatePassword
    extends graphql.MutationOptions<Mutation$CreatePassword> {
  Options$Mutation$CreatePassword({
    String? operationName,
    required Variables$Mutation$CreatePassword variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreatePassword? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreatePassword? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreatePassword>? update,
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
                 data == null ? null : _parserFn$Mutation$CreatePassword(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreatePassword,
         parserFn: _parserFn$Mutation$CreatePassword,
       );

  final OnMutationCompleted$Mutation$CreatePassword? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$CreatePassword
    extends graphql.WatchQueryOptions<Mutation$CreatePassword> {
  WatchOptions$Mutation$CreatePassword({
    String? operationName,
    required Variables$Mutation$CreatePassword variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreatePassword? typedOptimisticResult,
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
         document: documentNodeMutationCreatePassword,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$CreatePassword,
       );
}

extension ClientExtension$Mutation$CreatePassword on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CreatePassword>> mutate$CreatePassword(
    Options$Mutation$CreatePassword options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$CreatePassword> watchMutation$CreatePassword(
    WatchOptions$Mutation$CreatePassword options,
  ) => this.watchMutation(options);
}

class Mutation$CreatePassword$HookResult {
  Mutation$CreatePassword$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$CreatePassword runMutation;

  final graphql.QueryResult<Mutation$CreatePassword> result;
}

Mutation$CreatePassword$HookResult useMutation$CreatePassword([
  WidgetOptions$Mutation$CreatePassword? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$CreatePassword(),
  );
  return Mutation$CreatePassword$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CreatePassword>
useWatchMutation$CreatePassword(WatchOptions$Mutation$CreatePassword options) =>
    graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CreatePassword
    extends graphql.MutationOptions<Mutation$CreatePassword> {
  WidgetOptions$Mutation$CreatePassword({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreatePassword? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreatePassword? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreatePassword>? update,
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
                 data == null ? null : _parserFn$Mutation$CreatePassword(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreatePassword,
         parserFn: _parserFn$Mutation$CreatePassword,
       );

  final OnMutationCompleted$Mutation$CreatePassword? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$CreatePassword =
    graphql.MultiSourceResult<Mutation$CreatePassword> Function(
      Variables$Mutation$CreatePassword, {
      Object? optimisticResult,
      Mutation$CreatePassword? typedOptimisticResult,
    });
typedef Builder$Mutation$CreatePassword =
    widgets.Widget Function(
      RunMutation$Mutation$CreatePassword,
      graphql.QueryResult<Mutation$CreatePassword>?,
    );

class Mutation$CreatePassword$Widget
    extends graphql_flutter.Mutation<Mutation$CreatePassword> {
  Mutation$CreatePassword$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CreatePassword? options,
    required Builder$Mutation$CreatePassword builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$CreatePassword(),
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

class Variables$Mutation$UpdateMe {
  factory Variables$Mutation$UpdateMe({
    required Input$UpdateUserInput updateUserInput,
  }) => Variables$Mutation$UpdateMe._({r'updateUserInput': updateUserInput});

  Variables$Mutation$UpdateMe._(this._$data);

  factory Variables$Mutation$UpdateMe.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$updateUserInput = data['updateUserInput'];
    result$data['updateUserInput'] = Input$UpdateUserInput.fromJson(
      (l$updateUserInput as Map<String, dynamic>),
    );
    return Variables$Mutation$UpdateMe._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$UpdateUserInput get updateUserInput =>
      (_$data['updateUserInput'] as Input$UpdateUserInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$updateUserInput = updateUserInput;
    result$data['updateUserInput'] = l$updateUserInput.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$UpdateMe<Variables$Mutation$UpdateMe>
  get copyWith => CopyWith$Variables$Mutation$UpdateMe(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$UpdateMe ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateUserInput = updateUserInput;
    final lOther$updateUserInput = other.updateUserInput;
    if (l$updateUserInput != lOther$updateUserInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$updateUserInput = updateUserInput;
    return Object.hashAll([l$updateUserInput]);
  }
}

abstract class CopyWith$Variables$Mutation$UpdateMe<TRes> {
  factory CopyWith$Variables$Mutation$UpdateMe(
    Variables$Mutation$UpdateMe instance,
    TRes Function(Variables$Mutation$UpdateMe) then,
  ) = _CopyWithImpl$Variables$Mutation$UpdateMe;

  factory CopyWith$Variables$Mutation$UpdateMe.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$UpdateMe;

  TRes call({Input$UpdateUserInput? updateUserInput});
}

class _CopyWithImpl$Variables$Mutation$UpdateMe<TRes>
    implements CopyWith$Variables$Mutation$UpdateMe<TRes> {
  _CopyWithImpl$Variables$Mutation$UpdateMe(this._instance, this._then);

  final Variables$Mutation$UpdateMe _instance;

  final TRes Function(Variables$Mutation$UpdateMe) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? updateUserInput = _undefined}) => _then(
    Variables$Mutation$UpdateMe._({
      ..._instance._$data,
      if (updateUserInput != _undefined && updateUserInput != null)
        'updateUserInput': (updateUserInput as Input$UpdateUserInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$UpdateMe<TRes>
    implements CopyWith$Variables$Mutation$UpdateMe<TRes> {
  _CopyWithStubImpl$Variables$Mutation$UpdateMe(this._res);

  TRes _res;

  call({Input$UpdateUserInput? updateUserInput}) => _res;
}

class Mutation$UpdateMe {
  Mutation$UpdateMe({required this.updateMe, this.$__typename = 'Mutation'});

  factory Mutation$UpdateMe.fromJson(Map<String, dynamic> json) {
    final l$updateMe = json['updateMe'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateMe(
      updateMe: Mutation$UpdateMe$updateMe.fromJson(
        (l$updateMe as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$UpdateMe$updateMe updateMe;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$updateMe = updateMe;
    _resultData['updateMe'] = l$updateMe.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$updateMe = updateMe;
    final l$$__typename = $__typename;
    return Object.hashAll([l$updateMe, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$UpdateMe || runtimeType != other.runtimeType) {
      return false;
    }
    final l$updateMe = updateMe;
    final lOther$updateMe = other.updateMe;
    if (l$updateMe != lOther$updateMe) {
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

extension UtilityExtension$Mutation$UpdateMe on Mutation$UpdateMe {
  CopyWith$Mutation$UpdateMe<Mutation$UpdateMe> get copyWith =>
      CopyWith$Mutation$UpdateMe(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateMe<TRes> {
  factory CopyWith$Mutation$UpdateMe(
    Mutation$UpdateMe instance,
    TRes Function(Mutation$UpdateMe) then,
  ) = _CopyWithImpl$Mutation$UpdateMe;

  factory CopyWith$Mutation$UpdateMe.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateMe;

  TRes call({Mutation$UpdateMe$updateMe? updateMe, String? $__typename});
  CopyWith$Mutation$UpdateMe$updateMe<TRes> get updateMe;
}

class _CopyWithImpl$Mutation$UpdateMe<TRes>
    implements CopyWith$Mutation$UpdateMe<TRes> {
  _CopyWithImpl$Mutation$UpdateMe(this._instance, this._then);

  final Mutation$UpdateMe _instance;

  final TRes Function(Mutation$UpdateMe) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? updateMe = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$UpdateMe(
      updateMe: updateMe == _undefined || updateMe == null
          ? _instance.updateMe
          : (updateMe as Mutation$UpdateMe$updateMe),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$UpdateMe$updateMe<TRes> get updateMe {
    final local$updateMe = _instance.updateMe;
    return CopyWith$Mutation$UpdateMe$updateMe(
      local$updateMe,
      (e) => call(updateMe: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$UpdateMe<TRes>
    implements CopyWith$Mutation$UpdateMe<TRes> {
  _CopyWithStubImpl$Mutation$UpdateMe(this._res);

  TRes _res;

  call({Mutation$UpdateMe$updateMe? updateMe, String? $__typename}) => _res;

  CopyWith$Mutation$UpdateMe$updateMe<TRes> get updateMe =>
      CopyWith$Mutation$UpdateMe$updateMe.stub(_res);
}

const documentNodeMutationUpdateMe = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'UpdateMe'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'updateUserInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'UpdateUserInput'),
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
            name: NameNode(value: 'updateMe'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'updateUserInput'),
                value: VariableNode(name: NameNode(value: 'updateUserInput')),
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
Mutation$UpdateMe _parserFn$Mutation$UpdateMe(Map<String, dynamic> data) =>
    Mutation$UpdateMe.fromJson(data);
typedef OnMutationCompleted$Mutation$UpdateMe =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$UpdateMe?);

class Options$Mutation$UpdateMe
    extends graphql.MutationOptions<Mutation$UpdateMe> {
  Options$Mutation$UpdateMe({
    String? operationName,
    required Variables$Mutation$UpdateMe variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateMe? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateMe? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateMe>? update,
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
                 data == null ? null : _parserFn$Mutation$UpdateMe(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateMe,
         parserFn: _parserFn$Mutation$UpdateMe,
       );

  final OnMutationCompleted$Mutation$UpdateMe? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$UpdateMe
    extends graphql.WatchQueryOptions<Mutation$UpdateMe> {
  WatchOptions$Mutation$UpdateMe({
    String? operationName,
    required Variables$Mutation$UpdateMe variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateMe? typedOptimisticResult,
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
         document: documentNodeMutationUpdateMe,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$UpdateMe,
       );
}

extension ClientExtension$Mutation$UpdateMe on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$UpdateMe>> mutate$UpdateMe(
    Options$Mutation$UpdateMe options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$UpdateMe> watchMutation$UpdateMe(
    WatchOptions$Mutation$UpdateMe options,
  ) => this.watchMutation(options);
}

class Mutation$UpdateMe$HookResult {
  Mutation$UpdateMe$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$UpdateMe runMutation;

  final graphql.QueryResult<Mutation$UpdateMe> result;
}

Mutation$UpdateMe$HookResult useMutation$UpdateMe([
  WidgetOptions$Mutation$UpdateMe? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$UpdateMe(),
  );
  return Mutation$UpdateMe$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$UpdateMe> useWatchMutation$UpdateMe(
  WatchOptions$Mutation$UpdateMe options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$UpdateMe
    extends graphql.MutationOptions<Mutation$UpdateMe> {
  WidgetOptions$Mutation$UpdateMe({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$UpdateMe? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$UpdateMe? onCompleted,
    graphql.OnMutationUpdate<Mutation$UpdateMe>? update,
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
                 data == null ? null : _parserFn$Mutation$UpdateMe(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationUpdateMe,
         parserFn: _parserFn$Mutation$UpdateMe,
       );

  final OnMutationCompleted$Mutation$UpdateMe? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$UpdateMe =
    graphql.MultiSourceResult<Mutation$UpdateMe> Function(
      Variables$Mutation$UpdateMe, {
      Object? optimisticResult,
      Mutation$UpdateMe? typedOptimisticResult,
    });
typedef Builder$Mutation$UpdateMe =
    widgets.Widget Function(
      RunMutation$Mutation$UpdateMe,
      graphql.QueryResult<Mutation$UpdateMe>?,
    );

class Mutation$UpdateMe$Widget
    extends graphql_flutter.Mutation<Mutation$UpdateMe> {
  Mutation$UpdateMe$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$UpdateMe? options,
    required Builder$Mutation$UpdateMe builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$UpdateMe(),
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

class Mutation$UpdateMe$updateMe {
  Mutation$UpdateMe$updateMe({required this.id, this.$__typename = 'User'});

  factory Mutation$UpdateMe$updateMe.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$UpdateMe$updateMe(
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
    if (other is! Mutation$UpdateMe$updateMe ||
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

extension UtilityExtension$Mutation$UpdateMe$updateMe
    on Mutation$UpdateMe$updateMe {
  CopyWith$Mutation$UpdateMe$updateMe<Mutation$UpdateMe$updateMe>
  get copyWith => CopyWith$Mutation$UpdateMe$updateMe(this, (i) => i);
}

abstract class CopyWith$Mutation$UpdateMe$updateMe<TRes> {
  factory CopyWith$Mutation$UpdateMe$updateMe(
    Mutation$UpdateMe$updateMe instance,
    TRes Function(Mutation$UpdateMe$updateMe) then,
  ) = _CopyWithImpl$Mutation$UpdateMe$updateMe;

  factory CopyWith$Mutation$UpdateMe$updateMe.stub(TRes res) =
      _CopyWithStubImpl$Mutation$UpdateMe$updateMe;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$UpdateMe$updateMe<TRes>
    implements CopyWith$Mutation$UpdateMe$updateMe<TRes> {
  _CopyWithImpl$Mutation$UpdateMe$updateMe(this._instance, this._then);

  final Mutation$UpdateMe$updateMe _instance;

  final TRes Function(Mutation$UpdateMe$updateMe) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$UpdateMe$updateMe(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$UpdateMe$updateMe<TRes>
    implements CopyWith$Mutation$UpdateMe$updateMe<TRes> {
  _CopyWithStubImpl$Mutation$UpdateMe$updateMe(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}
