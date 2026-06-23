import '../schema.graphql.dart';
import 'dart:async';
import 'package:flutter/widgets.dart' as widgets;
import 'package:gql/ast.dart';
import 'package:graphql/client.dart' as graphql;
import 'package:graphql_flutter/graphql_flutter.dart' as graphql_flutter;

class Variables$Mutation$SendDeliveryChatMessage {
  factory Variables$Mutation$SendDeliveryChatMessage({
    required Input$DeliveryMessageInput deliveryMessageInput,
  }) => Variables$Mutation$SendDeliveryChatMessage._({
    r'deliveryMessageInput': deliveryMessageInput,
  });

  Variables$Mutation$SendDeliveryChatMessage._(this._$data);

  factory Variables$Mutation$SendDeliveryChatMessage.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$deliveryMessageInput = data['deliveryMessageInput'];
    result$data['deliveryMessageInput'] = Input$DeliveryMessageInput.fromJson(
      (l$deliveryMessageInput as Map<String, dynamic>),
    );
    return Variables$Mutation$SendDeliveryChatMessage._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$DeliveryMessageInput get deliveryMessageInput =>
      (_$data['deliveryMessageInput'] as Input$DeliveryMessageInput);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$deliveryMessageInput = deliveryMessageInput;
    result$data['deliveryMessageInput'] = l$deliveryMessageInput.toJson();
    return result$data;
  }

  CopyWith$Variables$Mutation$SendDeliveryChatMessage<
    Variables$Mutation$SendDeliveryChatMessage
  >
  get copyWith =>
      CopyWith$Variables$Mutation$SendDeliveryChatMessage(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$SendDeliveryChatMessage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$deliveryMessageInput = deliveryMessageInput;
    final lOther$deliveryMessageInput = other.deliveryMessageInput;
    if (l$deliveryMessageInput != lOther$deliveryMessageInput) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$deliveryMessageInput = deliveryMessageInput;
    return Object.hashAll([l$deliveryMessageInput]);
  }
}

abstract class CopyWith$Variables$Mutation$SendDeliveryChatMessage<TRes> {
  factory CopyWith$Variables$Mutation$SendDeliveryChatMessage(
    Variables$Mutation$SendDeliveryChatMessage instance,
    TRes Function(Variables$Mutation$SendDeliveryChatMessage) then,
  ) = _CopyWithImpl$Variables$Mutation$SendDeliveryChatMessage;

  factory CopyWith$Variables$Mutation$SendDeliveryChatMessage.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$SendDeliveryChatMessage;

  TRes call({Input$DeliveryMessageInput? deliveryMessageInput});
}

class _CopyWithImpl$Variables$Mutation$SendDeliveryChatMessage<TRes>
    implements CopyWith$Variables$Mutation$SendDeliveryChatMessage<TRes> {
  _CopyWithImpl$Variables$Mutation$SendDeliveryChatMessage(
    this._instance,
    this._then,
  );

  final Variables$Mutation$SendDeliveryChatMessage _instance;

  final TRes Function(Variables$Mutation$SendDeliveryChatMessage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? deliveryMessageInput = _undefined}) => _then(
    Variables$Mutation$SendDeliveryChatMessage._({
      ..._instance._$data,
      if (deliveryMessageInput != _undefined && deliveryMessageInput != null)
        'deliveryMessageInput':
            (deliveryMessageInput as Input$DeliveryMessageInput),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$SendDeliveryChatMessage<TRes>
    implements CopyWith$Variables$Mutation$SendDeliveryChatMessage<TRes> {
  _CopyWithStubImpl$Variables$Mutation$SendDeliveryChatMessage(this._res);

  TRes _res;

  call({Input$DeliveryMessageInput? deliveryMessageInput}) => _res;
}

class Mutation$SendDeliveryChatMessage {
  Mutation$SendDeliveryChatMessage({
    required this.sendDeliveryChatMessage,
    this.$__typename = 'Mutation',
  });

  factory Mutation$SendDeliveryChatMessage.fromJson(Map<String, dynamic> json) {
    final l$sendDeliveryChatMessage = json['sendDeliveryChatMessage'];
    final l$$__typename = json['__typename'];
    return Mutation$SendDeliveryChatMessage(
      sendDeliveryChatMessage:
          Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage.fromJson(
            (l$sendDeliveryChatMessage as Map<String, dynamic>),
          ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage
  sendDeliveryChatMessage;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$sendDeliveryChatMessage = sendDeliveryChatMessage;
    _resultData['sendDeliveryChatMessage'] = l$sendDeliveryChatMessage.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$sendDeliveryChatMessage = sendDeliveryChatMessage;
    final l$$__typename = $__typename;
    return Object.hashAll([l$sendDeliveryChatMessage, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$SendDeliveryChatMessage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$sendDeliveryChatMessage = sendDeliveryChatMessage;
    final lOther$sendDeliveryChatMessage = other.sendDeliveryChatMessage;
    if (l$sendDeliveryChatMessage != lOther$sendDeliveryChatMessage) {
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

extension UtilityExtension$Mutation$SendDeliveryChatMessage
    on Mutation$SendDeliveryChatMessage {
  CopyWith$Mutation$SendDeliveryChatMessage<Mutation$SendDeliveryChatMessage>
  get copyWith => CopyWith$Mutation$SendDeliveryChatMessage(this, (i) => i);
}

abstract class CopyWith$Mutation$SendDeliveryChatMessage<TRes> {
  factory CopyWith$Mutation$SendDeliveryChatMessage(
    Mutation$SendDeliveryChatMessage instance,
    TRes Function(Mutation$SendDeliveryChatMessage) then,
  ) = _CopyWithImpl$Mutation$SendDeliveryChatMessage;

  factory CopyWith$Mutation$SendDeliveryChatMessage.stub(TRes res) =
      _CopyWithStubImpl$Mutation$SendDeliveryChatMessage;

  TRes call({
    Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage?
    sendDeliveryChatMessage,
    String? $__typename,
  });
  CopyWith$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage<TRes>
  get sendDeliveryChatMessage;
}

class _CopyWithImpl$Mutation$SendDeliveryChatMessage<TRes>
    implements CopyWith$Mutation$SendDeliveryChatMessage<TRes> {
  _CopyWithImpl$Mutation$SendDeliveryChatMessage(this._instance, this._then);

  final Mutation$SendDeliveryChatMessage _instance;

  final TRes Function(Mutation$SendDeliveryChatMessage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? sendDeliveryChatMessage = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$SendDeliveryChatMessage(
      sendDeliveryChatMessage:
          sendDeliveryChatMessage == _undefined ||
              sendDeliveryChatMessage == null
          ? _instance.sendDeliveryChatMessage
          : (sendDeliveryChatMessage
                as Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage<TRes>
  get sendDeliveryChatMessage {
    final local$sendDeliveryChatMessage = _instance.sendDeliveryChatMessage;
    return CopyWith$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage(
      local$sendDeliveryChatMessage,
      (e) => call(sendDeliveryChatMessage: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$SendDeliveryChatMessage<TRes>
    implements CopyWith$Mutation$SendDeliveryChatMessage<TRes> {
  _CopyWithStubImpl$Mutation$SendDeliveryChatMessage(this._res);

  TRes _res;

  call({
    Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage?
    sendDeliveryChatMessage,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage<TRes>
  get sendDeliveryChatMessage =>
      CopyWith$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage.stub(
        _res,
      );
}

const documentNodeMutationSendDeliveryChatMessage = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'SendDeliveryChatMessage'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'deliveryMessageInput')),
          type: NamedTypeNode(
            name: NameNode(value: 'DeliveryMessageInput'),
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
            name: NameNode(value: 'sendDeliveryChatMessage'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'deliveryMessageInput'),
                value: VariableNode(
                  name: NameNode(value: 'deliveryMessageInput'),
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
Mutation$SendDeliveryChatMessage _parserFn$Mutation$SendDeliveryChatMessage(
  Map<String, dynamic> data,
) => Mutation$SendDeliveryChatMessage.fromJson(data);
typedef OnMutationCompleted$Mutation$SendDeliveryChatMessage =
    FutureOr<void> Function(
      Map<String, dynamic>?,
      Mutation$SendDeliveryChatMessage?,
    );

class Options$Mutation$SendDeliveryChatMessage
    extends graphql.MutationOptions<Mutation$SendDeliveryChatMessage> {
  Options$Mutation$SendDeliveryChatMessage({
    String? operationName,
    required Variables$Mutation$SendDeliveryChatMessage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$SendDeliveryChatMessage? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$SendDeliveryChatMessage? onCompleted,
    graphql.OnMutationUpdate<Mutation$SendDeliveryChatMessage>? update,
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
                     : _parserFn$Mutation$SendDeliveryChatMessage(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationSendDeliveryChatMessage,
         parserFn: _parserFn$Mutation$SendDeliveryChatMessage,
       );

  final OnMutationCompleted$Mutation$SendDeliveryChatMessage?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$SendDeliveryChatMessage
    extends graphql.WatchQueryOptions<Mutation$SendDeliveryChatMessage> {
  WatchOptions$Mutation$SendDeliveryChatMessage({
    String? operationName,
    required Variables$Mutation$SendDeliveryChatMessage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$SendDeliveryChatMessage? typedOptimisticResult,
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
         document: documentNodeMutationSendDeliveryChatMessage,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$SendDeliveryChatMessage,
       );
}

extension ClientExtension$Mutation$SendDeliveryChatMessage
    on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$SendDeliveryChatMessage>>
  mutate$SendDeliveryChatMessage(
    Options$Mutation$SendDeliveryChatMessage options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$SendDeliveryChatMessage>
  watchMutation$SendDeliveryChatMessage(
    WatchOptions$Mutation$SendDeliveryChatMessage options,
  ) => this.watchMutation(options);
}

class Mutation$SendDeliveryChatMessage$HookResult {
  Mutation$SendDeliveryChatMessage$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$SendDeliveryChatMessage runMutation;

  final graphql.QueryResult<Mutation$SendDeliveryChatMessage> result;
}

Mutation$SendDeliveryChatMessage$HookResult
useMutation$SendDeliveryChatMessage([
  WidgetOptions$Mutation$SendDeliveryChatMessage? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$SendDeliveryChatMessage(),
  );
  return Mutation$SendDeliveryChatMessage$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$SendDeliveryChatMessage>
useWatchMutation$SendDeliveryChatMessage(
  WatchOptions$Mutation$SendDeliveryChatMessage options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$SendDeliveryChatMessage
    extends graphql.MutationOptions<Mutation$SendDeliveryChatMessage> {
  WidgetOptions$Mutation$SendDeliveryChatMessage({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$SendDeliveryChatMessage? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$SendDeliveryChatMessage? onCompleted,
    graphql.OnMutationUpdate<Mutation$SendDeliveryChatMessage>? update,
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
                     : _parserFn$Mutation$SendDeliveryChatMessage(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationSendDeliveryChatMessage,
         parserFn: _parserFn$Mutation$SendDeliveryChatMessage,
       );

  final OnMutationCompleted$Mutation$SendDeliveryChatMessage?
  onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$SendDeliveryChatMessage =
    graphql.MultiSourceResult<Mutation$SendDeliveryChatMessage> Function(
      Variables$Mutation$SendDeliveryChatMessage, {
      Object? optimisticResult,
      Mutation$SendDeliveryChatMessage? typedOptimisticResult,
    });
typedef Builder$Mutation$SendDeliveryChatMessage =
    widgets.Widget Function(
      RunMutation$Mutation$SendDeliveryChatMessage,
      graphql.QueryResult<Mutation$SendDeliveryChatMessage>?,
    );

class Mutation$SendDeliveryChatMessage$Widget
    extends graphql_flutter.Mutation<Mutation$SendDeliveryChatMessage> {
  Mutation$SendDeliveryChatMessage$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$SendDeliveryChatMessage? options,
    required Builder$Mutation$SendDeliveryChatMessage builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$SendDeliveryChatMessage(),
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

class Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage {
  Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage({
    required this.id,
    this.$__typename = 'ChatMessage',
  });

  factory Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage(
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
    if (other is! Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage ||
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

extension UtilityExtension$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage
    on Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage {
  CopyWith$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage<
    Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage
  >
  get copyWith =>
      CopyWith$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage(
        this,
        (i) => i,
      );
}

abstract class CopyWith$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage<
  TRes
> {
  factory CopyWith$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage(
    Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage instance,
    TRes Function(Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage)
    then,
  ) = _CopyWithImpl$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage;

  factory CopyWith$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage<
  TRes
>
    implements
        CopyWith$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage<
          TRes
        > {
  _CopyWithImpl$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage(
    this._instance,
    this._then,
  );

  final Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage _instance;

  final TRes Function(Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage)
  _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage<
  TRes
>
    implements
        CopyWith$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage<
          TRes
        > {
  _CopyWithStubImpl$Mutation$SendDeliveryChatMessage$sendDeliveryChatMessage(
    this._res,
  );

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$ReadChatMessage {
  factory Variables$Mutation$ReadChatMessage({required String messageId}) =>
      Variables$Mutation$ReadChatMessage._({r'messageId': messageId});

  Variables$Mutation$ReadChatMessage._(this._$data);

  factory Variables$Mutation$ReadChatMessage.fromJson(
    Map<String, dynamic> data,
  ) {
    final result$data = <String, dynamic>{};
    final l$messageId = data['messageId'];
    result$data['messageId'] = (l$messageId as String);
    return Variables$Mutation$ReadChatMessage._(result$data);
  }

  Map<String, dynamic> _$data;

  String get messageId => (_$data['messageId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$messageId = messageId;
    result$data['messageId'] = l$messageId;
    return result$data;
  }

  CopyWith$Variables$Mutation$ReadChatMessage<
    Variables$Mutation$ReadChatMessage
  >
  get copyWith => CopyWith$Variables$Mutation$ReadChatMessage(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$ReadChatMessage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$messageId = messageId;
    final lOther$messageId = other.messageId;
    if (l$messageId != lOther$messageId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$messageId = messageId;
    return Object.hashAll([l$messageId]);
  }
}

abstract class CopyWith$Variables$Mutation$ReadChatMessage<TRes> {
  factory CopyWith$Variables$Mutation$ReadChatMessage(
    Variables$Mutation$ReadChatMessage instance,
    TRes Function(Variables$Mutation$ReadChatMessage) then,
  ) = _CopyWithImpl$Variables$Mutation$ReadChatMessage;

  factory CopyWith$Variables$Mutation$ReadChatMessage.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$ReadChatMessage;

  TRes call({String? messageId});
}

class _CopyWithImpl$Variables$Mutation$ReadChatMessage<TRes>
    implements CopyWith$Variables$Mutation$ReadChatMessage<TRes> {
  _CopyWithImpl$Variables$Mutation$ReadChatMessage(this._instance, this._then);

  final Variables$Mutation$ReadChatMessage _instance;

  final TRes Function(Variables$Mutation$ReadChatMessage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? messageId = _undefined}) => _then(
    Variables$Mutation$ReadChatMessage._({
      ..._instance._$data,
      if (messageId != _undefined && messageId != null)
        'messageId': (messageId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$ReadChatMessage<TRes>
    implements CopyWith$Variables$Mutation$ReadChatMessage<TRes> {
  _CopyWithStubImpl$Variables$Mutation$ReadChatMessage(this._res);

  TRes _res;

  call({String? messageId}) => _res;
}

class Mutation$ReadChatMessage {
  Mutation$ReadChatMessage({
    required this.readChatMessage,
    this.$__typename = 'Mutation',
  });

  factory Mutation$ReadChatMessage.fromJson(Map<String, dynamic> json) {
    final l$readChatMessage = json['readChatMessage'];
    final l$$__typename = json['__typename'];
    return Mutation$ReadChatMessage(
      readChatMessage: Mutation$ReadChatMessage$readChatMessage.fromJson(
        (l$readChatMessage as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$ReadChatMessage$readChatMessage readChatMessage;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$readChatMessage = readChatMessage;
    _resultData['readChatMessage'] = l$readChatMessage.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$readChatMessage = readChatMessage;
    final l$$__typename = $__typename;
    return Object.hashAll([l$readChatMessage, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$ReadChatMessage ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$readChatMessage = readChatMessage;
    final lOther$readChatMessage = other.readChatMessage;
    if (l$readChatMessage != lOther$readChatMessage) {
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

extension UtilityExtension$Mutation$ReadChatMessage
    on Mutation$ReadChatMessage {
  CopyWith$Mutation$ReadChatMessage<Mutation$ReadChatMessage> get copyWith =>
      CopyWith$Mutation$ReadChatMessage(this, (i) => i);
}

abstract class CopyWith$Mutation$ReadChatMessage<TRes> {
  factory CopyWith$Mutation$ReadChatMessage(
    Mutation$ReadChatMessage instance,
    TRes Function(Mutation$ReadChatMessage) then,
  ) = _CopyWithImpl$Mutation$ReadChatMessage;

  factory CopyWith$Mutation$ReadChatMessage.stub(TRes res) =
      _CopyWithStubImpl$Mutation$ReadChatMessage;

  TRes call({
    Mutation$ReadChatMessage$readChatMessage? readChatMessage,
    String? $__typename,
  });
  CopyWith$Mutation$ReadChatMessage$readChatMessage<TRes> get readChatMessage;
}

class _CopyWithImpl$Mutation$ReadChatMessage<TRes>
    implements CopyWith$Mutation$ReadChatMessage<TRes> {
  _CopyWithImpl$Mutation$ReadChatMessage(this._instance, this._then);

  final Mutation$ReadChatMessage _instance;

  final TRes Function(Mutation$ReadChatMessage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? readChatMessage = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$ReadChatMessage(
      readChatMessage: readChatMessage == _undefined || readChatMessage == null
          ? _instance.readChatMessage
          : (readChatMessage as Mutation$ReadChatMessage$readChatMessage),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$ReadChatMessage$readChatMessage<TRes> get readChatMessage {
    final local$readChatMessage = _instance.readChatMessage;
    return CopyWith$Mutation$ReadChatMessage$readChatMessage(
      local$readChatMessage,
      (e) => call(readChatMessage: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$ReadChatMessage<TRes>
    implements CopyWith$Mutation$ReadChatMessage<TRes> {
  _CopyWithStubImpl$Mutation$ReadChatMessage(this._res);

  TRes _res;

  call({
    Mutation$ReadChatMessage$readChatMessage? readChatMessage,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$ReadChatMessage$readChatMessage<TRes> get readChatMessage =>
      CopyWith$Mutation$ReadChatMessage$readChatMessage.stub(_res);
}

const documentNodeMutationReadChatMessage = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'ReadChatMessage'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'messageId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'readChatMessage'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'messageId'),
                value: VariableNode(name: NameNode(value: 'messageId')),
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
Mutation$ReadChatMessage _parserFn$Mutation$ReadChatMessage(
  Map<String, dynamic> data,
) => Mutation$ReadChatMessage.fromJson(data);
typedef OnMutationCompleted$Mutation$ReadChatMessage =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$ReadChatMessage?);

class Options$Mutation$ReadChatMessage
    extends graphql.MutationOptions<Mutation$ReadChatMessage> {
  Options$Mutation$ReadChatMessage({
    String? operationName,
    required Variables$Mutation$ReadChatMessage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ReadChatMessage? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$ReadChatMessage? onCompleted,
    graphql.OnMutationUpdate<Mutation$ReadChatMessage>? update,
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
                 data == null ? null : _parserFn$Mutation$ReadChatMessage(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationReadChatMessage,
         parserFn: _parserFn$Mutation$ReadChatMessage,
       );

  final OnMutationCompleted$Mutation$ReadChatMessage? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$ReadChatMessage
    extends graphql.WatchQueryOptions<Mutation$ReadChatMessage> {
  WatchOptions$Mutation$ReadChatMessage({
    String? operationName,
    required Variables$Mutation$ReadChatMessage variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ReadChatMessage? typedOptimisticResult,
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
         document: documentNodeMutationReadChatMessage,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$ReadChatMessage,
       );
}

extension ClientExtension$Mutation$ReadChatMessage on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$ReadChatMessage>> mutate$ReadChatMessage(
    Options$Mutation$ReadChatMessage options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$ReadChatMessage>
  watchMutation$ReadChatMessage(
    WatchOptions$Mutation$ReadChatMessage options,
  ) => this.watchMutation(options);
}

class Mutation$ReadChatMessage$HookResult {
  Mutation$ReadChatMessage$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$ReadChatMessage runMutation;

  final graphql.QueryResult<Mutation$ReadChatMessage> result;
}

Mutation$ReadChatMessage$HookResult useMutation$ReadChatMessage([
  WidgetOptions$Mutation$ReadChatMessage? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$ReadChatMessage(),
  );
  return Mutation$ReadChatMessage$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$ReadChatMessage>
useWatchMutation$ReadChatMessage(
  WatchOptions$Mutation$ReadChatMessage options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$ReadChatMessage
    extends graphql.MutationOptions<Mutation$ReadChatMessage> {
  WidgetOptions$Mutation$ReadChatMessage({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$ReadChatMessage? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$ReadChatMessage? onCompleted,
    graphql.OnMutationUpdate<Mutation$ReadChatMessage>? update,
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
                 data == null ? null : _parserFn$Mutation$ReadChatMessage(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationReadChatMessage,
         parserFn: _parserFn$Mutation$ReadChatMessage,
       );

  final OnMutationCompleted$Mutation$ReadChatMessage? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$ReadChatMessage =
    graphql.MultiSourceResult<Mutation$ReadChatMessage> Function(
      Variables$Mutation$ReadChatMessage, {
      Object? optimisticResult,
      Mutation$ReadChatMessage? typedOptimisticResult,
    });
typedef Builder$Mutation$ReadChatMessage =
    widgets.Widget Function(
      RunMutation$Mutation$ReadChatMessage,
      graphql.QueryResult<Mutation$ReadChatMessage>?,
    );

class Mutation$ReadChatMessage$Widget
    extends graphql_flutter.Mutation<Mutation$ReadChatMessage> {
  Mutation$ReadChatMessage$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$ReadChatMessage? options,
    required Builder$Mutation$ReadChatMessage builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$ReadChatMessage(),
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

class Mutation$ReadChatMessage$readChatMessage {
  Mutation$ReadChatMessage$readChatMessage({
    required this.id,
    this.$__typename = 'ChatMessage',
  });

  factory Mutation$ReadChatMessage$readChatMessage.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$$__typename = json['__typename'];
    return Mutation$ReadChatMessage$readChatMessage(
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
    if (other is! Mutation$ReadChatMessage$readChatMessage ||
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

extension UtilityExtension$Mutation$ReadChatMessage$readChatMessage
    on Mutation$ReadChatMessage$readChatMessage {
  CopyWith$Mutation$ReadChatMessage$readChatMessage<
    Mutation$ReadChatMessage$readChatMessage
  >
  get copyWith =>
      CopyWith$Mutation$ReadChatMessage$readChatMessage(this, (i) => i);
}

abstract class CopyWith$Mutation$ReadChatMessage$readChatMessage<TRes> {
  factory CopyWith$Mutation$ReadChatMessage$readChatMessage(
    Mutation$ReadChatMessage$readChatMessage instance,
    TRes Function(Mutation$ReadChatMessage$readChatMessage) then,
  ) = _CopyWithImpl$Mutation$ReadChatMessage$readChatMessage;

  factory CopyWith$Mutation$ReadChatMessage$readChatMessage.stub(TRes res) =
      _CopyWithStubImpl$Mutation$ReadChatMessage$readChatMessage;

  TRes call({String? id, String? $__typename});
}

class _CopyWithImpl$Mutation$ReadChatMessage$readChatMessage<TRes>
    implements CopyWith$Mutation$ReadChatMessage$readChatMessage<TRes> {
  _CopyWithImpl$Mutation$ReadChatMessage$readChatMessage(
    this._instance,
    this._then,
  );

  final Mutation$ReadChatMessage$readChatMessage _instance;

  final TRes Function(Mutation$ReadChatMessage$readChatMessage) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? id = _undefined, Object? $__typename = _undefined}) =>
      _then(
        Mutation$ReadChatMessage$readChatMessage(
          id: id == _undefined || id == null ? _instance.id : (id as String),
          $__typename: $__typename == _undefined || $__typename == null
              ? _instance.$__typename
              : ($__typename as String),
        ),
      );
}

class _CopyWithStubImpl$Mutation$ReadChatMessage$readChatMessage<TRes>
    implements CopyWith$Mutation$ReadChatMessage$readChatMessage<TRes> {
  _CopyWithStubImpl$Mutation$ReadChatMessage$readChatMessage(this._res);

  TRes _res;

  call({String? id, String? $__typename}) => _res;
}

class Variables$Mutation$CreateDm {
  factory Variables$Mutation$CreateDm({
    required String deliveryId,
    required String participantId,
  }) => Variables$Mutation$CreateDm._({
    r'deliveryId': deliveryId,
    r'participantId': participantId,
  });

  Variables$Mutation$CreateDm._(this._$data);

  factory Variables$Mutation$CreateDm.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$deliveryId = data['deliveryId'];
    result$data['deliveryId'] = (l$deliveryId as String);
    final l$participantId = data['participantId'];
    result$data['participantId'] = (l$participantId as String);
    return Variables$Mutation$CreateDm._(result$data);
  }

  Map<String, dynamic> _$data;

  String get deliveryId => (_$data['deliveryId'] as String);

  String get participantId => (_$data['participantId'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$deliveryId = deliveryId;
    result$data['deliveryId'] = l$deliveryId;
    final l$participantId = participantId;
    result$data['participantId'] = l$participantId;
    return result$data;
  }

  CopyWith$Variables$Mutation$CreateDm<Variables$Mutation$CreateDm>
  get copyWith => CopyWith$Variables$Mutation$CreateDm(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Variables$Mutation$CreateDm ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$deliveryId = deliveryId;
    final lOther$deliveryId = other.deliveryId;
    if (l$deliveryId != lOther$deliveryId) {
      return false;
    }
    final l$participantId = participantId;
    final lOther$participantId = other.participantId;
    if (l$participantId != lOther$participantId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$deliveryId = deliveryId;
    final l$participantId = participantId;
    return Object.hashAll([l$deliveryId, l$participantId]);
  }
}

abstract class CopyWith$Variables$Mutation$CreateDm<TRes> {
  factory CopyWith$Variables$Mutation$CreateDm(
    Variables$Mutation$CreateDm instance,
    TRes Function(Variables$Mutation$CreateDm) then,
  ) = _CopyWithImpl$Variables$Mutation$CreateDm;

  factory CopyWith$Variables$Mutation$CreateDm.stub(TRes res) =
      _CopyWithStubImpl$Variables$Mutation$CreateDm;

  TRes call({String? deliveryId, String? participantId});
}

class _CopyWithImpl$Variables$Mutation$CreateDm<TRes>
    implements CopyWith$Variables$Mutation$CreateDm<TRes> {
  _CopyWithImpl$Variables$Mutation$CreateDm(this._instance, this._then);

  final Variables$Mutation$CreateDm _instance;

  final TRes Function(Variables$Mutation$CreateDm) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? deliveryId = _undefined,
    Object? participantId = _undefined,
  }) => _then(
    Variables$Mutation$CreateDm._({
      ..._instance._$data,
      if (deliveryId != _undefined && deliveryId != null)
        'deliveryId': (deliveryId as String),
      if (participantId != _undefined && participantId != null)
        'participantId': (participantId as String),
    }),
  );
}

class _CopyWithStubImpl$Variables$Mutation$CreateDm<TRes>
    implements CopyWith$Variables$Mutation$CreateDm<TRes> {
  _CopyWithStubImpl$Variables$Mutation$CreateDm(this._res);

  TRes _res;

  call({String? deliveryId, String? participantId}) => _res;
}

class Mutation$CreateDm {
  Mutation$CreateDm({required this.createDm, this.$__typename = 'Mutation'});

  factory Mutation$CreateDm.fromJson(Map<String, dynamic> json) {
    final l$createDm = json['createDm'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateDm(
      createDm: Mutation$CreateDm$createDm.fromJson(
        (l$createDm as Map<String, dynamic>),
      ),
      $__typename: (l$$__typename as String),
    );
  }

  final Mutation$CreateDm$createDm createDm;

  final String $__typename;

  Map<String, dynamic> toJson() {
    final _resultData = <String, dynamic>{};
    final l$createDm = createDm;
    _resultData['createDm'] = l$createDm.toJson();
    final l$$__typename = $__typename;
    _resultData['__typename'] = l$$__typename;
    return _resultData;
  }

  @override
  int get hashCode {
    final l$createDm = createDm;
    final l$$__typename = $__typename;
    return Object.hashAll([l$createDm, l$$__typename]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreateDm || runtimeType != other.runtimeType) {
      return false;
    }
    final l$createDm = createDm;
    final lOther$createDm = other.createDm;
    if (l$createDm != lOther$createDm) {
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

extension UtilityExtension$Mutation$CreateDm on Mutation$CreateDm {
  CopyWith$Mutation$CreateDm<Mutation$CreateDm> get copyWith =>
      CopyWith$Mutation$CreateDm(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateDm<TRes> {
  factory CopyWith$Mutation$CreateDm(
    Mutation$CreateDm instance,
    TRes Function(Mutation$CreateDm) then,
  ) = _CopyWithImpl$Mutation$CreateDm;

  factory CopyWith$Mutation$CreateDm.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateDm;

  TRes call({Mutation$CreateDm$createDm? createDm, String? $__typename});
  CopyWith$Mutation$CreateDm$createDm<TRes> get createDm;
}

class _CopyWithImpl$Mutation$CreateDm<TRes>
    implements CopyWith$Mutation$CreateDm<TRes> {
  _CopyWithImpl$Mutation$CreateDm(this._instance, this._then);

  final Mutation$CreateDm _instance;

  final TRes Function(Mutation$CreateDm) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? createDm = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateDm(
      createDm: createDm == _undefined || createDm == null
          ? _instance.createDm
          : (createDm as Mutation$CreateDm$createDm),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreateDm$createDm<TRes> get createDm {
    final local$createDm = _instance.createDm;
    return CopyWith$Mutation$CreateDm$createDm(
      local$createDm,
      (e) => call(createDm: e),
    );
  }
}

class _CopyWithStubImpl$Mutation$CreateDm<TRes>
    implements CopyWith$Mutation$CreateDm<TRes> {
  _CopyWithStubImpl$Mutation$CreateDm(this._res);

  TRes _res;

  call({Mutation$CreateDm$createDm? createDm, String? $__typename}) => _res;

  CopyWith$Mutation$CreateDm$createDm<TRes> get createDm =>
      CopyWith$Mutation$CreateDm$createDm.stub(_res);
}

const documentNodeMutationCreateDm = DocumentNode(
  definitions: [
    OperationDefinitionNode(
      type: OperationType.mutation,
      name: NameNode(value: 'CreateDm'),
      variableDefinitions: [
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'deliveryId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
        VariableDefinitionNode(
          variable: VariableNode(name: NameNode(value: 'participantId')),
          type: NamedTypeNode(name: NameNode(value: 'String'), isNonNull: true),
          defaultValue: DefaultValueNode(value: null),
          directives: [],
        ),
      ],
      directives: [],
      selectionSet: SelectionSetNode(
        selections: [
          FieldNode(
            name: NameNode(value: 'createDm'),
            alias: null,
            arguments: [
              ArgumentNode(
                name: NameNode(value: 'deliveryId'),
                value: VariableNode(name: NameNode(value: 'deliveryId')),
              ),
              ArgumentNode(
                name: NameNode(value: 'participantId'),
                value: VariableNode(name: NameNode(value: 'participantId')),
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
Mutation$CreateDm _parserFn$Mutation$CreateDm(Map<String, dynamic> data) =>
    Mutation$CreateDm.fromJson(data);
typedef OnMutationCompleted$Mutation$CreateDm =
    FutureOr<void> Function(Map<String, dynamic>?, Mutation$CreateDm?);

class Options$Mutation$CreateDm
    extends graphql.MutationOptions<Mutation$CreateDm> {
  Options$Mutation$CreateDm({
    String? operationName,
    required Variables$Mutation$CreateDm variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateDm? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateDm? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateDm>? update,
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
                 data == null ? null : _parserFn$Mutation$CreateDm(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateDm,
         parserFn: _parserFn$Mutation$CreateDm,
       );

  final OnMutationCompleted$Mutation$CreateDm? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

class WatchOptions$Mutation$CreateDm
    extends graphql.WatchQueryOptions<Mutation$CreateDm> {
  WatchOptions$Mutation$CreateDm({
    String? operationName,
    required Variables$Mutation$CreateDm variables,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateDm? typedOptimisticResult,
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
         document: documentNodeMutationCreateDm,
         pollInterval: pollInterval,
         eagerlyFetchResults: eagerlyFetchResults,
         carryForwardDataOnException: carryForwardDataOnException,
         fetchResults: fetchResults,
         parserFn: _parserFn$Mutation$CreateDm,
       );
}

extension ClientExtension$Mutation$CreateDm on graphql.GraphQLClient {
  Future<graphql.QueryResult<Mutation$CreateDm>> mutate$CreateDm(
    Options$Mutation$CreateDm options,
  ) async => await this.mutate(options);

  graphql.ObservableQuery<Mutation$CreateDm> watchMutation$CreateDm(
    WatchOptions$Mutation$CreateDm options,
  ) => this.watchMutation(options);
}

class Mutation$CreateDm$HookResult {
  Mutation$CreateDm$HookResult(this.runMutation, this.result);

  final RunMutation$Mutation$CreateDm runMutation;

  final graphql.QueryResult<Mutation$CreateDm> result;
}

Mutation$CreateDm$HookResult useMutation$CreateDm([
  WidgetOptions$Mutation$CreateDm? options,
]) {
  final result = graphql_flutter.useMutation(
    options ?? WidgetOptions$Mutation$CreateDm(),
  );
  return Mutation$CreateDm$HookResult(
    (variables, {optimisticResult, typedOptimisticResult}) =>
        result.runMutation(
          variables.toJson(),
          optimisticResult: optimisticResult ?? typedOptimisticResult?.toJson(),
        ),
    result.result,
  );
}

graphql.ObservableQuery<Mutation$CreateDm> useWatchMutation$CreateDm(
  WatchOptions$Mutation$CreateDm options,
) => graphql_flutter.useWatchMutation(options);

class WidgetOptions$Mutation$CreateDm
    extends graphql.MutationOptions<Mutation$CreateDm> {
  WidgetOptions$Mutation$CreateDm({
    String? operationName,
    graphql.FetchPolicy? fetchPolicy,
    graphql.ErrorPolicy? errorPolicy,
    graphql.CacheRereadPolicy? cacheRereadPolicy,
    Object? optimisticResult,
    Mutation$CreateDm? typedOptimisticResult,
    graphql.Context? context,
    OnMutationCompleted$Mutation$CreateDm? onCompleted,
    graphql.OnMutationUpdate<Mutation$CreateDm>? update,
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
                 data == null ? null : _parserFn$Mutation$CreateDm(data),
               ),
         update: update,
         onError: onError,
         document: documentNodeMutationCreateDm,
         parserFn: _parserFn$Mutation$CreateDm,
       );

  final OnMutationCompleted$Mutation$CreateDm? onCompletedWithParsed;

  @override
  List<Object?> get properties => [
    ...super.onCompleted == null
        ? super.properties
        : super.properties.where((property) => property != onCompleted),
    onCompletedWithParsed,
  ];
}

typedef RunMutation$Mutation$CreateDm =
    graphql.MultiSourceResult<Mutation$CreateDm> Function(
      Variables$Mutation$CreateDm, {
      Object? optimisticResult,
      Mutation$CreateDm? typedOptimisticResult,
    });
typedef Builder$Mutation$CreateDm =
    widgets.Widget Function(
      RunMutation$Mutation$CreateDm,
      graphql.QueryResult<Mutation$CreateDm>?,
    );

class Mutation$CreateDm$Widget
    extends graphql_flutter.Mutation<Mutation$CreateDm> {
  Mutation$CreateDm$Widget({
    widgets.Key? key,
    WidgetOptions$Mutation$CreateDm? options,
    required Builder$Mutation$CreateDm builder,
  }) : super(
         key: key,
         options: options ?? WidgetOptions$Mutation$CreateDm(),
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

class Mutation$CreateDm$createDm {
  Mutation$CreateDm$createDm({
    required this.id,
    required this.type,
    required this.createdAt,
    required this.updatedAt,
    this.delivery,
    required this.participants,
    this.$__typename = 'ChatDM',
  });

  factory Mutation$CreateDm$createDm.fromJson(Map<String, dynamic> json) {
    final l$id = json['id'];
    final l$type = json['type'];
    final l$createdAt = json['createdAt'];
    final l$updatedAt = json['updatedAt'];
    final l$delivery = json['delivery'];
    final l$participants = json['participants'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateDm$createDm(
      id: (l$id as String),
      type: fromJson$Enum$ChatType((l$type as String)),
      createdAt: (l$createdAt as String),
      updatedAt: (l$updatedAt as String),
      delivery: l$delivery == null
          ? null
          : Mutation$CreateDm$createDm$delivery.fromJson(
              (l$delivery as Map<String, dynamic>),
            ),
      participants: (l$participants as List<dynamic>)
          .map(
            (e) => Mutation$CreateDm$createDm$participants.fromJson(
              (e as Map<String, dynamic>),
            ),
          )
          .toList(),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final Enum$ChatType type;

  final String createdAt;

  final String updatedAt;

  final Mutation$CreateDm$createDm$delivery? delivery;

  final List<Mutation$CreateDm$createDm$participants> participants;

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
    final l$$__typename = $__typename;
    return Object.hashAll([
      l$id,
      l$type,
      l$createdAt,
      l$updatedAt,
      l$delivery,
      Object.hashAll(l$participants.map((v) => v)),
      l$$__typename,
    ]);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Mutation$CreateDm$createDm ||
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
    final l$$__typename = $__typename;
    final lOther$$__typename = other.$__typename;
    if (l$$__typename != lOther$$__typename) {
      return false;
    }
    return true;
  }
}

extension UtilityExtension$Mutation$CreateDm$createDm
    on Mutation$CreateDm$createDm {
  CopyWith$Mutation$CreateDm$createDm<Mutation$CreateDm$createDm>
  get copyWith => CopyWith$Mutation$CreateDm$createDm(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateDm$createDm<TRes> {
  factory CopyWith$Mutation$CreateDm$createDm(
    Mutation$CreateDm$createDm instance,
    TRes Function(Mutation$CreateDm$createDm) then,
  ) = _CopyWithImpl$Mutation$CreateDm$createDm;

  factory CopyWith$Mutation$CreateDm$createDm.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateDm$createDm;

  TRes call({
    String? id,
    Enum$ChatType? type,
    String? createdAt,
    String? updatedAt,
    Mutation$CreateDm$createDm$delivery? delivery,
    List<Mutation$CreateDm$createDm$participants>? participants,
    String? $__typename,
  });
  CopyWith$Mutation$CreateDm$createDm$delivery<TRes> get delivery;
  TRes participants(
    Iterable<Mutation$CreateDm$createDm$participants> Function(
      Iterable<
        CopyWith$Mutation$CreateDm$createDm$participants<
          Mutation$CreateDm$createDm$participants
        >
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Mutation$CreateDm$createDm<TRes>
    implements CopyWith$Mutation$CreateDm$createDm<TRes> {
  _CopyWithImpl$Mutation$CreateDm$createDm(this._instance, this._then);

  final Mutation$CreateDm$createDm _instance;

  final TRes Function(Mutation$CreateDm$createDm) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? type = _undefined,
    Object? createdAt = _undefined,
    Object? updatedAt = _undefined,
    Object? delivery = _undefined,
    Object? participants = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateDm$createDm(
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
          : (delivery as Mutation$CreateDm$createDm$delivery?),
      participants: participants == _undefined || participants == null
          ? _instance.participants
          : (participants as List<Mutation$CreateDm$createDm$participants>),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreateDm$createDm$delivery<TRes> get delivery {
    final local$delivery = _instance.delivery;
    return local$delivery == null
        ? CopyWith$Mutation$CreateDm$createDm$delivery.stub(_then(_instance))
        : CopyWith$Mutation$CreateDm$createDm$delivery(
            local$delivery,
            (e) => call(delivery: e),
          );
  }

  TRes participants(
    Iterable<Mutation$CreateDm$createDm$participants> Function(
      Iterable<
        CopyWith$Mutation$CreateDm$createDm$participants<
          Mutation$CreateDm$createDm$participants
        >
      >,
    )
    _fn,
  ) => call(
    participants: _fn(
      _instance.participants.map(
        (e) => CopyWith$Mutation$CreateDm$createDm$participants(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Mutation$CreateDm$createDm<TRes>
    implements CopyWith$Mutation$CreateDm$createDm<TRes> {
  _CopyWithStubImpl$Mutation$CreateDm$createDm(this._res);

  TRes _res;

  call({
    String? id,
    Enum$ChatType? type,
    String? createdAt,
    String? updatedAt,
    Mutation$CreateDm$createDm$delivery? delivery,
    List<Mutation$CreateDm$createDm$participants>? participants,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CreateDm$createDm$delivery<TRes> get delivery =>
      CopyWith$Mutation$CreateDm$createDm$delivery.stub(_res);

  participants(_fn) => _res;
}

class Mutation$CreateDm$createDm$delivery {
  Mutation$CreateDm$createDm$delivery({
    required this.id,
    required this.deliveryId,
    required this.status,
    this.acceptedOffer,
    this.$__typename = 'Delivery',
  });

  factory Mutation$CreateDm$createDm$delivery.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$deliveryId = json['deliveryId'];
    final l$status = json['status'];
    final l$acceptedOffer = json['acceptedOffer'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateDm$createDm$delivery(
      id: (l$id as String),
      deliveryId: (l$deliveryId as String),
      status: fromJson$Enum$DeliveryStatus((l$status as String)),
      acceptedOffer: l$acceptedOffer == null
          ? null
          : Mutation$CreateDm$createDm$delivery$acceptedOffer.fromJson(
              (l$acceptedOffer as Map<String, dynamic>),
            ),
      $__typename: (l$$__typename as String),
    );
  }

  final String id;

  final String deliveryId;

  final Enum$DeliveryStatus status;

  final Mutation$CreateDm$createDm$delivery$acceptedOffer? acceptedOffer;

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
    if (other is! Mutation$CreateDm$createDm$delivery ||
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

extension UtilityExtension$Mutation$CreateDm$createDm$delivery
    on Mutation$CreateDm$createDm$delivery {
  CopyWith$Mutation$CreateDm$createDm$delivery<
    Mutation$CreateDm$createDm$delivery
  >
  get copyWith => CopyWith$Mutation$CreateDm$createDm$delivery(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateDm$createDm$delivery<TRes> {
  factory CopyWith$Mutation$CreateDm$createDm$delivery(
    Mutation$CreateDm$createDm$delivery instance,
    TRes Function(Mutation$CreateDm$createDm$delivery) then,
  ) = _CopyWithImpl$Mutation$CreateDm$createDm$delivery;

  factory CopyWith$Mutation$CreateDm$createDm$delivery.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateDm$createDm$delivery;

  TRes call({
    String? id,
    String? deliveryId,
    Enum$DeliveryStatus? status,
    Mutation$CreateDm$createDm$delivery$acceptedOffer? acceptedOffer,
    String? $__typename,
  });
  CopyWith$Mutation$CreateDm$createDm$delivery$acceptedOffer<TRes>
  get acceptedOffer;
}

class _CopyWithImpl$Mutation$CreateDm$createDm$delivery<TRes>
    implements CopyWith$Mutation$CreateDm$createDm$delivery<TRes> {
  _CopyWithImpl$Mutation$CreateDm$createDm$delivery(this._instance, this._then);

  final Mutation$CreateDm$createDm$delivery _instance;

  final TRes Function(Mutation$CreateDm$createDm$delivery) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? deliveryId = _undefined,
    Object? status = _undefined,
    Object? acceptedOffer = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateDm$createDm$delivery(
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
                as Mutation$CreateDm$createDm$delivery$acceptedOffer?),
      $__typename: $__typename == _undefined || $__typename == null
          ? _instance.$__typename
          : ($__typename as String),
    ),
  );

  CopyWith$Mutation$CreateDm$createDm$delivery$acceptedOffer<TRes>
  get acceptedOffer {
    final local$acceptedOffer = _instance.acceptedOffer;
    return local$acceptedOffer == null
        ? CopyWith$Mutation$CreateDm$createDm$delivery$acceptedOffer.stub(
            _then(_instance),
          )
        : CopyWith$Mutation$CreateDm$createDm$delivery$acceptedOffer(
            local$acceptedOffer,
            (e) => call(acceptedOffer: e),
          );
  }
}

class _CopyWithStubImpl$Mutation$CreateDm$createDm$delivery<TRes>
    implements CopyWith$Mutation$CreateDm$createDm$delivery<TRes> {
  _CopyWithStubImpl$Mutation$CreateDm$createDm$delivery(this._res);

  TRes _res;

  call({
    String? id,
    String? deliveryId,
    Enum$DeliveryStatus? status,
    Mutation$CreateDm$createDm$delivery$acceptedOffer? acceptedOffer,
    String? $__typename,
  }) => _res;

  CopyWith$Mutation$CreateDm$createDm$delivery$acceptedOffer<TRes>
  get acceptedOffer =>
      CopyWith$Mutation$CreateDm$createDm$delivery$acceptedOffer.stub(_res);
}

class Mutation$CreateDm$createDm$delivery$acceptedOffer {
  Mutation$CreateDm$createDm$delivery$acceptedOffer({
    required this.id,
    required this.amount,
    this.$__typename = 'Offer',
  });

  factory Mutation$CreateDm$createDm$delivery$acceptedOffer.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$amount = json['amount'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateDm$createDm$delivery$acceptedOffer(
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
    if (other is! Mutation$CreateDm$createDm$delivery$acceptedOffer ||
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

extension UtilityExtension$Mutation$CreateDm$createDm$delivery$acceptedOffer
    on Mutation$CreateDm$createDm$delivery$acceptedOffer {
  CopyWith$Mutation$CreateDm$createDm$delivery$acceptedOffer<
    Mutation$CreateDm$createDm$delivery$acceptedOffer
  >
  get copyWith => CopyWith$Mutation$CreateDm$createDm$delivery$acceptedOffer(
    this,
    (i) => i,
  );
}

abstract class CopyWith$Mutation$CreateDm$createDm$delivery$acceptedOffer<
  TRes
> {
  factory CopyWith$Mutation$CreateDm$createDm$delivery$acceptedOffer(
    Mutation$CreateDm$createDm$delivery$acceptedOffer instance,
    TRes Function(Mutation$CreateDm$createDm$delivery$acceptedOffer) then,
  ) = _CopyWithImpl$Mutation$CreateDm$createDm$delivery$acceptedOffer;

  factory CopyWith$Mutation$CreateDm$createDm$delivery$acceptedOffer.stub(
    TRes res,
  ) = _CopyWithStubImpl$Mutation$CreateDm$createDm$delivery$acceptedOffer;

  TRes call({String? id, String? amount, String? $__typename});
}

class _CopyWithImpl$Mutation$CreateDm$createDm$delivery$acceptedOffer<TRes>
    implements
        CopyWith$Mutation$CreateDm$createDm$delivery$acceptedOffer<TRes> {
  _CopyWithImpl$Mutation$CreateDm$createDm$delivery$acceptedOffer(
    this._instance,
    this._then,
  );

  final Mutation$CreateDm$createDm$delivery$acceptedOffer _instance;

  final TRes Function(Mutation$CreateDm$createDm$delivery$acceptedOffer) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? amount = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateDm$createDm$delivery$acceptedOffer(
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

class _CopyWithStubImpl$Mutation$CreateDm$createDm$delivery$acceptedOffer<TRes>
    implements
        CopyWith$Mutation$CreateDm$createDm$delivery$acceptedOffer<TRes> {
  _CopyWithStubImpl$Mutation$CreateDm$createDm$delivery$acceptedOffer(
    this._res,
  );

  TRes _res;

  call({String? id, String? amount, String? $__typename}) => _res;
}

class Mutation$CreateDm$createDm$participants {
  Mutation$CreateDm$createDm$participants({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    this.$__typename = 'User',
  });

  factory Mutation$CreateDm$createDm$participants.fromJson(
    Map<String, dynamic> json,
  ) {
    final l$id = json['id'];
    final l$email = json['email'];
    final l$firstName = json['firstName'];
    final l$lastName = json['lastName'];
    final l$phoneNumber = json['phoneNumber'];
    final l$$__typename = json['__typename'];
    return Mutation$CreateDm$createDm$participants(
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
    if (other is! Mutation$CreateDm$createDm$participants ||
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

extension UtilityExtension$Mutation$CreateDm$createDm$participants
    on Mutation$CreateDm$createDm$participants {
  CopyWith$Mutation$CreateDm$createDm$participants<
    Mutation$CreateDm$createDm$participants
  >
  get copyWith =>
      CopyWith$Mutation$CreateDm$createDm$participants(this, (i) => i);
}

abstract class CopyWith$Mutation$CreateDm$createDm$participants<TRes> {
  factory CopyWith$Mutation$CreateDm$createDm$participants(
    Mutation$CreateDm$createDm$participants instance,
    TRes Function(Mutation$CreateDm$createDm$participants) then,
  ) = _CopyWithImpl$Mutation$CreateDm$createDm$participants;

  factory CopyWith$Mutation$CreateDm$createDm$participants.stub(TRes res) =
      _CopyWithStubImpl$Mutation$CreateDm$createDm$participants;

  TRes call({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? $__typename,
  });
}

class _CopyWithImpl$Mutation$CreateDm$createDm$participants<TRes>
    implements CopyWith$Mutation$CreateDm$createDm$participants<TRes> {
  _CopyWithImpl$Mutation$CreateDm$createDm$participants(
    this._instance,
    this._then,
  );

  final Mutation$CreateDm$createDm$participants _instance;

  final TRes Function(Mutation$CreateDm$createDm$participants) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? id = _undefined,
    Object? email = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? phoneNumber = _undefined,
    Object? $__typename = _undefined,
  }) => _then(
    Mutation$CreateDm$createDm$participants(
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

class _CopyWithStubImpl$Mutation$CreateDm$createDm$participants<TRes>
    implements CopyWith$Mutation$CreateDm$createDm$participants<TRes> {
  _CopyWithStubImpl$Mutation$CreateDm$createDm$participants(this._res);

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
