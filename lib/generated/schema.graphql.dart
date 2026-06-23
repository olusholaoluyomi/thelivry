class Input$AttachmentInput {
  factory Input$AttachmentInput({
    required List<String> fileUrl,
    required Enum$ChatAttachmentType type,
  }) => Input$AttachmentInput._({r'fileUrl': fileUrl, r'type': type});

  Input$AttachmentInput._(this._$data);

  factory Input$AttachmentInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$fileUrl = data['fileUrl'];
    result$data['fileUrl'] = (l$fileUrl as List<dynamic>)
        .map((e) => (e as String))
        .toList();
    final l$type = data['type'];
    result$data['type'] = fromJson$Enum$ChatAttachmentType((l$type as String));
    return Input$AttachmentInput._(result$data);
  }

  Map<String, dynamic> _$data;

  List<String> get fileUrl => (_$data['fileUrl'] as List<String>);

  Enum$ChatAttachmentType get type =>
      (_$data['type'] as Enum$ChatAttachmentType);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$fileUrl = fileUrl;
    result$data['fileUrl'] = l$fileUrl.map((e) => e).toList();
    final l$type = type;
    result$data['type'] = toJson$Enum$ChatAttachmentType(l$type);
    return result$data;
  }

  CopyWith$Input$AttachmentInput<Input$AttachmentInput> get copyWith =>
      CopyWith$Input$AttachmentInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$AttachmentInput || runtimeType != other.runtimeType) {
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
    return true;
  }

  @override
  int get hashCode {
    final l$fileUrl = fileUrl;
    final l$type = type;
    return Object.hashAll([Object.hashAll(l$fileUrl.map((v) => v)), l$type]);
  }
}

abstract class CopyWith$Input$AttachmentInput<TRes> {
  factory CopyWith$Input$AttachmentInput(
    Input$AttachmentInput instance,
    TRes Function(Input$AttachmentInput) then,
  ) = _CopyWithImpl$Input$AttachmentInput;

  factory CopyWith$Input$AttachmentInput.stub(TRes res) =
      _CopyWithStubImpl$Input$AttachmentInput;

  TRes call({List<String>? fileUrl, Enum$ChatAttachmentType? type});
}

class _CopyWithImpl$Input$AttachmentInput<TRes>
    implements CopyWith$Input$AttachmentInput<TRes> {
  _CopyWithImpl$Input$AttachmentInput(this._instance, this._then);

  final Input$AttachmentInput _instance;

  final TRes Function(Input$AttachmentInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? fileUrl = _undefined, Object? type = _undefined}) => _then(
    Input$AttachmentInput._({
      ..._instance._$data,
      if (fileUrl != _undefined && fileUrl != null)
        'fileUrl': (fileUrl as List<String>),
      if (type != _undefined && type != null)
        'type': (type as Enum$ChatAttachmentType),
    }),
  );
}

class _CopyWithStubImpl$Input$AttachmentInput<TRes>
    implements CopyWith$Input$AttachmentInput<TRes> {
  _CopyWithStubImpl$Input$AttachmentInput(this._res);

  TRes _res;

  call({List<String>? fileUrl, Enum$ChatAttachmentType? type}) => _res;
}

class Input$AvailabilityInput {
  factory Input$AvailabilityInput({
    required String day,
    required List<Input$AvailabilityTimeInput> time,
  }) => Input$AvailabilityInput._({r'day': day, r'time': time});

  Input$AvailabilityInput._(this._$data);

  factory Input$AvailabilityInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$day = data['day'];
    result$data['day'] = (l$day as String);
    final l$time = data['time'];
    result$data['time'] = (l$time as List<dynamic>)
        .map(
          (e) =>
              Input$AvailabilityTimeInput.fromJson((e as Map<String, dynamic>)),
        )
        .toList();
    return Input$AvailabilityInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get day => (_$data['day'] as String);

  List<Input$AvailabilityTimeInput> get time =>
      (_$data['time'] as List<Input$AvailabilityTimeInput>);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$day = day;
    result$data['day'] = l$day;
    final l$time = time;
    result$data['time'] = l$time.map((e) => e.toJson()).toList();
    return result$data;
  }

  CopyWith$Input$AvailabilityInput<Input$AvailabilityInput> get copyWith =>
      CopyWith$Input$AvailabilityInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$AvailabilityInput || runtimeType != other.runtimeType) {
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
    return true;
  }

  @override
  int get hashCode {
    final l$day = day;
    final l$time = time;
    return Object.hashAll([l$day, Object.hashAll(l$time.map((v) => v))]);
  }
}

abstract class CopyWith$Input$AvailabilityInput<TRes> {
  factory CopyWith$Input$AvailabilityInput(
    Input$AvailabilityInput instance,
    TRes Function(Input$AvailabilityInput) then,
  ) = _CopyWithImpl$Input$AvailabilityInput;

  factory CopyWith$Input$AvailabilityInput.stub(TRes res) =
      _CopyWithStubImpl$Input$AvailabilityInput;

  TRes call({String? day, List<Input$AvailabilityTimeInput>? time});
  TRes time(
    Iterable<Input$AvailabilityTimeInput> Function(
      Iterable<
        CopyWith$Input$AvailabilityTimeInput<Input$AvailabilityTimeInput>
      >,
    )
    _fn,
  );
}

class _CopyWithImpl$Input$AvailabilityInput<TRes>
    implements CopyWith$Input$AvailabilityInput<TRes> {
  _CopyWithImpl$Input$AvailabilityInput(this._instance, this._then);

  final Input$AvailabilityInput _instance;

  final TRes Function(Input$AvailabilityInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? day = _undefined, Object? time = _undefined}) => _then(
    Input$AvailabilityInput._({
      ..._instance._$data,
      if (day != _undefined && day != null) 'day': (day as String),
      if (time != _undefined && time != null)
        'time': (time as List<Input$AvailabilityTimeInput>),
    }),
  );

  TRes time(
    Iterable<Input$AvailabilityTimeInput> Function(
      Iterable<
        CopyWith$Input$AvailabilityTimeInput<Input$AvailabilityTimeInput>
      >,
    )
    _fn,
  ) => call(
    time: _fn(
      _instance.time.map(
        (e) => CopyWith$Input$AvailabilityTimeInput(e, (i) => i),
      ),
    ).toList(),
  );
}

class _CopyWithStubImpl$Input$AvailabilityInput<TRes>
    implements CopyWith$Input$AvailabilityInput<TRes> {
  _CopyWithStubImpl$Input$AvailabilityInput(this._res);

  TRes _res;

  call({String? day, List<Input$AvailabilityTimeInput>? time}) => _res;

  time(_fn) => _res;
}

class Input$AvailabilityTimeInput {
  factory Input$AvailabilityTimeInput({
    required String from,
    required String to,
  }) => Input$AvailabilityTimeInput._({r'from': from, r'to': to});

  Input$AvailabilityTimeInput._(this._$data);

  factory Input$AvailabilityTimeInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$from = data['from'];
    result$data['from'] = (l$from as String);
    final l$to = data['to'];
    result$data['to'] = (l$to as String);
    return Input$AvailabilityTimeInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get from => (_$data['from'] as String);

  String get to => (_$data['to'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$from = from;
    result$data['from'] = l$from;
    final l$to = to;
    result$data['to'] = l$to;
    return result$data;
  }

  CopyWith$Input$AvailabilityTimeInput<Input$AvailabilityTimeInput>
  get copyWith => CopyWith$Input$AvailabilityTimeInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$AvailabilityTimeInput ||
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
    return true;
  }

  @override
  int get hashCode {
    final l$from = from;
    final l$to = to;
    return Object.hashAll([l$from, l$to]);
  }
}

abstract class CopyWith$Input$AvailabilityTimeInput<TRes> {
  factory CopyWith$Input$AvailabilityTimeInput(
    Input$AvailabilityTimeInput instance,
    TRes Function(Input$AvailabilityTimeInput) then,
  ) = _CopyWithImpl$Input$AvailabilityTimeInput;

  factory CopyWith$Input$AvailabilityTimeInput.stub(TRes res) =
      _CopyWithStubImpl$Input$AvailabilityTimeInput;

  TRes call({String? from, String? to});
}

class _CopyWithImpl$Input$AvailabilityTimeInput<TRes>
    implements CopyWith$Input$AvailabilityTimeInput<TRes> {
  _CopyWithImpl$Input$AvailabilityTimeInput(this._instance, this._then);

  final Input$AvailabilityTimeInput _instance;

  final TRes Function(Input$AvailabilityTimeInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? from = _undefined, Object? to = _undefined}) => _then(
    Input$AvailabilityTimeInput._({
      ..._instance._$data,
      if (from != _undefined && from != null) 'from': (from as String),
      if (to != _undefined && to != null) 'to': (to as String),
    }),
  );
}

class _CopyWithStubImpl$Input$AvailabilityTimeInput<TRes>
    implements CopyWith$Input$AvailabilityTimeInput<TRes> {
  _CopyWithStubImpl$Input$AvailabilityTimeInput(this._res);

  TRes _res;

  call({String? from, String? to}) => _res;
}

class Input$CreateDeliveryInput {
  factory Input$CreateDeliveryInput({
    required Input$LocationInput dropOff,
    List<Input$PackageInput>? packages,
    Input$LocationInput? pickUp,
    Input$RecipientInput? recipient,
    Enum$DeliveryStatus? status,
    List<Input$StopInput>? stops,
    Enum$DeliveryType? type,
  }) => Input$CreateDeliveryInput._({
    r'dropOff': dropOff,
    if (packages != null) r'packages': packages,
    if (pickUp != null) r'pickUp': pickUp,
    if (recipient != null) r'recipient': recipient,
    if (status != null) r'status': status,
    if (stops != null) r'stops': stops,
    if (type != null) r'type': type,
  });

  Input$CreateDeliveryInput._(this._$data);

  factory Input$CreateDeliveryInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$dropOff = data['dropOff'];
    result$data['dropOff'] = Input$LocationInput.fromJson(
      (l$dropOff as Map<String, dynamic>),
    );
    if (data.containsKey('packages')) {
      final l$packages = data['packages'];
      result$data['packages'] = (l$packages as List<dynamic>?)
          ?.map((e) => Input$PackageInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('pickUp')) {
      final l$pickUp = data['pickUp'];
      result$data['pickUp'] = l$pickUp == null
          ? null
          : Input$LocationInput.fromJson((l$pickUp as Map<String, dynamic>));
    }
    if (data.containsKey('recipient')) {
      final l$recipient = data['recipient'];
      result$data['recipient'] = l$recipient == null
          ? null
          : Input$RecipientInput.fromJson(
              (l$recipient as Map<String, dynamic>),
            );
    }
    if (data.containsKey('status')) {
      final l$status = data['status'];
      result$data['status'] = l$status == null
          ? null
          : fromJson$Enum$DeliveryStatus((l$status as String));
    }
    if (data.containsKey('stops')) {
      final l$stops = data['stops'];
      result$data['stops'] = (l$stops as List<dynamic>?)
          ?.map((e) => Input$StopInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('type')) {
      final l$type = data['type'];
      result$data['type'] = l$type == null
          ? null
          : fromJson$Enum$DeliveryType((l$type as String));
    }
    return Input$CreateDeliveryInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$LocationInput get dropOff => (_$data['dropOff'] as Input$LocationInput);

  List<Input$PackageInput>? get packages =>
      (_$data['packages'] as List<Input$PackageInput>?);

  Input$LocationInput? get pickUp => (_$data['pickUp'] as Input$LocationInput?);

  Input$RecipientInput? get recipient =>
      (_$data['recipient'] as Input$RecipientInput?);

  Enum$DeliveryStatus? get status => (_$data['status'] as Enum$DeliveryStatus?);

  List<Input$StopInput>? get stops =>
      (_$data['stops'] as List<Input$StopInput>?);

  Enum$DeliveryType? get type => (_$data['type'] as Enum$DeliveryType?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$dropOff = dropOff;
    result$data['dropOff'] = l$dropOff.toJson();
    if (_$data.containsKey('packages')) {
      final l$packages = packages;
      result$data['packages'] = l$packages?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('pickUp')) {
      final l$pickUp = pickUp;
      result$data['pickUp'] = l$pickUp?.toJson();
    }
    if (_$data.containsKey('recipient')) {
      final l$recipient = recipient;
      result$data['recipient'] = l$recipient?.toJson();
    }
    if (_$data.containsKey('status')) {
      final l$status = status;
      result$data['status'] = l$status == null
          ? null
          : toJson$Enum$DeliveryStatus(l$status);
    }
    if (_$data.containsKey('stops')) {
      final l$stops = stops;
      result$data['stops'] = l$stops?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('type')) {
      final l$type = type;
      result$data['type'] = l$type == null
          ? null
          : toJson$Enum$DeliveryType(l$type);
    }
    return result$data;
  }

  CopyWith$Input$CreateDeliveryInput<Input$CreateDeliveryInput> get copyWith =>
      CopyWith$Input$CreateDeliveryInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$CreateDeliveryInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$dropOff = dropOff;
    final lOther$dropOff = other.dropOff;
    if (l$dropOff != lOther$dropOff) {
      return false;
    }
    final l$packages = packages;
    final lOther$packages = other.packages;
    if (_$data.containsKey('packages') !=
        other._$data.containsKey('packages')) {
      return false;
    }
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
    final l$pickUp = pickUp;
    final lOther$pickUp = other.pickUp;
    if (_$data.containsKey('pickUp') != other._$data.containsKey('pickUp')) {
      return false;
    }
    if (l$pickUp != lOther$pickUp) {
      return false;
    }
    final l$recipient = recipient;
    final lOther$recipient = other.recipient;
    if (_$data.containsKey('recipient') !=
        other._$data.containsKey('recipient')) {
      return false;
    }
    if (l$recipient != lOther$recipient) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (_$data.containsKey('status') != other._$data.containsKey('status')) {
      return false;
    }
    if (l$status != lOther$status) {
      return false;
    }
    final l$stops = stops;
    final lOther$stops = other.stops;
    if (_$data.containsKey('stops') != other._$data.containsKey('stops')) {
      return false;
    }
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
    final l$type = type;
    final lOther$type = other.type;
    if (_$data.containsKey('type') != other._$data.containsKey('type')) {
      return false;
    }
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$dropOff = dropOff;
    final l$packages = packages;
    final l$pickUp = pickUp;
    final l$recipient = recipient;
    final l$status = status;
    final l$stops = stops;
    final l$type = type;
    return Object.hashAll([
      l$dropOff,
      _$data.containsKey('packages')
          ? l$packages == null
                ? null
                : Object.hashAll(l$packages.map((v) => v))
          : const {},
      _$data.containsKey('pickUp') ? l$pickUp : const {},
      _$data.containsKey('recipient') ? l$recipient : const {},
      _$data.containsKey('status') ? l$status : const {},
      _$data.containsKey('stops')
          ? l$stops == null
                ? null
                : Object.hashAll(l$stops.map((v) => v))
          : const {},
      _$data.containsKey('type') ? l$type : const {},
    ]);
  }
}

abstract class CopyWith$Input$CreateDeliveryInput<TRes> {
  factory CopyWith$Input$CreateDeliveryInput(
    Input$CreateDeliveryInput instance,
    TRes Function(Input$CreateDeliveryInput) then,
  ) = _CopyWithImpl$Input$CreateDeliveryInput;

  factory CopyWith$Input$CreateDeliveryInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CreateDeliveryInput;

  TRes call({
    Input$LocationInput? dropOff,
    List<Input$PackageInput>? packages,
    Input$LocationInput? pickUp,
    Input$RecipientInput? recipient,
    Enum$DeliveryStatus? status,
    List<Input$StopInput>? stops,
    Enum$DeliveryType? type,
  });
  CopyWith$Input$LocationInput<TRes> get dropOff;
  TRes packages(
    Iterable<Input$PackageInput>? Function(
      Iterable<CopyWith$Input$PackageInput<Input$PackageInput>>?,
    )
    _fn,
  );
  CopyWith$Input$LocationInput<TRes> get pickUp;
  CopyWith$Input$RecipientInput<TRes> get recipient;
  TRes stops(
    Iterable<Input$StopInput>? Function(
      Iterable<CopyWith$Input$StopInput<Input$StopInput>>?,
    )
    _fn,
  );
}

class _CopyWithImpl$Input$CreateDeliveryInput<TRes>
    implements CopyWith$Input$CreateDeliveryInput<TRes> {
  _CopyWithImpl$Input$CreateDeliveryInput(this._instance, this._then);

  final Input$CreateDeliveryInput _instance;

  final TRes Function(Input$CreateDeliveryInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? dropOff = _undefined,
    Object? packages = _undefined,
    Object? pickUp = _undefined,
    Object? recipient = _undefined,
    Object? status = _undefined,
    Object? stops = _undefined,
    Object? type = _undefined,
  }) => _then(
    Input$CreateDeliveryInput._({
      ..._instance._$data,
      if (dropOff != _undefined && dropOff != null)
        'dropOff': (dropOff as Input$LocationInput),
      if (packages != _undefined)
        'packages': (packages as List<Input$PackageInput>?),
      if (pickUp != _undefined) 'pickUp': (pickUp as Input$LocationInput?),
      if (recipient != _undefined)
        'recipient': (recipient as Input$RecipientInput?),
      if (status != _undefined) 'status': (status as Enum$DeliveryStatus?),
      if (stops != _undefined) 'stops': (stops as List<Input$StopInput>?),
      if (type != _undefined) 'type': (type as Enum$DeliveryType?),
    }),
  );

  CopyWith$Input$LocationInput<TRes> get dropOff {
    final local$dropOff = _instance.dropOff;
    return CopyWith$Input$LocationInput(local$dropOff, (e) => call(dropOff: e));
  }

  TRes packages(
    Iterable<Input$PackageInput>? Function(
      Iterable<CopyWith$Input$PackageInput<Input$PackageInput>>?,
    )
    _fn,
  ) => call(
    packages: _fn(
      _instance.packages?.map((e) => CopyWith$Input$PackageInput(e, (i) => i)),
    )?.toList(),
  );

  CopyWith$Input$LocationInput<TRes> get pickUp {
    final local$pickUp = _instance.pickUp;
    return local$pickUp == null
        ? CopyWith$Input$LocationInput.stub(_then(_instance))
        : CopyWith$Input$LocationInput(local$pickUp, (e) => call(pickUp: e));
  }

  CopyWith$Input$RecipientInput<TRes> get recipient {
    final local$recipient = _instance.recipient;
    return local$recipient == null
        ? CopyWith$Input$RecipientInput.stub(_then(_instance))
        : CopyWith$Input$RecipientInput(
            local$recipient,
            (e) => call(recipient: e),
          );
  }

  TRes stops(
    Iterable<Input$StopInput>? Function(
      Iterable<CopyWith$Input$StopInput<Input$StopInput>>?,
    )
    _fn,
  ) => call(
    stops: _fn(
      _instance.stops?.map((e) => CopyWith$Input$StopInput(e, (i) => i)),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Input$CreateDeliveryInput<TRes>
    implements CopyWith$Input$CreateDeliveryInput<TRes> {
  _CopyWithStubImpl$Input$CreateDeliveryInput(this._res);

  TRes _res;

  call({
    Input$LocationInput? dropOff,
    List<Input$PackageInput>? packages,
    Input$LocationInput? pickUp,
    Input$RecipientInput? recipient,
    Enum$DeliveryStatus? status,
    List<Input$StopInput>? stops,
    Enum$DeliveryType? type,
  }) => _res;

  CopyWith$Input$LocationInput<TRes> get dropOff =>
      CopyWith$Input$LocationInput.stub(_res);

  packages(_fn) => _res;

  CopyWith$Input$LocationInput<TRes> get pickUp =>
      CopyWith$Input$LocationInput.stub(_res);

  CopyWith$Input$RecipientInput<TRes> get recipient =>
      CopyWith$Input$RecipientInput.stub(_res);

  stops(_fn) => _res;
}

class Input$CreateKycInput {
  factory Input$CreateKycInput({
    required String expiryDate,
    required String idNumber,
    required String issueDate,
    required List<String> photoUrl,
    required Enum$IDType type,
  }) => Input$CreateKycInput._({
    r'expiryDate': expiryDate,
    r'idNumber': idNumber,
    r'issueDate': issueDate,
    r'photoUrl': photoUrl,
    r'type': type,
  });

  Input$CreateKycInput._(this._$data);

  factory Input$CreateKycInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$expiryDate = data['expiryDate'];
    result$data['expiryDate'] = (l$expiryDate as String);
    final l$idNumber = data['idNumber'];
    result$data['idNumber'] = (l$idNumber as String);
    final l$issueDate = data['issueDate'];
    result$data['issueDate'] = (l$issueDate as String);
    final l$photoUrl = data['photoUrl'];
    result$data['photoUrl'] = (l$photoUrl as List<dynamic>)
        .map((e) => (e as String))
        .toList();
    final l$type = data['type'];
    result$data['type'] = fromJson$Enum$IDType((l$type as String));
    return Input$CreateKycInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get expiryDate => (_$data['expiryDate'] as String);

  String get idNumber => (_$data['idNumber'] as String);

  String get issueDate => (_$data['issueDate'] as String);

  List<String> get photoUrl => (_$data['photoUrl'] as List<String>);

  Enum$IDType get type => (_$data['type'] as Enum$IDType);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$expiryDate = expiryDate;
    result$data['expiryDate'] = l$expiryDate;
    final l$idNumber = idNumber;
    result$data['idNumber'] = l$idNumber;
    final l$issueDate = issueDate;
    result$data['issueDate'] = l$issueDate;
    final l$photoUrl = photoUrl;
    result$data['photoUrl'] = l$photoUrl.map((e) => e).toList();
    final l$type = type;
    result$data['type'] = toJson$Enum$IDType(l$type);
    return result$data;
  }

  CopyWith$Input$CreateKycInput<Input$CreateKycInput> get copyWith =>
      CopyWith$Input$CreateKycInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$CreateKycInput || runtimeType != other.runtimeType) {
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
    return true;
  }

  @override
  int get hashCode {
    final l$expiryDate = expiryDate;
    final l$idNumber = idNumber;
    final l$issueDate = issueDate;
    final l$photoUrl = photoUrl;
    final l$type = type;
    return Object.hashAll([
      l$expiryDate,
      l$idNumber,
      l$issueDate,
      Object.hashAll(l$photoUrl.map((v) => v)),
      l$type,
    ]);
  }
}

abstract class CopyWith$Input$CreateKycInput<TRes> {
  factory CopyWith$Input$CreateKycInput(
    Input$CreateKycInput instance,
    TRes Function(Input$CreateKycInput) then,
  ) = _CopyWithImpl$Input$CreateKycInput;

  factory CopyWith$Input$CreateKycInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CreateKycInput;

  TRes call({
    String? expiryDate,
    String? idNumber,
    String? issueDate,
    List<String>? photoUrl,
    Enum$IDType? type,
  });
}

class _CopyWithImpl$Input$CreateKycInput<TRes>
    implements CopyWith$Input$CreateKycInput<TRes> {
  _CopyWithImpl$Input$CreateKycInput(this._instance, this._then);

  final Input$CreateKycInput _instance;

  final TRes Function(Input$CreateKycInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? expiryDate = _undefined,
    Object? idNumber = _undefined,
    Object? issueDate = _undefined,
    Object? photoUrl = _undefined,
    Object? type = _undefined,
  }) => _then(
    Input$CreateKycInput._({
      ..._instance._$data,
      if (expiryDate != _undefined && expiryDate != null)
        'expiryDate': (expiryDate as String),
      if (idNumber != _undefined && idNumber != null)
        'idNumber': (idNumber as String),
      if (issueDate != _undefined && issueDate != null)
        'issueDate': (issueDate as String),
      if (photoUrl != _undefined && photoUrl != null)
        'photoUrl': (photoUrl as List<String>),
      if (type != _undefined && type != null) 'type': (type as Enum$IDType),
    }),
  );
}

class _CopyWithStubImpl$Input$CreateKycInput<TRes>
    implements CopyWith$Input$CreateKycInput<TRes> {
  _CopyWithStubImpl$Input$CreateKycInput(this._res);

  TRes _res;

  call({
    String? expiryDate,
    String? idNumber,
    String? issueDate,
    List<String>? photoUrl,
    Enum$IDType? type,
  }) => _res;
}

class Input$CreateOfferInput {
  factory Input$CreateOfferInput({
    required String amount,
    required String delivery,
  }) => Input$CreateOfferInput._({r'amount': amount, r'delivery': delivery});

  Input$CreateOfferInput._(this._$data);

  factory Input$CreateOfferInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$amount = data['amount'];
    result$data['amount'] = (l$amount as String);
    final l$delivery = data['delivery'];
    result$data['delivery'] = (l$delivery as String);
    return Input$CreateOfferInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get amount => (_$data['amount'] as String);

  String get delivery => (_$data['delivery'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$amount = amount;
    result$data['amount'] = l$amount;
    final l$delivery = delivery;
    result$data['delivery'] = l$delivery;
    return result$data;
  }

  CopyWith$Input$CreateOfferInput<Input$CreateOfferInput> get copyWith =>
      CopyWith$Input$CreateOfferInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$CreateOfferInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$amount = amount;
    final lOther$amount = other.amount;
    if (l$amount != lOther$amount) {
      return false;
    }
    final l$delivery = delivery;
    final lOther$delivery = other.delivery;
    if (l$delivery != lOther$delivery) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$amount = amount;
    final l$delivery = delivery;
    return Object.hashAll([l$amount, l$delivery]);
  }
}

abstract class CopyWith$Input$CreateOfferInput<TRes> {
  factory CopyWith$Input$CreateOfferInput(
    Input$CreateOfferInput instance,
    TRes Function(Input$CreateOfferInput) then,
  ) = _CopyWithImpl$Input$CreateOfferInput;

  factory CopyWith$Input$CreateOfferInput.stub(TRes res) =
      _CopyWithStubImpl$Input$CreateOfferInput;

  TRes call({String? amount, String? delivery});
}

class _CopyWithImpl$Input$CreateOfferInput<TRes>
    implements CopyWith$Input$CreateOfferInput<TRes> {
  _CopyWithImpl$Input$CreateOfferInput(this._instance, this._then);

  final Input$CreateOfferInput _instance;

  final TRes Function(Input$CreateOfferInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? amount = _undefined, Object? delivery = _undefined}) =>
      _then(
        Input$CreateOfferInput._({
          ..._instance._$data,
          if (amount != _undefined && amount != null)
            'amount': (amount as String),
          if (delivery != _undefined && delivery != null)
            'delivery': (delivery as String),
        }),
      );
}

class _CopyWithStubImpl$Input$CreateOfferInput<TRes>
    implements CopyWith$Input$CreateOfferInput<TRes> {
  _CopyWithStubImpl$Input$CreateOfferInput(this._res);

  TRes _res;

  call({String? amount, String? delivery}) => _res;
}

class Input$DeliveryMessageInput {
  factory Input$DeliveryMessageInput({
    Input$AttachmentInput? attachment,
    String? delivery,
    String? message,
    String? reply,
  }) => Input$DeliveryMessageInput._({
    if (attachment != null) r'attachment': attachment,
    if (delivery != null) r'delivery': delivery,
    if (message != null) r'message': message,
    if (reply != null) r'reply': reply,
  });

  Input$DeliveryMessageInput._(this._$data);

  factory Input$DeliveryMessageInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('attachment')) {
      final l$attachment = data['attachment'];
      result$data['attachment'] = l$attachment == null
          ? null
          : Input$AttachmentInput.fromJson(
              (l$attachment as Map<String, dynamic>),
            );
    }
    if (data.containsKey('delivery')) {
      final l$delivery = data['delivery'];
      result$data['delivery'] = (l$delivery as String?);
    }
    if (data.containsKey('message')) {
      final l$message = data['message'];
      result$data['message'] = (l$message as String?);
    }
    if (data.containsKey('reply')) {
      final l$reply = data['reply'];
      result$data['reply'] = (l$reply as String?);
    }
    return Input$DeliveryMessageInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$AttachmentInput? get attachment =>
      (_$data['attachment'] as Input$AttachmentInput?);

  String? get delivery => (_$data['delivery'] as String?);

  String? get message => (_$data['message'] as String?);

  String? get reply => (_$data['reply'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('attachment')) {
      final l$attachment = attachment;
      result$data['attachment'] = l$attachment?.toJson();
    }
    if (_$data.containsKey('delivery')) {
      final l$delivery = delivery;
      result$data['delivery'] = l$delivery;
    }
    if (_$data.containsKey('message')) {
      final l$message = message;
      result$data['message'] = l$message;
    }
    if (_$data.containsKey('reply')) {
      final l$reply = reply;
      result$data['reply'] = l$reply;
    }
    return result$data;
  }

  CopyWith$Input$DeliveryMessageInput<Input$DeliveryMessageInput>
  get copyWith => CopyWith$Input$DeliveryMessageInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$DeliveryMessageInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$attachment = attachment;
    final lOther$attachment = other.attachment;
    if (_$data.containsKey('attachment') !=
        other._$data.containsKey('attachment')) {
      return false;
    }
    if (l$attachment != lOther$attachment) {
      return false;
    }
    final l$delivery = delivery;
    final lOther$delivery = other.delivery;
    if (_$data.containsKey('delivery') !=
        other._$data.containsKey('delivery')) {
      return false;
    }
    if (l$delivery != lOther$delivery) {
      return false;
    }
    final l$message = message;
    final lOther$message = other.message;
    if (_$data.containsKey('message') != other._$data.containsKey('message')) {
      return false;
    }
    if (l$message != lOther$message) {
      return false;
    }
    final l$reply = reply;
    final lOther$reply = other.reply;
    if (_$data.containsKey('reply') != other._$data.containsKey('reply')) {
      return false;
    }
    if (l$reply != lOther$reply) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$attachment = attachment;
    final l$delivery = delivery;
    final l$message = message;
    final l$reply = reply;
    return Object.hashAll([
      _$data.containsKey('attachment') ? l$attachment : const {},
      _$data.containsKey('delivery') ? l$delivery : const {},
      _$data.containsKey('message') ? l$message : const {},
      _$data.containsKey('reply') ? l$reply : const {},
    ]);
  }
}

abstract class CopyWith$Input$DeliveryMessageInput<TRes> {
  factory CopyWith$Input$DeliveryMessageInput(
    Input$DeliveryMessageInput instance,
    TRes Function(Input$DeliveryMessageInput) then,
  ) = _CopyWithImpl$Input$DeliveryMessageInput;

  factory CopyWith$Input$DeliveryMessageInput.stub(TRes res) =
      _CopyWithStubImpl$Input$DeliveryMessageInput;

  TRes call({
    Input$AttachmentInput? attachment,
    String? delivery,
    String? message,
    String? reply,
  });
  CopyWith$Input$AttachmentInput<TRes> get attachment;
}

class _CopyWithImpl$Input$DeliveryMessageInput<TRes>
    implements CopyWith$Input$DeliveryMessageInput<TRes> {
  _CopyWithImpl$Input$DeliveryMessageInput(this._instance, this._then);

  final Input$DeliveryMessageInput _instance;

  final TRes Function(Input$DeliveryMessageInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? attachment = _undefined,
    Object? delivery = _undefined,
    Object? message = _undefined,
    Object? reply = _undefined,
  }) => _then(
    Input$DeliveryMessageInput._({
      ..._instance._$data,
      if (attachment != _undefined)
        'attachment': (attachment as Input$AttachmentInput?),
      if (delivery != _undefined) 'delivery': (delivery as String?),
      if (message != _undefined) 'message': (message as String?),
      if (reply != _undefined) 'reply': (reply as String?),
    }),
  );

  CopyWith$Input$AttachmentInput<TRes> get attachment {
    final local$attachment = _instance.attachment;
    return local$attachment == null
        ? CopyWith$Input$AttachmentInput.stub(_then(_instance))
        : CopyWith$Input$AttachmentInput(
            local$attachment,
            (e) => call(attachment: e),
          );
  }
}

class _CopyWithStubImpl$Input$DeliveryMessageInput<TRes>
    implements CopyWith$Input$DeliveryMessageInput<TRes> {
  _CopyWithStubImpl$Input$DeliveryMessageInput(this._res);

  TRes _res;

  call({
    Input$AttachmentInput? attachment,
    String? delivery,
    String? message,
    String? reply,
  }) => _res;

  CopyWith$Input$AttachmentInput<TRes> get attachment =>
      CopyWith$Input$AttachmentInput.stub(_res);
}

class Input$FilterDeliveryInput {
  factory Input$FilterDeliveryInput({
    bool? inProgress,
    List<Enum$DeliveryStatus>? status,
    List<Enum$DeliveryType>? type,
  }) => Input$FilterDeliveryInput._({
    if (inProgress != null) r'inProgress': inProgress,
    if (status != null) r'status': status,
    if (type != null) r'type': type,
  });

  Input$FilterDeliveryInput._(this._$data);

  factory Input$FilterDeliveryInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('inProgress')) {
      final l$inProgress = data['inProgress'];
      result$data['inProgress'] = (l$inProgress as bool?);
    }
    if (data.containsKey('status')) {
      final l$status = data['status'];
      result$data['status'] = (l$status as List<dynamic>?)
          ?.map((e) => fromJson$Enum$DeliveryStatus((e as String)))
          .toList();
    }
    if (data.containsKey('type')) {
      final l$type = data['type'];
      result$data['type'] = (l$type as List<dynamic>?)
          ?.map((e) => fromJson$Enum$DeliveryType((e as String)))
          .toList();
    }
    return Input$FilterDeliveryInput._(result$data);
  }

  Map<String, dynamic> _$data;

  bool? get inProgress => (_$data['inProgress'] as bool?);

  List<Enum$DeliveryStatus>? get status =>
      (_$data['status'] as List<Enum$DeliveryStatus>?);

  List<Enum$DeliveryType>? get type =>
      (_$data['type'] as List<Enum$DeliveryType>?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('inProgress')) {
      final l$inProgress = inProgress;
      result$data['inProgress'] = l$inProgress;
    }
    if (_$data.containsKey('status')) {
      final l$status = status;
      result$data['status'] = l$status
          ?.map((e) => toJson$Enum$DeliveryStatus(e))
          .toList();
    }
    if (_$data.containsKey('type')) {
      final l$type = type;
      result$data['type'] = l$type
          ?.map((e) => toJson$Enum$DeliveryType(e))
          .toList();
    }
    return result$data;
  }

  CopyWith$Input$FilterDeliveryInput<Input$FilterDeliveryInput> get copyWith =>
      CopyWith$Input$FilterDeliveryInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$FilterDeliveryInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$inProgress = inProgress;
    final lOther$inProgress = other.inProgress;
    if (_$data.containsKey('inProgress') !=
        other._$data.containsKey('inProgress')) {
      return false;
    }
    if (l$inProgress != lOther$inProgress) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (_$data.containsKey('status') != other._$data.containsKey('status')) {
      return false;
    }
    if (l$status != null && lOther$status != null) {
      if (l$status.length != lOther$status.length) {
        return false;
      }
      for (int i = 0; i < l$status.length; i++) {
        final l$status$entry = l$status[i];
        final lOther$status$entry = lOther$status[i];
        if (l$status$entry != lOther$status$entry) {
          return false;
        }
      }
    } else if (l$status != lOther$status) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (_$data.containsKey('type') != other._$data.containsKey('type')) {
      return false;
    }
    if (l$type != null && lOther$type != null) {
      if (l$type.length != lOther$type.length) {
        return false;
      }
      for (int i = 0; i < l$type.length; i++) {
        final l$type$entry = l$type[i];
        final lOther$type$entry = lOther$type[i];
        if (l$type$entry != lOther$type$entry) {
          return false;
        }
      }
    } else if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$inProgress = inProgress;
    final l$status = status;
    final l$type = type;
    return Object.hashAll([
      _$data.containsKey('inProgress') ? l$inProgress : const {},
      _$data.containsKey('status')
          ? l$status == null
                ? null
                : Object.hashAll(l$status.map((v) => v))
          : const {},
      _$data.containsKey('type')
          ? l$type == null
                ? null
                : Object.hashAll(l$type.map((v) => v))
          : const {},
    ]);
  }
}

abstract class CopyWith$Input$FilterDeliveryInput<TRes> {
  factory CopyWith$Input$FilterDeliveryInput(
    Input$FilterDeliveryInput instance,
    TRes Function(Input$FilterDeliveryInput) then,
  ) = _CopyWithImpl$Input$FilterDeliveryInput;

  factory CopyWith$Input$FilterDeliveryInput.stub(TRes res) =
      _CopyWithStubImpl$Input$FilterDeliveryInput;

  TRes call({
    bool? inProgress,
    List<Enum$DeliveryStatus>? status,
    List<Enum$DeliveryType>? type,
  });
}

class _CopyWithImpl$Input$FilterDeliveryInput<TRes>
    implements CopyWith$Input$FilterDeliveryInput<TRes> {
  _CopyWithImpl$Input$FilterDeliveryInput(this._instance, this._then);

  final Input$FilterDeliveryInput _instance;

  final TRes Function(Input$FilterDeliveryInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? inProgress = _undefined,
    Object? status = _undefined,
    Object? type = _undefined,
  }) => _then(
    Input$FilterDeliveryInput._({
      ..._instance._$data,
      if (inProgress != _undefined) 'inProgress': (inProgress as bool?),
      if (status != _undefined)
        'status': (status as List<Enum$DeliveryStatus>?),
      if (type != _undefined) 'type': (type as List<Enum$DeliveryType>?),
    }),
  );
}

class _CopyWithStubImpl$Input$FilterDeliveryInput<TRes>
    implements CopyWith$Input$FilterDeliveryInput<TRes> {
  _CopyWithStubImpl$Input$FilterDeliveryInput(this._res);

  TRes _res;

  call({
    bool? inProgress,
    List<Enum$DeliveryStatus>? status,
    List<Enum$DeliveryType>? type,
  }) => _res;
}

class Input$FilterUserInput {
  factory Input$FilterUserInput({
    bool? isActive,
    String? query,
    Enum$UserRoles? role,
  }) => Input$FilterUserInput._({
    if (isActive != null) r'isActive': isActive,
    if (query != null) r'query': query,
    if (role != null) r'role': role,
  });

  Input$FilterUserInput._(this._$data);

  factory Input$FilterUserInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('isActive')) {
      final l$isActive = data['isActive'];
      result$data['isActive'] = (l$isActive as bool?);
    }
    if (data.containsKey('query')) {
      final l$query = data['query'];
      result$data['query'] = (l$query as String?);
    }
    if (data.containsKey('role')) {
      final l$role = data['role'];
      result$data['role'] = l$role == null
          ? null
          : fromJson$Enum$UserRoles((l$role as String));
    }
    return Input$FilterUserInput._(result$data);
  }

  Map<String, dynamic> _$data;

  bool? get isActive => (_$data['isActive'] as bool?);

  String? get query => (_$data['query'] as String?);

  Enum$UserRoles? get role => (_$data['role'] as Enum$UserRoles?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('isActive')) {
      final l$isActive = isActive;
      result$data['isActive'] = l$isActive;
    }
    if (_$data.containsKey('query')) {
      final l$query = query;
      result$data['query'] = l$query;
    }
    if (_$data.containsKey('role')) {
      final l$role = role;
      result$data['role'] = l$role == null
          ? null
          : toJson$Enum$UserRoles(l$role);
    }
    return result$data;
  }

  CopyWith$Input$FilterUserInput<Input$FilterUserInput> get copyWith =>
      CopyWith$Input$FilterUserInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$FilterUserInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$isActive = isActive;
    final lOther$isActive = other.isActive;
    if (_$data.containsKey('isActive') !=
        other._$data.containsKey('isActive')) {
      return false;
    }
    if (l$isActive != lOther$isActive) {
      return false;
    }
    final l$query = query;
    final lOther$query = other.query;
    if (_$data.containsKey('query') != other._$data.containsKey('query')) {
      return false;
    }
    if (l$query != lOther$query) {
      return false;
    }
    final l$role = role;
    final lOther$role = other.role;
    if (_$data.containsKey('role') != other._$data.containsKey('role')) {
      return false;
    }
    if (l$role != lOther$role) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$isActive = isActive;
    final l$query = query;
    final l$role = role;
    return Object.hashAll([
      _$data.containsKey('isActive') ? l$isActive : const {},
      _$data.containsKey('query') ? l$query : const {},
      _$data.containsKey('role') ? l$role : const {},
    ]);
  }
}

abstract class CopyWith$Input$FilterUserInput<TRes> {
  factory CopyWith$Input$FilterUserInput(
    Input$FilterUserInput instance,
    TRes Function(Input$FilterUserInput) then,
  ) = _CopyWithImpl$Input$FilterUserInput;

  factory CopyWith$Input$FilterUserInput.stub(TRes res) =
      _CopyWithStubImpl$Input$FilterUserInput;

  TRes call({bool? isActive, String? query, Enum$UserRoles? role});
}

class _CopyWithImpl$Input$FilterUserInput<TRes>
    implements CopyWith$Input$FilterUserInput<TRes> {
  _CopyWithImpl$Input$FilterUserInput(this._instance, this._then);

  final Input$FilterUserInput _instance;

  final TRes Function(Input$FilterUserInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? isActive = _undefined,
    Object? query = _undefined,
    Object? role = _undefined,
  }) => _then(
    Input$FilterUserInput._({
      ..._instance._$data,
      if (isActive != _undefined) 'isActive': (isActive as bool?),
      if (query != _undefined) 'query': (query as String?),
      if (role != _undefined) 'role': (role as Enum$UserRoles?),
    }),
  );
}

class _CopyWithStubImpl$Input$FilterUserInput<TRes>
    implements CopyWith$Input$FilterUserInput<TRes> {
  _CopyWithStubImpl$Input$FilterUserInput(this._res);

  TRes _res;

  call({bool? isActive, String? query, Enum$UserRoles? role}) => _res;
}

class Input$GoogleAuthInput {
  factory Input$GoogleAuthInput({
    required String idToken,
    required Enum$GoogleAuthType type,
  }) => Input$GoogleAuthInput._({r'idToken': idToken, r'type': type});

  Input$GoogleAuthInput._(this._$data);

  factory Input$GoogleAuthInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$idToken = data['idToken'];
    result$data['idToken'] = (l$idToken as String);
    final l$type = data['type'];
    result$data['type'] = fromJson$Enum$GoogleAuthType((l$type as String));
    return Input$GoogleAuthInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get idToken => (_$data['idToken'] as String);

  Enum$GoogleAuthType get type => (_$data['type'] as Enum$GoogleAuthType);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$idToken = idToken;
    result$data['idToken'] = l$idToken;
    final l$type = type;
    result$data['type'] = toJson$Enum$GoogleAuthType(l$type);
    return result$data;
  }

  CopyWith$Input$GoogleAuthInput<Input$GoogleAuthInput> get copyWith =>
      CopyWith$Input$GoogleAuthInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$GoogleAuthInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$idToken = idToken;
    final lOther$idToken = other.idToken;
    if (l$idToken != lOther$idToken) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$idToken = idToken;
    final l$type = type;
    return Object.hashAll([l$idToken, l$type]);
  }
}

abstract class CopyWith$Input$GoogleAuthInput<TRes> {
  factory CopyWith$Input$GoogleAuthInput(
    Input$GoogleAuthInput instance,
    TRes Function(Input$GoogleAuthInput) then,
  ) = _CopyWithImpl$Input$GoogleAuthInput;

  factory CopyWith$Input$GoogleAuthInput.stub(TRes res) =
      _CopyWithStubImpl$Input$GoogleAuthInput;

  TRes call({String? idToken, Enum$GoogleAuthType? type});
}

class _CopyWithImpl$Input$GoogleAuthInput<TRes>
    implements CopyWith$Input$GoogleAuthInput<TRes> {
  _CopyWithImpl$Input$GoogleAuthInput(this._instance, this._then);

  final Input$GoogleAuthInput _instance;

  final TRes Function(Input$GoogleAuthInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? idToken = _undefined, Object? type = _undefined}) => _then(
    Input$GoogleAuthInput._({
      ..._instance._$data,
      if (idToken != _undefined && idToken != null)
        'idToken': (idToken as String),
      if (type != _undefined && type != null)
        'type': (type as Enum$GoogleAuthType),
    }),
  );
}

class _CopyWithStubImpl$Input$GoogleAuthInput<TRes>
    implements CopyWith$Input$GoogleAuthInput<TRes> {
  _CopyWithStubImpl$Input$GoogleAuthInput(this._res);

  TRes _res;

  call({String? idToken, Enum$GoogleAuthType? type}) => _res;
}

class Input$ItemInput {
  factory Input$ItemInput({
    required String name,
    double? price,
    required double quantity,
    Enum$StopItemStatus? status,
  }) => Input$ItemInput._({
    r'name': name,
    if (price != null) r'price': price,
    r'quantity': quantity,
    if (status != null) r'status': status,
  });

  Input$ItemInput._(this._$data);

  factory Input$ItemInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$name = data['name'];
    result$data['name'] = (l$name as String);
    if (data.containsKey('price')) {
      final l$price = data['price'];
      result$data['price'] = (l$price as num?)?.toDouble();
    }
    final l$quantity = data['quantity'];
    result$data['quantity'] = (l$quantity as num).toDouble();
    if (data.containsKey('status')) {
      final l$status = data['status'];
      result$data['status'] = l$status == null
          ? null
          : fromJson$Enum$StopItemStatus((l$status as String));
    }
    return Input$ItemInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get name => (_$data['name'] as String);

  double? get price => (_$data['price'] as double?);

  double get quantity => (_$data['quantity'] as double);

  Enum$StopItemStatus? get status => (_$data['status'] as Enum$StopItemStatus?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$name = name;
    result$data['name'] = l$name;
    if (_$data.containsKey('price')) {
      final l$price = price;
      result$data['price'] = l$price;
    }
    final l$quantity = quantity;
    result$data['quantity'] = l$quantity;
    if (_$data.containsKey('status')) {
      final l$status = status;
      result$data['status'] = l$status == null
          ? null
          : toJson$Enum$StopItemStatus(l$status);
    }
    return result$data;
  }

  CopyWith$Input$ItemInput<Input$ItemInput> get copyWith =>
      CopyWith$Input$ItemInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$ItemInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$price = price;
    final lOther$price = other.price;
    if (_$data.containsKey('price') != other._$data.containsKey('price')) {
      return false;
    }
    if (l$price != lOther$price) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (_$data.containsKey('status') != other._$data.containsKey('status')) {
      return false;
    }
    if (l$status != lOther$status) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$price = price;
    final l$quantity = quantity;
    final l$status = status;
    return Object.hashAll([
      l$name,
      _$data.containsKey('price') ? l$price : const {},
      l$quantity,
      _$data.containsKey('status') ? l$status : const {},
    ]);
  }
}

abstract class CopyWith$Input$ItemInput<TRes> {
  factory CopyWith$Input$ItemInput(
    Input$ItemInput instance,
    TRes Function(Input$ItemInput) then,
  ) = _CopyWithImpl$Input$ItemInput;

  factory CopyWith$Input$ItemInput.stub(TRes res) =
      _CopyWithStubImpl$Input$ItemInput;

  TRes call({
    String? name,
    double? price,
    double? quantity,
    Enum$StopItemStatus? status,
  });
}

class _CopyWithImpl$Input$ItemInput<TRes>
    implements CopyWith$Input$ItemInput<TRes> {
  _CopyWithImpl$Input$ItemInput(this._instance, this._then);

  final Input$ItemInput _instance;

  final TRes Function(Input$ItemInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? name = _undefined,
    Object? price = _undefined,
    Object? quantity = _undefined,
    Object? status = _undefined,
  }) => _then(
    Input$ItemInput._({
      ..._instance._$data,
      if (name != _undefined && name != null) 'name': (name as String),
      if (price != _undefined) 'price': (price as double?),
      if (quantity != _undefined && quantity != null)
        'quantity': (quantity as double),
      if (status != _undefined) 'status': (status as Enum$StopItemStatus?),
    }),
  );
}

class _CopyWithStubImpl$Input$ItemInput<TRes>
    implements CopyWith$Input$ItemInput<TRes> {
  _CopyWithStubImpl$Input$ItemInput(this._res);

  TRes _res;

  call({
    String? name,
    double? price,
    double? quantity,
    Enum$StopItemStatus? status,
  }) => _res;
}

class Input$LocationInput {
  factory Input$LocationInput({
    required String address,
    required List<double> coordinates,
  }) =>
      Input$LocationInput._({r'address': address, r'coordinates': coordinates});

  Input$LocationInput._(this._$data);

  factory Input$LocationInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$address = data['address'];
    result$data['address'] = (l$address as String);
    final l$coordinates = data['coordinates'];
    result$data['coordinates'] = (l$coordinates as List<dynamic>)
        .map((e) => (e as num).toDouble())
        .toList();
    return Input$LocationInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get address => (_$data['address'] as String);

  List<double> get coordinates => (_$data['coordinates'] as List<double>);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$address = address;
    result$data['address'] = l$address;
    final l$coordinates = coordinates;
    result$data['coordinates'] = l$coordinates.map((e) => e).toList();
    return result$data;
  }

  CopyWith$Input$LocationInput<Input$LocationInput> get copyWith =>
      CopyWith$Input$LocationInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$LocationInput || runtimeType != other.runtimeType) {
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
    return true;
  }

  @override
  int get hashCode {
    final l$address = address;
    final l$coordinates = coordinates;
    return Object.hashAll([
      l$address,
      Object.hashAll(l$coordinates.map((v) => v)),
    ]);
  }
}

abstract class CopyWith$Input$LocationInput<TRes> {
  factory CopyWith$Input$LocationInput(
    Input$LocationInput instance,
    TRes Function(Input$LocationInput) then,
  ) = _CopyWithImpl$Input$LocationInput;

  factory CopyWith$Input$LocationInput.stub(TRes res) =
      _CopyWithStubImpl$Input$LocationInput;

  TRes call({String? address, List<double>? coordinates});
}

class _CopyWithImpl$Input$LocationInput<TRes>
    implements CopyWith$Input$LocationInput<TRes> {
  _CopyWithImpl$Input$LocationInput(this._instance, this._then);

  final Input$LocationInput _instance;

  final TRes Function(Input$LocationInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? address = _undefined, Object? coordinates = _undefined}) =>
      _then(
        Input$LocationInput._({
          ..._instance._$data,
          if (address != _undefined && address != null)
            'address': (address as String),
          if (coordinates != _undefined && coordinates != null)
            'coordinates': (coordinates as List<double>),
        }),
      );
}

class _CopyWithStubImpl$Input$LocationInput<TRes>
    implements CopyWith$Input$LocationInput<TRes> {
  _CopyWithStubImpl$Input$LocationInput(this._res);

  TRes _res;

  call({String? address, List<double>? coordinates}) => _res;
}

class Input$LoginInput {
  factory Input$LoginInput({required String email, required String password}) =>
      Input$LoginInput._({r'email': email, r'password': password});

  Input$LoginInput._(this._$data);

  factory Input$LoginInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    final l$password = data['password'];
    result$data['password'] = (l$password as String);
    return Input$LoginInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get email => (_$data['email'] as String);

  String get password => (_$data['password'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$email = email;
    result$data['email'] = l$email;
    final l$password = password;
    result$data['password'] = l$password;
    return result$data;
  }

  CopyWith$Input$LoginInput<Input$LoginInput> get copyWith =>
      CopyWith$Input$LoginInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$LoginInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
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
    final l$email = email;
    final l$password = password;
    return Object.hashAll([l$email, l$password]);
  }
}

abstract class CopyWith$Input$LoginInput<TRes> {
  factory CopyWith$Input$LoginInput(
    Input$LoginInput instance,
    TRes Function(Input$LoginInput) then,
  ) = _CopyWithImpl$Input$LoginInput;

  factory CopyWith$Input$LoginInput.stub(TRes res) =
      _CopyWithStubImpl$Input$LoginInput;

  TRes call({String? email, String? password});
}

class _CopyWithImpl$Input$LoginInput<TRes>
    implements CopyWith$Input$LoginInput<TRes> {
  _CopyWithImpl$Input$LoginInput(this._instance, this._then);

  final Input$LoginInput _instance;

  final TRes Function(Input$LoginInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? email = _undefined, Object? password = _undefined}) =>
      _then(
        Input$LoginInput._({
          ..._instance._$data,
          if (email != _undefined && email != null) 'email': (email as String),
          if (password != _undefined && password != null)
            'password': (password as String),
        }),
      );
}

class _CopyWithStubImpl$Input$LoginInput<TRes>
    implements CopyWith$Input$LoginInput<TRes> {
  _CopyWithStubImpl$Input$LoginInput(this._res);

  TRes _res;

  call({String? email, String? password}) => _res;
}

class Input$PackageInput {
  factory Input$PackageInput({
    Enum$PackageCondition? condition,
    required Enum$PackageDimension dimension,
    double? estimatedWeight,
    String? instruction,
    required String name,
    String? packageUrl,
    required double quantity,
    String? recieptUrl,
    Enum$PackageStatus? status,
  }) => Input$PackageInput._({
    if (condition != null) r'condition': condition,
    r'dimension': dimension,
    if (estimatedWeight != null) r'estimatedWeight': estimatedWeight,
    if (instruction != null) r'instruction': instruction,
    r'name': name,
    if (packageUrl != null) r'packageUrl': packageUrl,
    r'quantity': quantity,
    if (recieptUrl != null) r'recieptUrl': recieptUrl,
    if (status != null) r'status': status,
  });

  Input$PackageInput._(this._$data);

  factory Input$PackageInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('condition')) {
      final l$condition = data['condition'];
      result$data['condition'] = l$condition == null
          ? null
          : fromJson$Enum$PackageCondition((l$condition as String));
    }
    final l$dimension = data['dimension'];
    result$data['dimension'] = fromJson$Enum$PackageDimension(
      (l$dimension as String),
    );
    if (data.containsKey('estimatedWeight')) {
      final l$estimatedWeight = data['estimatedWeight'];
      result$data['estimatedWeight'] = (l$estimatedWeight as num?)?.toDouble();
    }
    if (data.containsKey('instruction')) {
      final l$instruction = data['instruction'];
      result$data['instruction'] = (l$instruction as String?);
    }
    final l$name = data['name'];
    result$data['name'] = (l$name as String);
    if (data.containsKey('packageUrl')) {
      final l$packageUrl = data['packageUrl'];
      result$data['packageUrl'] = (l$packageUrl as String?);
    }
    final l$quantity = data['quantity'];
    result$data['quantity'] = (l$quantity as num).toDouble();
    if (data.containsKey('recieptUrl')) {
      final l$recieptUrl = data['recieptUrl'];
      result$data['recieptUrl'] = (l$recieptUrl as String?);
    }
    if (data.containsKey('status')) {
      final l$status = data['status'];
      result$data['status'] = l$status == null
          ? null
          : fromJson$Enum$PackageStatus((l$status as String));
    }
    return Input$PackageInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Enum$PackageCondition? get condition =>
      (_$data['condition'] as Enum$PackageCondition?);

  Enum$PackageDimension get dimension =>
      (_$data['dimension'] as Enum$PackageDimension);

  double? get estimatedWeight => (_$data['estimatedWeight'] as double?);

  String? get instruction => (_$data['instruction'] as String?);

  String get name => (_$data['name'] as String);

  String? get packageUrl => (_$data['packageUrl'] as String?);

  double get quantity => (_$data['quantity'] as double);

  String? get recieptUrl => (_$data['recieptUrl'] as String?);

  Enum$PackageStatus? get status => (_$data['status'] as Enum$PackageStatus?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('condition')) {
      final l$condition = condition;
      result$data['condition'] = l$condition == null
          ? null
          : toJson$Enum$PackageCondition(l$condition);
    }
    final l$dimension = dimension;
    result$data['dimension'] = toJson$Enum$PackageDimension(l$dimension);
    if (_$data.containsKey('estimatedWeight')) {
      final l$estimatedWeight = estimatedWeight;
      result$data['estimatedWeight'] = l$estimatedWeight;
    }
    if (_$data.containsKey('instruction')) {
      final l$instruction = instruction;
      result$data['instruction'] = l$instruction;
    }
    final l$name = name;
    result$data['name'] = l$name;
    if (_$data.containsKey('packageUrl')) {
      final l$packageUrl = packageUrl;
      result$data['packageUrl'] = l$packageUrl;
    }
    final l$quantity = quantity;
    result$data['quantity'] = l$quantity;
    if (_$data.containsKey('recieptUrl')) {
      final l$recieptUrl = recieptUrl;
      result$data['recieptUrl'] = l$recieptUrl;
    }
    if (_$data.containsKey('status')) {
      final l$status = status;
      result$data['status'] = l$status == null
          ? null
          : toJson$Enum$PackageStatus(l$status);
    }
    return result$data;
  }

  CopyWith$Input$PackageInput<Input$PackageInput> get copyWith =>
      CopyWith$Input$PackageInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$PackageInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$condition = condition;
    final lOther$condition = other.condition;
    if (_$data.containsKey('condition') !=
        other._$data.containsKey('condition')) {
      return false;
    }
    if (l$condition != lOther$condition) {
      return false;
    }
    final l$dimension = dimension;
    final lOther$dimension = other.dimension;
    if (l$dimension != lOther$dimension) {
      return false;
    }
    final l$estimatedWeight = estimatedWeight;
    final lOther$estimatedWeight = other.estimatedWeight;
    if (_$data.containsKey('estimatedWeight') !=
        other._$data.containsKey('estimatedWeight')) {
      return false;
    }
    if (l$estimatedWeight != lOther$estimatedWeight) {
      return false;
    }
    final l$instruction = instruction;
    final lOther$instruction = other.instruction;
    if (_$data.containsKey('instruction') !=
        other._$data.containsKey('instruction')) {
      return false;
    }
    if (l$instruction != lOther$instruction) {
      return false;
    }
    final l$name = name;
    final lOther$name = other.name;
    if (l$name != lOther$name) {
      return false;
    }
    final l$packageUrl = packageUrl;
    final lOther$packageUrl = other.packageUrl;
    if (_$data.containsKey('packageUrl') !=
        other._$data.containsKey('packageUrl')) {
      return false;
    }
    if (l$packageUrl != lOther$packageUrl) {
      return false;
    }
    final l$quantity = quantity;
    final lOther$quantity = other.quantity;
    if (l$quantity != lOther$quantity) {
      return false;
    }
    final l$recieptUrl = recieptUrl;
    final lOther$recieptUrl = other.recieptUrl;
    if (_$data.containsKey('recieptUrl') !=
        other._$data.containsKey('recieptUrl')) {
      return false;
    }
    if (l$recieptUrl != lOther$recieptUrl) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (_$data.containsKey('status') != other._$data.containsKey('status')) {
      return false;
    }
    if (l$status != lOther$status) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$condition = condition;
    final l$dimension = dimension;
    final l$estimatedWeight = estimatedWeight;
    final l$instruction = instruction;
    final l$name = name;
    final l$packageUrl = packageUrl;
    final l$quantity = quantity;
    final l$recieptUrl = recieptUrl;
    final l$status = status;
    return Object.hashAll([
      _$data.containsKey('condition') ? l$condition : const {},
      l$dimension,
      _$data.containsKey('estimatedWeight') ? l$estimatedWeight : const {},
      _$data.containsKey('instruction') ? l$instruction : const {},
      l$name,
      _$data.containsKey('packageUrl') ? l$packageUrl : const {},
      l$quantity,
      _$data.containsKey('recieptUrl') ? l$recieptUrl : const {},
      _$data.containsKey('status') ? l$status : const {},
    ]);
  }
}

abstract class CopyWith$Input$PackageInput<TRes> {
  factory CopyWith$Input$PackageInput(
    Input$PackageInput instance,
    TRes Function(Input$PackageInput) then,
  ) = _CopyWithImpl$Input$PackageInput;

  factory CopyWith$Input$PackageInput.stub(TRes res) =
      _CopyWithStubImpl$Input$PackageInput;

  TRes call({
    Enum$PackageCondition? condition,
    Enum$PackageDimension? dimension,
    double? estimatedWeight,
    String? instruction,
    String? name,
    String? packageUrl,
    double? quantity,
    String? recieptUrl,
    Enum$PackageStatus? status,
  });
}

class _CopyWithImpl$Input$PackageInput<TRes>
    implements CopyWith$Input$PackageInput<TRes> {
  _CopyWithImpl$Input$PackageInput(this._instance, this._then);

  final Input$PackageInput _instance;

  final TRes Function(Input$PackageInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? condition = _undefined,
    Object? dimension = _undefined,
    Object? estimatedWeight = _undefined,
    Object? instruction = _undefined,
    Object? name = _undefined,
    Object? packageUrl = _undefined,
    Object? quantity = _undefined,
    Object? recieptUrl = _undefined,
    Object? status = _undefined,
  }) => _then(
    Input$PackageInput._({
      ..._instance._$data,
      if (condition != _undefined)
        'condition': (condition as Enum$PackageCondition?),
      if (dimension != _undefined && dimension != null)
        'dimension': (dimension as Enum$PackageDimension),
      if (estimatedWeight != _undefined)
        'estimatedWeight': (estimatedWeight as double?),
      if (instruction != _undefined) 'instruction': (instruction as String?),
      if (name != _undefined && name != null) 'name': (name as String),
      if (packageUrl != _undefined) 'packageUrl': (packageUrl as String?),
      if (quantity != _undefined && quantity != null)
        'quantity': (quantity as double),
      if (recieptUrl != _undefined) 'recieptUrl': (recieptUrl as String?),
      if (status != _undefined) 'status': (status as Enum$PackageStatus?),
    }),
  );
}

class _CopyWithStubImpl$Input$PackageInput<TRes>
    implements CopyWith$Input$PackageInput<TRes> {
  _CopyWithStubImpl$Input$PackageInput(this._res);

  TRes _res;

  call({
    Enum$PackageCondition? condition,
    Enum$PackageDimension? dimension,
    double? estimatedWeight,
    String? instruction,
    String? name,
    String? packageUrl,
    double? quantity,
    String? recieptUrl,
    Enum$PackageStatus? status,
  }) => _res;
}

class Input$RecipientInput {
  factory Input$RecipientInput({
    required String name,
    required String phoneNumber,
  }) => Input$RecipientInput._({r'name': name, r'phoneNumber': phoneNumber});

  Input$RecipientInput._(this._$data);

  factory Input$RecipientInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$name = data['name'];
    result$data['name'] = (l$name as String);
    final l$phoneNumber = data['phoneNumber'];
    result$data['phoneNumber'] = (l$phoneNumber as String);
    return Input$RecipientInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get name => (_$data['name'] as String);

  String get phoneNumber => (_$data['phoneNumber'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$name = name;
    result$data['name'] = l$name;
    final l$phoneNumber = phoneNumber;
    result$data['phoneNumber'] = l$phoneNumber;
    return result$data;
  }

  CopyWith$Input$RecipientInput<Input$RecipientInput> get copyWith =>
      CopyWith$Input$RecipientInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$RecipientInput || runtimeType != other.runtimeType) {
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
    return true;
  }

  @override
  int get hashCode {
    final l$name = name;
    final l$phoneNumber = phoneNumber;
    return Object.hashAll([l$name, l$phoneNumber]);
  }
}

abstract class CopyWith$Input$RecipientInput<TRes> {
  factory CopyWith$Input$RecipientInput(
    Input$RecipientInput instance,
    TRes Function(Input$RecipientInput) then,
  ) = _CopyWithImpl$Input$RecipientInput;

  factory CopyWith$Input$RecipientInput.stub(TRes res) =
      _CopyWithStubImpl$Input$RecipientInput;

  TRes call({String? name, String? phoneNumber});
}

class _CopyWithImpl$Input$RecipientInput<TRes>
    implements CopyWith$Input$RecipientInput<TRes> {
  _CopyWithImpl$Input$RecipientInput(this._instance, this._then);

  final Input$RecipientInput _instance;

  final TRes Function(Input$RecipientInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? name = _undefined, Object? phoneNumber = _undefined}) =>
      _then(
        Input$RecipientInput._({
          ..._instance._$data,
          if (name != _undefined && name != null) 'name': (name as String),
          if (phoneNumber != _undefined && phoneNumber != null)
            'phoneNumber': (phoneNumber as String),
        }),
      );
}

class _CopyWithStubImpl$Input$RecipientInput<TRes>
    implements CopyWith$Input$RecipientInput<TRes> {
  _CopyWithStubImpl$Input$RecipientInput(this._res);

  TRes _res;

  call({String? name, String? phoneNumber}) => _res;
}

class Input$RegisterInput {
  factory Input$RegisterInput({
    required String email,
    required String firstName,
    required String lastName,
    required String password,
    required String phoneNumber,
    bool? web,
  }) => Input$RegisterInput._({
    r'email': email,
    r'firstName': firstName,
    r'lastName': lastName,
    r'password': password,
    r'phoneNumber': phoneNumber,
    if (web != null) r'web': web,
  });

  Input$RegisterInput._(this._$data);

  factory Input$RegisterInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    final l$firstName = data['firstName'];
    result$data['firstName'] = (l$firstName as String);
    final l$lastName = data['lastName'];
    result$data['lastName'] = (l$lastName as String);
    final l$password = data['password'];
    result$data['password'] = (l$password as String);
    final l$phoneNumber = data['phoneNumber'];
    result$data['phoneNumber'] = (l$phoneNumber as String);
    if (data.containsKey('web')) {
      final l$web = data['web'];
      result$data['web'] = (l$web as bool?);
    }
    return Input$RegisterInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get email => (_$data['email'] as String);

  String get firstName => (_$data['firstName'] as String);

  String get lastName => (_$data['lastName'] as String);

  String get password => (_$data['password'] as String);

  String get phoneNumber => (_$data['phoneNumber'] as String);

  bool? get web => (_$data['web'] as bool?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$email = email;
    result$data['email'] = l$email;
    final l$firstName = firstName;
    result$data['firstName'] = l$firstName;
    final l$lastName = lastName;
    result$data['lastName'] = l$lastName;
    final l$password = password;
    result$data['password'] = l$password;
    final l$phoneNumber = phoneNumber;
    result$data['phoneNumber'] = l$phoneNumber;
    if (_$data.containsKey('web')) {
      final l$web = web;
      result$data['web'] = l$web;
    }
    return result$data;
  }

  CopyWith$Input$RegisterInput<Input$RegisterInput> get copyWith =>
      CopyWith$Input$RegisterInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$RegisterInput || runtimeType != other.runtimeType) {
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
    final l$password = password;
    final lOther$password = other.password;
    if (l$password != lOther$password) {
      return false;
    }
    final l$phoneNumber = phoneNumber;
    final lOther$phoneNumber = other.phoneNumber;
    if (l$phoneNumber != lOther$phoneNumber) {
      return false;
    }
    final l$web = web;
    final lOther$web = other.web;
    if (_$data.containsKey('web') != other._$data.containsKey('web')) {
      return false;
    }
    if (l$web != lOther$web) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$email = email;
    final l$firstName = firstName;
    final l$lastName = lastName;
    final l$password = password;
    final l$phoneNumber = phoneNumber;
    final l$web = web;
    return Object.hashAll([
      l$email,
      l$firstName,
      l$lastName,
      l$password,
      l$phoneNumber,
      _$data.containsKey('web') ? l$web : const {},
    ]);
  }
}

abstract class CopyWith$Input$RegisterInput<TRes> {
  factory CopyWith$Input$RegisterInput(
    Input$RegisterInput instance,
    TRes Function(Input$RegisterInput) then,
  ) = _CopyWithImpl$Input$RegisterInput;

  factory CopyWith$Input$RegisterInput.stub(TRes res) =
      _CopyWithStubImpl$Input$RegisterInput;

  TRes call({
    String? email,
    String? firstName,
    String? lastName,
    String? password,
    String? phoneNumber,
    bool? web,
  });
}

class _CopyWithImpl$Input$RegisterInput<TRes>
    implements CopyWith$Input$RegisterInput<TRes> {
  _CopyWithImpl$Input$RegisterInput(this._instance, this._then);

  final Input$RegisterInput _instance;

  final TRes Function(Input$RegisterInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? firstName = _undefined,
    Object? lastName = _undefined,
    Object? password = _undefined,
    Object? phoneNumber = _undefined,
    Object? web = _undefined,
  }) => _then(
    Input$RegisterInput._({
      ..._instance._$data,
      if (email != _undefined && email != null) 'email': (email as String),
      if (firstName != _undefined && firstName != null)
        'firstName': (firstName as String),
      if (lastName != _undefined && lastName != null)
        'lastName': (lastName as String),
      if (password != _undefined && password != null)
        'password': (password as String),
      if (phoneNumber != _undefined && phoneNumber != null)
        'phoneNumber': (phoneNumber as String),
      if (web != _undefined) 'web': (web as bool?),
    }),
  );
}

class _CopyWithStubImpl$Input$RegisterInput<TRes>
    implements CopyWith$Input$RegisterInput<TRes> {
  _CopyWithStubImpl$Input$RegisterInput(this._res);

  TRes _res;

  call({
    String? email,
    String? firstName,
    String? lastName,
    String? password,
    String? phoneNumber,
    bool? web,
  }) => _res;
}

class Input$RegisterTokenInput {
  factory Input$RegisterTokenInput({
    Enum$DevicePlatform? platform,
    required String token,
    String? userId,
  }) => Input$RegisterTokenInput._({
    if (platform != null) r'platform': platform,
    r'token': token,
    if (userId != null) r'userId': userId,
  });

  Input$RegisterTokenInput._(this._$data);

  factory Input$RegisterTokenInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('platform')) {
      final l$platform = data['platform'];
      result$data['platform'] = l$platform == null
          ? null
          : fromJson$Enum$DevicePlatform((l$platform as String));
    }
    final l$token = data['token'];
    result$data['token'] = (l$token as String);
    if (data.containsKey('userId')) {
      final l$userId = data['userId'];
      result$data['userId'] = (l$userId as String?);
    }
    return Input$RegisterTokenInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Enum$DevicePlatform? get platform =>
      (_$data['platform'] as Enum$DevicePlatform?);

  String get token => (_$data['token'] as String);

  String? get userId => (_$data['userId'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('platform')) {
      final l$platform = platform;
      result$data['platform'] = l$platform == null
          ? null
          : toJson$Enum$DevicePlatform(l$platform);
    }
    final l$token = token;
    result$data['token'] = l$token;
    if (_$data.containsKey('userId')) {
      final l$userId = userId;
      result$data['userId'] = l$userId;
    }
    return result$data;
  }

  CopyWith$Input$RegisterTokenInput<Input$RegisterTokenInput> get copyWith =>
      CopyWith$Input$RegisterTokenInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$RegisterTokenInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$platform = platform;
    final lOther$platform = other.platform;
    if (_$data.containsKey('platform') !=
        other._$data.containsKey('platform')) {
      return false;
    }
    if (l$platform != lOther$platform) {
      return false;
    }
    final l$token = token;
    final lOther$token = other.token;
    if (l$token != lOther$token) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (_$data.containsKey('userId') != other._$data.containsKey('userId')) {
      return false;
    }
    if (l$userId != lOther$userId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$platform = platform;
    final l$token = token;
    final l$userId = userId;
    return Object.hashAll([
      _$data.containsKey('platform') ? l$platform : const {},
      l$token,
      _$data.containsKey('userId') ? l$userId : const {},
    ]);
  }
}

abstract class CopyWith$Input$RegisterTokenInput<TRes> {
  factory CopyWith$Input$RegisterTokenInput(
    Input$RegisterTokenInput instance,
    TRes Function(Input$RegisterTokenInput) then,
  ) = _CopyWithImpl$Input$RegisterTokenInput;

  factory CopyWith$Input$RegisterTokenInput.stub(TRes res) =
      _CopyWithStubImpl$Input$RegisterTokenInput;

  TRes call({Enum$DevicePlatform? platform, String? token, String? userId});
}

class _CopyWithImpl$Input$RegisterTokenInput<TRes>
    implements CopyWith$Input$RegisterTokenInput<TRes> {
  _CopyWithImpl$Input$RegisterTokenInput(this._instance, this._then);

  final Input$RegisterTokenInput _instance;

  final TRes Function(Input$RegisterTokenInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? platform = _undefined,
    Object? token = _undefined,
    Object? userId = _undefined,
  }) => _then(
    Input$RegisterTokenInput._({
      ..._instance._$data,
      if (platform != _undefined)
        'platform': (platform as Enum$DevicePlatform?),
      if (token != _undefined && token != null) 'token': (token as String),
      if (userId != _undefined) 'userId': (userId as String?),
    }),
  );
}

class _CopyWithStubImpl$Input$RegisterTokenInput<TRes>
    implements CopyWith$Input$RegisterTokenInput<TRes> {
  _CopyWithStubImpl$Input$RegisterTokenInput(this._res);

  TRes _res;

  call({Enum$DevicePlatform? platform, String? token, String? userId}) => _res;
}

class Input$ResetPasswordInput {
  factory Input$ResetPasswordInput({
    required String email,
    required String otp,
    required String password,
  }) => Input$ResetPasswordInput._({
    r'email': email,
    r'otp': otp,
    r'password': password,
  });

  Input$ResetPasswordInput._(this._$data);

  factory Input$ResetPasswordInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$email = data['email'];
    result$data['email'] = (l$email as String);
    final l$otp = data['otp'];
    result$data['otp'] = (l$otp as String);
    final l$password = data['password'];
    result$data['password'] = (l$password as String);
    return Input$ResetPasswordInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get email => (_$data['email'] as String);

  String get otp => (_$data['otp'] as String);

  String get password => (_$data['password'] as String);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$email = email;
    result$data['email'] = l$email;
    final l$otp = otp;
    result$data['otp'] = l$otp;
    final l$password = password;
    result$data['password'] = l$password;
    return result$data;
  }

  CopyWith$Input$ResetPasswordInput<Input$ResetPasswordInput> get copyWith =>
      CopyWith$Input$ResetPasswordInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$ResetPasswordInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (l$email != lOther$email) {
      return false;
    }
    final l$otp = otp;
    final lOther$otp = other.otp;
    if (l$otp != lOther$otp) {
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
    final l$email = email;
    final l$otp = otp;
    final l$password = password;
    return Object.hashAll([l$email, l$otp, l$password]);
  }
}

abstract class CopyWith$Input$ResetPasswordInput<TRes> {
  factory CopyWith$Input$ResetPasswordInput(
    Input$ResetPasswordInput instance,
    TRes Function(Input$ResetPasswordInput) then,
  ) = _CopyWithImpl$Input$ResetPasswordInput;

  factory CopyWith$Input$ResetPasswordInput.stub(TRes res) =
      _CopyWithStubImpl$Input$ResetPasswordInput;

  TRes call({String? email, String? otp, String? password});
}

class _CopyWithImpl$Input$ResetPasswordInput<TRes>
    implements CopyWith$Input$ResetPasswordInput<TRes> {
  _CopyWithImpl$Input$ResetPasswordInput(this._instance, this._then);

  final Input$ResetPasswordInput _instance;

  final TRes Function(Input$ResetPasswordInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? email = _undefined,
    Object? otp = _undefined,
    Object? password = _undefined,
  }) => _then(
    Input$ResetPasswordInput._({
      ..._instance._$data,
      if (email != _undefined && email != null) 'email': (email as String),
      if (otp != _undefined && otp != null) 'otp': (otp as String),
      if (password != _undefined && password != null)
        'password': (password as String),
    }),
  );
}

class _CopyWithStubImpl$Input$ResetPasswordInput<TRes>
    implements CopyWith$Input$ResetPasswordInput<TRes> {
  _CopyWithStubImpl$Input$ResetPasswordInput(this._res);

  TRes _res;

  call({String? email, String? otp, String? password}) => _res;
}

class Input$SendNotificationInput {
  factory Input$SendNotificationInput({
    required String body,
    String? data,
    required String title,
    String? topic,
    String? userId,
  }) => Input$SendNotificationInput._({
    r'body': body,
    if (data != null) r'data': data,
    r'title': title,
    if (topic != null) r'topic': topic,
    if (userId != null) r'userId': userId,
  });

  Input$SendNotificationInput._(this._$data);

  factory Input$SendNotificationInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$body = data['body'];
    result$data['body'] = (l$body as String);
    if (data.containsKey('data')) {
      final l$data = data['data'];
      result$data['data'] = (l$data as String?);
    }
    final l$title = data['title'];
    result$data['title'] = (l$title as String);
    if (data.containsKey('topic')) {
      final l$topic = data['topic'];
      result$data['topic'] = (l$topic as String?);
    }
    if (data.containsKey('userId')) {
      final l$userId = data['userId'];
      result$data['userId'] = (l$userId as String?);
    }
    return Input$SendNotificationInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get body => (_$data['body'] as String);

  String? get data => (_$data['data'] as String?);

  String get title => (_$data['title'] as String);

  String? get topic => (_$data['topic'] as String?);

  String? get userId => (_$data['userId'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$body = body;
    result$data['body'] = l$body;
    if (_$data.containsKey('data')) {
      final l$data = data;
      result$data['data'] = l$data;
    }
    final l$title = title;
    result$data['title'] = l$title;
    if (_$data.containsKey('topic')) {
      final l$topic = topic;
      result$data['topic'] = l$topic;
    }
    if (_$data.containsKey('userId')) {
      final l$userId = userId;
      result$data['userId'] = l$userId;
    }
    return result$data;
  }

  CopyWith$Input$SendNotificationInput<Input$SendNotificationInput>
  get copyWith => CopyWith$Input$SendNotificationInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$SendNotificationInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$body = body;
    final lOther$body = other.body;
    if (l$body != lOther$body) {
      return false;
    }
    final l$data = data;
    final lOther$data = other.data;
    if (_$data.containsKey('data') != other._$data.containsKey('data')) {
      return false;
    }
    if (l$data != lOther$data) {
      return false;
    }
    final l$title = title;
    final lOther$title = other.title;
    if (l$title != lOther$title) {
      return false;
    }
    final l$topic = topic;
    final lOther$topic = other.topic;
    if (_$data.containsKey('topic') != other._$data.containsKey('topic')) {
      return false;
    }
    if (l$topic != lOther$topic) {
      return false;
    }
    final l$userId = userId;
    final lOther$userId = other.userId;
    if (_$data.containsKey('userId') != other._$data.containsKey('userId')) {
      return false;
    }
    if (l$userId != lOther$userId) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$body = body;
    final l$data = data;
    final l$title = title;
    final l$topic = topic;
    final l$userId = userId;
    return Object.hashAll([
      l$body,
      _$data.containsKey('data') ? l$data : const {},
      l$title,
      _$data.containsKey('topic') ? l$topic : const {},
      _$data.containsKey('userId') ? l$userId : const {},
    ]);
  }
}

abstract class CopyWith$Input$SendNotificationInput<TRes> {
  factory CopyWith$Input$SendNotificationInput(
    Input$SendNotificationInput instance,
    TRes Function(Input$SendNotificationInput) then,
  ) = _CopyWithImpl$Input$SendNotificationInput;

  factory CopyWith$Input$SendNotificationInput.stub(TRes res) =
      _CopyWithStubImpl$Input$SendNotificationInput;

  TRes call({
    String? body,
    String? data,
    String? title,
    String? topic,
    String? userId,
  });
}

class _CopyWithImpl$Input$SendNotificationInput<TRes>
    implements CopyWith$Input$SendNotificationInput<TRes> {
  _CopyWithImpl$Input$SendNotificationInput(this._instance, this._then);

  final Input$SendNotificationInput _instance;

  final TRes Function(Input$SendNotificationInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? body = _undefined,
    Object? data = _undefined,
    Object? title = _undefined,
    Object? topic = _undefined,
    Object? userId = _undefined,
  }) => _then(
    Input$SendNotificationInput._({
      ..._instance._$data,
      if (body != _undefined && body != null) 'body': (body as String),
      if (data != _undefined) 'data': (data as String?),
      if (title != _undefined && title != null) 'title': (title as String),
      if (topic != _undefined) 'topic': (topic as String?),
      if (userId != _undefined) 'userId': (userId as String?),
    }),
  );
}

class _CopyWithStubImpl$Input$SendNotificationInput<TRes>
    implements CopyWith$Input$SendNotificationInput<TRes> {
  _CopyWithStubImpl$Input$SendNotificationInput(this._res);

  TRes _res;

  call({
    String? body,
    String? data,
    String? title,
    String? topic,
    String? userId,
  }) => _res;
}

class Input$SendOtpInput {
  factory Input$SendOtpInput({
    required String input,
    required Enum$VerificationType type,
  }) => Input$SendOtpInput._({r'input': input, r'type': type});

  Input$SendOtpInput._(this._$data);

  factory Input$SendOtpInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = (l$input as String);
    final l$type = data['type'];
    result$data['type'] = fromJson$Enum$VerificationType((l$type as String));
    return Input$SendOtpInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get input => (_$data['input'] as String);

  Enum$VerificationType get type => (_$data['type'] as Enum$VerificationType);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input;
    final l$type = type;
    result$data['type'] = toJson$Enum$VerificationType(l$type);
    return result$data;
  }

  CopyWith$Input$SendOtpInput<Input$SendOtpInput> get copyWith =>
      CopyWith$Input$SendOtpInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$SendOtpInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$input = input;
    final lOther$input = other.input;
    if (l$input != lOther$input) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$input = input;
    final l$type = type;
    return Object.hashAll([l$input, l$type]);
  }
}

abstract class CopyWith$Input$SendOtpInput<TRes> {
  factory CopyWith$Input$SendOtpInput(
    Input$SendOtpInput instance,
    TRes Function(Input$SendOtpInput) then,
  ) = _CopyWithImpl$Input$SendOtpInput;

  factory CopyWith$Input$SendOtpInput.stub(TRes res) =
      _CopyWithStubImpl$Input$SendOtpInput;

  TRes call({String? input, Enum$VerificationType? type});
}

class _CopyWithImpl$Input$SendOtpInput<TRes>
    implements CopyWith$Input$SendOtpInput<TRes> {
  _CopyWithImpl$Input$SendOtpInput(this._instance, this._then);

  final Input$SendOtpInput _instance;

  final TRes Function(Input$SendOtpInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({Object? input = _undefined, Object? type = _undefined}) => _then(
    Input$SendOtpInput._({
      ..._instance._$data,
      if (input != _undefined && input != null) 'input': (input as String),
      if (type != _undefined && type != null)
        'type': (type as Enum$VerificationType),
    }),
  );
}

class _CopyWithStubImpl$Input$SendOtpInput<TRes>
    implements CopyWith$Input$SendOtpInput<TRes> {
  _CopyWithStubImpl$Input$SendOtpInput(this._res);

  TRes _res;

  call({String? input, Enum$VerificationType? type}) => _res;
}

class Input$StopInput {
  factory Input$StopInput({
    String? instruction,
    required List<Input$ItemInput> items,
    required Input$LocationInput location,
    String? reciept,
    Enum$StopDeliveryStatus? status,
  }) => Input$StopInput._({
    if (instruction != null) r'instruction': instruction,
    r'items': items,
    r'location': location,
    if (reciept != null) r'reciept': reciept,
    if (status != null) r'status': status,
  });

  Input$StopInput._(this._$data);

  factory Input$StopInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('instruction')) {
      final l$instruction = data['instruction'];
      result$data['instruction'] = (l$instruction as String?);
    }
    final l$items = data['items'];
    result$data['items'] = (l$items as List<dynamic>)
        .map((e) => Input$ItemInput.fromJson((e as Map<String, dynamic>)))
        .toList();
    final l$location = data['location'];
    result$data['location'] = Input$LocationInput.fromJson(
      (l$location as Map<String, dynamic>),
    );
    if (data.containsKey('reciept')) {
      final l$reciept = data['reciept'];
      result$data['reciept'] = (l$reciept as String?);
    }
    if (data.containsKey('status')) {
      final l$status = data['status'];
      result$data['status'] = l$status == null
          ? null
          : fromJson$Enum$StopDeliveryStatus((l$status as String));
    }
    return Input$StopInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get instruction => (_$data['instruction'] as String?);

  List<Input$ItemInput> get items => (_$data['items'] as List<Input$ItemInput>);

  Input$LocationInput get location =>
      (_$data['location'] as Input$LocationInput);

  String? get reciept => (_$data['reciept'] as String?);

  Enum$StopDeliveryStatus? get status =>
      (_$data['status'] as Enum$StopDeliveryStatus?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('instruction')) {
      final l$instruction = instruction;
      result$data['instruction'] = l$instruction;
    }
    final l$items = items;
    result$data['items'] = l$items.map((e) => e.toJson()).toList();
    final l$location = location;
    result$data['location'] = l$location.toJson();
    if (_$data.containsKey('reciept')) {
      final l$reciept = reciept;
      result$data['reciept'] = l$reciept;
    }
    if (_$data.containsKey('status')) {
      final l$status = status;
      result$data['status'] = l$status == null
          ? null
          : toJson$Enum$StopDeliveryStatus(l$status);
    }
    return result$data;
  }

  CopyWith$Input$StopInput<Input$StopInput> get copyWith =>
      CopyWith$Input$StopInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$StopInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$instruction = instruction;
    final lOther$instruction = other.instruction;
    if (_$data.containsKey('instruction') !=
        other._$data.containsKey('instruction')) {
      return false;
    }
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
    final l$reciept = reciept;
    final lOther$reciept = other.reciept;
    if (_$data.containsKey('reciept') != other._$data.containsKey('reciept')) {
      return false;
    }
    if (l$reciept != lOther$reciept) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (_$data.containsKey('status') != other._$data.containsKey('status')) {
      return false;
    }
    if (l$status != lOther$status) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$instruction = instruction;
    final l$items = items;
    final l$location = location;
    final l$reciept = reciept;
    final l$status = status;
    return Object.hashAll([
      _$data.containsKey('instruction') ? l$instruction : const {},
      Object.hashAll(l$items.map((v) => v)),
      l$location,
      _$data.containsKey('reciept') ? l$reciept : const {},
      _$data.containsKey('status') ? l$status : const {},
    ]);
  }
}

abstract class CopyWith$Input$StopInput<TRes> {
  factory CopyWith$Input$StopInput(
    Input$StopInput instance,
    TRes Function(Input$StopInput) then,
  ) = _CopyWithImpl$Input$StopInput;

  factory CopyWith$Input$StopInput.stub(TRes res) =
      _CopyWithStubImpl$Input$StopInput;

  TRes call({
    String? instruction,
    List<Input$ItemInput>? items,
    Input$LocationInput? location,
    String? reciept,
    Enum$StopDeliveryStatus? status,
  });
  TRes items(
    Iterable<Input$ItemInput> Function(
      Iterable<CopyWith$Input$ItemInput<Input$ItemInput>>,
    )
    _fn,
  );
  CopyWith$Input$LocationInput<TRes> get location;
}

class _CopyWithImpl$Input$StopInput<TRes>
    implements CopyWith$Input$StopInput<TRes> {
  _CopyWithImpl$Input$StopInput(this._instance, this._then);

  final Input$StopInput _instance;

  final TRes Function(Input$StopInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? instruction = _undefined,
    Object? items = _undefined,
    Object? location = _undefined,
    Object? reciept = _undefined,
    Object? status = _undefined,
  }) => _then(
    Input$StopInput._({
      ..._instance._$data,
      if (instruction != _undefined) 'instruction': (instruction as String?),
      if (items != _undefined && items != null)
        'items': (items as List<Input$ItemInput>),
      if (location != _undefined && location != null)
        'location': (location as Input$LocationInput),
      if (reciept != _undefined) 'reciept': (reciept as String?),
      if (status != _undefined) 'status': (status as Enum$StopDeliveryStatus?),
    }),
  );

  TRes items(
    Iterable<Input$ItemInput> Function(
      Iterable<CopyWith$Input$ItemInput<Input$ItemInput>>,
    )
    _fn,
  ) => call(
    items: _fn(
      _instance.items.map((e) => CopyWith$Input$ItemInput(e, (i) => i)),
    ).toList(),
  );

  CopyWith$Input$LocationInput<TRes> get location {
    final local$location = _instance.location;
    return CopyWith$Input$LocationInput(
      local$location,
      (e) => call(location: e),
    );
  }
}

class _CopyWithStubImpl$Input$StopInput<TRes>
    implements CopyWith$Input$StopInput<TRes> {
  _CopyWithStubImpl$Input$StopInput(this._res);

  TRes _res;

  call({
    String? instruction,
    List<Input$ItemInput>? items,
    Input$LocationInput? location,
    String? reciept,
    Enum$StopDeliveryStatus? status,
  }) => _res;

  items(_fn) => _res;

  CopyWith$Input$LocationInput<TRes> get location =>
      CopyWith$Input$LocationInput.stub(_res);
}

class Input$TransportationInput {
  factory Input$TransportationInput({
    required String color,
    required double manufactureYear,
    required List<String> photoUrl,
    required String registerationNumber,
    required Enum$VehicleType type,
    required Enum$WeightType weightType,
  }) => Input$TransportationInput._({
    r'color': color,
    r'manufactureYear': manufactureYear,
    r'photoUrl': photoUrl,
    r'registerationNumber': registerationNumber,
    r'type': type,
    r'weightType': weightType,
  });

  Input$TransportationInput._(this._$data);

  factory Input$TransportationInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$color = data['color'];
    result$data['color'] = (l$color as String);
    final l$manufactureYear = data['manufactureYear'];
    result$data['manufactureYear'] = (l$manufactureYear as num).toDouble();
    final l$photoUrl = data['photoUrl'];
    result$data['photoUrl'] = (l$photoUrl as List<dynamic>)
        .map((e) => (e as String))
        .toList();
    final l$registerationNumber = data['registerationNumber'];
    result$data['registerationNumber'] = (l$registerationNumber as String);
    final l$type = data['type'];
    result$data['type'] = fromJson$Enum$VehicleType((l$type as String));
    final l$weightType = data['weightType'];
    result$data['weightType'] = fromJson$Enum$WeightType(
      (l$weightType as String),
    );
    return Input$TransportationInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get color => (_$data['color'] as String);

  double get manufactureYear => (_$data['manufactureYear'] as double);

  List<String> get photoUrl => (_$data['photoUrl'] as List<String>);

  String get registerationNumber => (_$data['registerationNumber'] as String);

  Enum$VehicleType get type => (_$data['type'] as Enum$VehicleType);

  Enum$WeightType get weightType => (_$data['weightType'] as Enum$WeightType);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$color = color;
    result$data['color'] = l$color;
    final l$manufactureYear = manufactureYear;
    result$data['manufactureYear'] = l$manufactureYear;
    final l$photoUrl = photoUrl;
    result$data['photoUrl'] = l$photoUrl.map((e) => e).toList();
    final l$registerationNumber = registerationNumber;
    result$data['registerationNumber'] = l$registerationNumber;
    final l$type = type;
    result$data['type'] = toJson$Enum$VehicleType(l$type);
    final l$weightType = weightType;
    result$data['weightType'] = toJson$Enum$WeightType(l$weightType);
    return result$data;
  }

  CopyWith$Input$TransportationInput<Input$TransportationInput> get copyWith =>
      CopyWith$Input$TransportationInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$TransportationInput ||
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
    return true;
  }

  @override
  int get hashCode {
    final l$color = color;
    final l$manufactureYear = manufactureYear;
    final l$photoUrl = photoUrl;
    final l$registerationNumber = registerationNumber;
    final l$type = type;
    final l$weightType = weightType;
    return Object.hashAll([
      l$color,
      l$manufactureYear,
      Object.hashAll(l$photoUrl.map((v) => v)),
      l$registerationNumber,
      l$type,
      l$weightType,
    ]);
  }
}

abstract class CopyWith$Input$TransportationInput<TRes> {
  factory CopyWith$Input$TransportationInput(
    Input$TransportationInput instance,
    TRes Function(Input$TransportationInput) then,
  ) = _CopyWithImpl$Input$TransportationInput;

  factory CopyWith$Input$TransportationInput.stub(TRes res) =
      _CopyWithStubImpl$Input$TransportationInput;

  TRes call({
    String? color,
    double? manufactureYear,
    List<String>? photoUrl,
    String? registerationNumber,
    Enum$VehicleType? type,
    Enum$WeightType? weightType,
  });
}

class _CopyWithImpl$Input$TransportationInput<TRes>
    implements CopyWith$Input$TransportationInput<TRes> {
  _CopyWithImpl$Input$TransportationInput(this._instance, this._then);

  final Input$TransportationInput _instance;

  final TRes Function(Input$TransportationInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? color = _undefined,
    Object? manufactureYear = _undefined,
    Object? photoUrl = _undefined,
    Object? registerationNumber = _undefined,
    Object? type = _undefined,
    Object? weightType = _undefined,
  }) => _then(
    Input$TransportationInput._({
      ..._instance._$data,
      if (color != _undefined && color != null) 'color': (color as String),
      if (manufactureYear != _undefined && manufactureYear != null)
        'manufactureYear': (manufactureYear as double),
      if (photoUrl != _undefined && photoUrl != null)
        'photoUrl': (photoUrl as List<String>),
      if (registerationNumber != _undefined && registerationNumber != null)
        'registerationNumber': (registerationNumber as String),
      if (type != _undefined && type != null)
        'type': (type as Enum$VehicleType),
      if (weightType != _undefined && weightType != null)
        'weightType': (weightType as Enum$WeightType),
    }),
  );
}

class _CopyWithStubImpl$Input$TransportationInput<TRes>
    implements CopyWith$Input$TransportationInput<TRes> {
  _CopyWithStubImpl$Input$TransportationInput(this._res);

  TRes _res;

  call({
    String? color,
    double? manufactureYear,
    List<String>? photoUrl,
    String? registerationNumber,
    Enum$VehicleType? type,
    Enum$WeightType? weightType,
  }) => _res;
}

class Input$UpdateDeliveryInput {
  factory Input$UpdateDeliveryInput({
    Input$LocationInput? dropOff,
    required String id,
    List<Input$PackageInput>? packages,
    Input$LocationInput? pickUp,
    Input$RecipientInput? recipient,
    Enum$DeliveryStatus? status,
    List<Input$StopInput>? stops,
    Enum$DeliveryType? type,
  }) => Input$UpdateDeliveryInput._({
    if (dropOff != null) r'dropOff': dropOff,
    r'id': id,
    if (packages != null) r'packages': packages,
    if (pickUp != null) r'pickUp': pickUp,
    if (recipient != null) r'recipient': recipient,
    if (status != null) r'status': status,
    if (stops != null) r'stops': stops,
    if (type != null) r'type': type,
  });

  Input$UpdateDeliveryInput._(this._$data);

  factory Input$UpdateDeliveryInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('dropOff')) {
      final l$dropOff = data['dropOff'];
      result$data['dropOff'] = l$dropOff == null
          ? null
          : Input$LocationInput.fromJson((l$dropOff as Map<String, dynamic>));
    }
    final l$id = data['id'];
    result$data['id'] = (l$id as String);
    if (data.containsKey('packages')) {
      final l$packages = data['packages'];
      result$data['packages'] = (l$packages as List<dynamic>?)
          ?.map((e) => Input$PackageInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('pickUp')) {
      final l$pickUp = data['pickUp'];
      result$data['pickUp'] = l$pickUp == null
          ? null
          : Input$LocationInput.fromJson((l$pickUp as Map<String, dynamic>));
    }
    if (data.containsKey('recipient')) {
      final l$recipient = data['recipient'];
      result$data['recipient'] = l$recipient == null
          ? null
          : Input$RecipientInput.fromJson(
              (l$recipient as Map<String, dynamic>),
            );
    }
    if (data.containsKey('status')) {
      final l$status = data['status'];
      result$data['status'] = l$status == null
          ? null
          : fromJson$Enum$DeliveryStatus((l$status as String));
    }
    if (data.containsKey('stops')) {
      final l$stops = data['stops'];
      result$data['stops'] = (l$stops as List<dynamic>?)
          ?.map((e) => Input$StopInput.fromJson((e as Map<String, dynamic>)))
          .toList();
    }
    if (data.containsKey('type')) {
      final l$type = data['type'];
      result$data['type'] = l$type == null
          ? null
          : fromJson$Enum$DeliveryType((l$type as String));
    }
    return Input$UpdateDeliveryInput._(result$data);
  }

  Map<String, dynamic> _$data;

  Input$LocationInput? get dropOff =>
      (_$data['dropOff'] as Input$LocationInput?);

  String get id => (_$data['id'] as String);

  List<Input$PackageInput>? get packages =>
      (_$data['packages'] as List<Input$PackageInput>?);

  Input$LocationInput? get pickUp => (_$data['pickUp'] as Input$LocationInput?);

  Input$RecipientInput? get recipient =>
      (_$data['recipient'] as Input$RecipientInput?);

  Enum$DeliveryStatus? get status => (_$data['status'] as Enum$DeliveryStatus?);

  List<Input$StopInput>? get stops =>
      (_$data['stops'] as List<Input$StopInput>?);

  Enum$DeliveryType? get type => (_$data['type'] as Enum$DeliveryType?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('dropOff')) {
      final l$dropOff = dropOff;
      result$data['dropOff'] = l$dropOff?.toJson();
    }
    final l$id = id;
    result$data['id'] = l$id;
    if (_$data.containsKey('packages')) {
      final l$packages = packages;
      result$data['packages'] = l$packages?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('pickUp')) {
      final l$pickUp = pickUp;
      result$data['pickUp'] = l$pickUp?.toJson();
    }
    if (_$data.containsKey('recipient')) {
      final l$recipient = recipient;
      result$data['recipient'] = l$recipient?.toJson();
    }
    if (_$data.containsKey('status')) {
      final l$status = status;
      result$data['status'] = l$status == null
          ? null
          : toJson$Enum$DeliveryStatus(l$status);
    }
    if (_$data.containsKey('stops')) {
      final l$stops = stops;
      result$data['stops'] = l$stops?.map((e) => e.toJson()).toList();
    }
    if (_$data.containsKey('type')) {
      final l$type = type;
      result$data['type'] = l$type == null
          ? null
          : toJson$Enum$DeliveryType(l$type);
    }
    return result$data;
  }

  CopyWith$Input$UpdateDeliveryInput<Input$UpdateDeliveryInput> get copyWith =>
      CopyWith$Input$UpdateDeliveryInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$UpdateDeliveryInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$dropOff = dropOff;
    final lOther$dropOff = other.dropOff;
    if (_$data.containsKey('dropOff') != other._$data.containsKey('dropOff')) {
      return false;
    }
    if (l$dropOff != lOther$dropOff) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$packages = packages;
    final lOther$packages = other.packages;
    if (_$data.containsKey('packages') !=
        other._$data.containsKey('packages')) {
      return false;
    }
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
    final l$pickUp = pickUp;
    final lOther$pickUp = other.pickUp;
    if (_$data.containsKey('pickUp') != other._$data.containsKey('pickUp')) {
      return false;
    }
    if (l$pickUp != lOther$pickUp) {
      return false;
    }
    final l$recipient = recipient;
    final lOther$recipient = other.recipient;
    if (_$data.containsKey('recipient') !=
        other._$data.containsKey('recipient')) {
      return false;
    }
    if (l$recipient != lOther$recipient) {
      return false;
    }
    final l$status = status;
    final lOther$status = other.status;
    if (_$data.containsKey('status') != other._$data.containsKey('status')) {
      return false;
    }
    if (l$status != lOther$status) {
      return false;
    }
    final l$stops = stops;
    final lOther$stops = other.stops;
    if (_$data.containsKey('stops') != other._$data.containsKey('stops')) {
      return false;
    }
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
    final l$type = type;
    final lOther$type = other.type;
    if (_$data.containsKey('type') != other._$data.containsKey('type')) {
      return false;
    }
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$dropOff = dropOff;
    final l$id = id;
    final l$packages = packages;
    final l$pickUp = pickUp;
    final l$recipient = recipient;
    final l$status = status;
    final l$stops = stops;
    final l$type = type;
    return Object.hashAll([
      _$data.containsKey('dropOff') ? l$dropOff : const {},
      l$id,
      _$data.containsKey('packages')
          ? l$packages == null
                ? null
                : Object.hashAll(l$packages.map((v) => v))
          : const {},
      _$data.containsKey('pickUp') ? l$pickUp : const {},
      _$data.containsKey('recipient') ? l$recipient : const {},
      _$data.containsKey('status') ? l$status : const {},
      _$data.containsKey('stops')
          ? l$stops == null
                ? null
                : Object.hashAll(l$stops.map((v) => v))
          : const {},
      _$data.containsKey('type') ? l$type : const {},
    ]);
  }
}

abstract class CopyWith$Input$UpdateDeliveryInput<TRes> {
  factory CopyWith$Input$UpdateDeliveryInput(
    Input$UpdateDeliveryInput instance,
    TRes Function(Input$UpdateDeliveryInput) then,
  ) = _CopyWithImpl$Input$UpdateDeliveryInput;

  factory CopyWith$Input$UpdateDeliveryInput.stub(TRes res) =
      _CopyWithStubImpl$Input$UpdateDeliveryInput;

  TRes call({
    Input$LocationInput? dropOff,
    String? id,
    List<Input$PackageInput>? packages,
    Input$LocationInput? pickUp,
    Input$RecipientInput? recipient,
    Enum$DeliveryStatus? status,
    List<Input$StopInput>? stops,
    Enum$DeliveryType? type,
  });
  CopyWith$Input$LocationInput<TRes> get dropOff;
  TRes packages(
    Iterable<Input$PackageInput>? Function(
      Iterable<CopyWith$Input$PackageInput<Input$PackageInput>>?,
    )
    _fn,
  );
  CopyWith$Input$LocationInput<TRes> get pickUp;
  CopyWith$Input$RecipientInput<TRes> get recipient;
  TRes stops(
    Iterable<Input$StopInput>? Function(
      Iterable<CopyWith$Input$StopInput<Input$StopInput>>?,
    )
    _fn,
  );
}

class _CopyWithImpl$Input$UpdateDeliveryInput<TRes>
    implements CopyWith$Input$UpdateDeliveryInput<TRes> {
  _CopyWithImpl$Input$UpdateDeliveryInput(this._instance, this._then);

  final Input$UpdateDeliveryInput _instance;

  final TRes Function(Input$UpdateDeliveryInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? dropOff = _undefined,
    Object? id = _undefined,
    Object? packages = _undefined,
    Object? pickUp = _undefined,
    Object? recipient = _undefined,
    Object? status = _undefined,
    Object? stops = _undefined,
    Object? type = _undefined,
  }) => _then(
    Input$UpdateDeliveryInput._({
      ..._instance._$data,
      if (dropOff != _undefined) 'dropOff': (dropOff as Input$LocationInput?),
      if (id != _undefined && id != null) 'id': (id as String),
      if (packages != _undefined)
        'packages': (packages as List<Input$PackageInput>?),
      if (pickUp != _undefined) 'pickUp': (pickUp as Input$LocationInput?),
      if (recipient != _undefined)
        'recipient': (recipient as Input$RecipientInput?),
      if (status != _undefined) 'status': (status as Enum$DeliveryStatus?),
      if (stops != _undefined) 'stops': (stops as List<Input$StopInput>?),
      if (type != _undefined) 'type': (type as Enum$DeliveryType?),
    }),
  );

  CopyWith$Input$LocationInput<TRes> get dropOff {
    final local$dropOff = _instance.dropOff;
    return local$dropOff == null
        ? CopyWith$Input$LocationInput.stub(_then(_instance))
        : CopyWith$Input$LocationInput(local$dropOff, (e) => call(dropOff: e));
  }

  TRes packages(
    Iterable<Input$PackageInput>? Function(
      Iterable<CopyWith$Input$PackageInput<Input$PackageInput>>?,
    )
    _fn,
  ) => call(
    packages: _fn(
      _instance.packages?.map((e) => CopyWith$Input$PackageInput(e, (i) => i)),
    )?.toList(),
  );

  CopyWith$Input$LocationInput<TRes> get pickUp {
    final local$pickUp = _instance.pickUp;
    return local$pickUp == null
        ? CopyWith$Input$LocationInput.stub(_then(_instance))
        : CopyWith$Input$LocationInput(local$pickUp, (e) => call(pickUp: e));
  }

  CopyWith$Input$RecipientInput<TRes> get recipient {
    final local$recipient = _instance.recipient;
    return local$recipient == null
        ? CopyWith$Input$RecipientInput.stub(_then(_instance))
        : CopyWith$Input$RecipientInput(
            local$recipient,
            (e) => call(recipient: e),
          );
  }

  TRes stops(
    Iterable<Input$StopInput>? Function(
      Iterable<CopyWith$Input$StopInput<Input$StopInput>>?,
    )
    _fn,
  ) => call(
    stops: _fn(
      _instance.stops?.map((e) => CopyWith$Input$StopInput(e, (i) => i)),
    )?.toList(),
  );
}

class _CopyWithStubImpl$Input$UpdateDeliveryInput<TRes>
    implements CopyWith$Input$UpdateDeliveryInput<TRes> {
  _CopyWithStubImpl$Input$UpdateDeliveryInput(this._res);

  TRes _res;

  call({
    Input$LocationInput? dropOff,
    String? id,
    List<Input$PackageInput>? packages,
    Input$LocationInput? pickUp,
    Input$RecipientInput? recipient,
    Enum$DeliveryStatus? status,
    List<Input$StopInput>? stops,
    Enum$DeliveryType? type,
  }) => _res;

  CopyWith$Input$LocationInput<TRes> get dropOff =>
      CopyWith$Input$LocationInput.stub(_res);

  packages(_fn) => _res;

  CopyWith$Input$LocationInput<TRes> get pickUp =>
      CopyWith$Input$LocationInput.stub(_res);

  CopyWith$Input$RecipientInput<TRes> get recipient =>
      CopyWith$Input$RecipientInput.stub(_res);

  stops(_fn) => _res;
}

class Input$UpdateKycInput {
  factory Input$UpdateKycInput({
    String? expiryDate,
    required String id,
    String? idNumber,
    String? issueDate,
    List<String>? photoUrl,
    Enum$IDType? type,
  }) => Input$UpdateKycInput._({
    if (expiryDate != null) r'expiryDate': expiryDate,
    r'id': id,
    if (idNumber != null) r'idNumber': idNumber,
    if (issueDate != null) r'issueDate': issueDate,
    if (photoUrl != null) r'photoUrl': photoUrl,
    if (type != null) r'type': type,
  });

  Input$UpdateKycInput._(this._$data);

  factory Input$UpdateKycInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('expiryDate')) {
      final l$expiryDate = data['expiryDate'];
      result$data['expiryDate'] = (l$expiryDate as String?);
    }
    final l$id = data['id'];
    result$data['id'] = (l$id as String);
    if (data.containsKey('idNumber')) {
      final l$idNumber = data['idNumber'];
      result$data['idNumber'] = (l$idNumber as String?);
    }
    if (data.containsKey('issueDate')) {
      final l$issueDate = data['issueDate'];
      result$data['issueDate'] = (l$issueDate as String?);
    }
    if (data.containsKey('photoUrl')) {
      final l$photoUrl = data['photoUrl'];
      result$data['photoUrl'] = (l$photoUrl as List<dynamic>?)
          ?.map((e) => (e as String))
          .toList();
    }
    if (data.containsKey('type')) {
      final l$type = data['type'];
      result$data['type'] = l$type == null
          ? null
          : fromJson$Enum$IDType((l$type as String));
    }
    return Input$UpdateKycInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get expiryDate => (_$data['expiryDate'] as String?);

  String get id => (_$data['id'] as String);

  String? get idNumber => (_$data['idNumber'] as String?);

  String? get issueDate => (_$data['issueDate'] as String?);

  List<String>? get photoUrl => (_$data['photoUrl'] as List<String>?);

  Enum$IDType? get type => (_$data['type'] as Enum$IDType?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('expiryDate')) {
      final l$expiryDate = expiryDate;
      result$data['expiryDate'] = l$expiryDate;
    }
    final l$id = id;
    result$data['id'] = l$id;
    if (_$data.containsKey('idNumber')) {
      final l$idNumber = idNumber;
      result$data['idNumber'] = l$idNumber;
    }
    if (_$data.containsKey('issueDate')) {
      final l$issueDate = issueDate;
      result$data['issueDate'] = l$issueDate;
    }
    if (_$data.containsKey('photoUrl')) {
      final l$photoUrl = photoUrl;
      result$data['photoUrl'] = l$photoUrl?.map((e) => e).toList();
    }
    if (_$data.containsKey('type')) {
      final l$type = type;
      result$data['type'] = l$type == null ? null : toJson$Enum$IDType(l$type);
    }
    return result$data;
  }

  CopyWith$Input$UpdateKycInput<Input$UpdateKycInput> get copyWith =>
      CopyWith$Input$UpdateKycInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$UpdateKycInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$expiryDate = expiryDate;
    final lOther$expiryDate = other.expiryDate;
    if (_$data.containsKey('expiryDate') !=
        other._$data.containsKey('expiryDate')) {
      return false;
    }
    if (l$expiryDate != lOther$expiryDate) {
      return false;
    }
    final l$id = id;
    final lOther$id = other.id;
    if (l$id != lOther$id) {
      return false;
    }
    final l$idNumber = idNumber;
    final lOther$idNumber = other.idNumber;
    if (_$data.containsKey('idNumber') !=
        other._$data.containsKey('idNumber')) {
      return false;
    }
    if (l$idNumber != lOther$idNumber) {
      return false;
    }
    final l$issueDate = issueDate;
    final lOther$issueDate = other.issueDate;
    if (_$data.containsKey('issueDate') !=
        other._$data.containsKey('issueDate')) {
      return false;
    }
    if (l$issueDate != lOther$issueDate) {
      return false;
    }
    final l$photoUrl = photoUrl;
    final lOther$photoUrl = other.photoUrl;
    if (_$data.containsKey('photoUrl') !=
        other._$data.containsKey('photoUrl')) {
      return false;
    }
    if (l$photoUrl != null && lOther$photoUrl != null) {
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
    } else if (l$photoUrl != lOther$photoUrl) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (_$data.containsKey('type') != other._$data.containsKey('type')) {
      return false;
    }
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$expiryDate = expiryDate;
    final l$id = id;
    final l$idNumber = idNumber;
    final l$issueDate = issueDate;
    final l$photoUrl = photoUrl;
    final l$type = type;
    return Object.hashAll([
      _$data.containsKey('expiryDate') ? l$expiryDate : const {},
      l$id,
      _$data.containsKey('idNumber') ? l$idNumber : const {},
      _$data.containsKey('issueDate') ? l$issueDate : const {},
      _$data.containsKey('photoUrl')
          ? l$photoUrl == null
                ? null
                : Object.hashAll(l$photoUrl.map((v) => v))
          : const {},
      _$data.containsKey('type') ? l$type : const {},
    ]);
  }
}

abstract class CopyWith$Input$UpdateKycInput<TRes> {
  factory CopyWith$Input$UpdateKycInput(
    Input$UpdateKycInput instance,
    TRes Function(Input$UpdateKycInput) then,
  ) = _CopyWithImpl$Input$UpdateKycInput;

  factory CopyWith$Input$UpdateKycInput.stub(TRes res) =
      _CopyWithStubImpl$Input$UpdateKycInput;

  TRes call({
    String? expiryDate,
    String? id,
    String? idNumber,
    String? issueDate,
    List<String>? photoUrl,
    Enum$IDType? type,
  });
}

class _CopyWithImpl$Input$UpdateKycInput<TRes>
    implements CopyWith$Input$UpdateKycInput<TRes> {
  _CopyWithImpl$Input$UpdateKycInput(this._instance, this._then);

  final Input$UpdateKycInput _instance;

  final TRes Function(Input$UpdateKycInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? expiryDate = _undefined,
    Object? id = _undefined,
    Object? idNumber = _undefined,
    Object? issueDate = _undefined,
    Object? photoUrl = _undefined,
    Object? type = _undefined,
  }) => _then(
    Input$UpdateKycInput._({
      ..._instance._$data,
      if (expiryDate != _undefined) 'expiryDate': (expiryDate as String?),
      if (id != _undefined && id != null) 'id': (id as String),
      if (idNumber != _undefined) 'idNumber': (idNumber as String?),
      if (issueDate != _undefined) 'issueDate': (issueDate as String?),
      if (photoUrl != _undefined) 'photoUrl': (photoUrl as List<String>?),
      if (type != _undefined) 'type': (type as Enum$IDType?),
    }),
  );
}

class _CopyWithStubImpl$Input$UpdateKycInput<TRes>
    implements CopyWith$Input$UpdateKycInput<TRes> {
  _CopyWithStubImpl$Input$UpdateKycInput(this._res);

  TRes _res;

  call({
    String? expiryDate,
    String? id,
    String? idNumber,
    String? issueDate,
    List<String>? photoUrl,
    Enum$IDType? type,
  }) => _res;
}

class Input$UpdatePartnerDetailInput {
  factory Input$UpdatePartnerDetailInput({
    List<Input$AvailabilityInput>? availability,
    Enum$BloodGroup? bloodGroup,
    String? emergencyNumber,
    String? operationAreaLGA,
    String? operationAreaRegion,
    String? operationAreaState,
    Input$TransportationInput? transportation,
  }) => Input$UpdatePartnerDetailInput._({
    if (availability != null) r'availability': availability,
    if (bloodGroup != null) r'bloodGroup': bloodGroup,
    if (emergencyNumber != null) r'emergencyNumber': emergencyNumber,
    if (operationAreaLGA != null) r'operationAreaLGA': operationAreaLGA,
    if (operationAreaRegion != null)
      r'operationAreaRegion': operationAreaRegion,
    if (operationAreaState != null) r'operationAreaState': operationAreaState,
    if (transportation != null) r'transportation': transportation,
  });

  Input$UpdatePartnerDetailInput._(this._$data);

  factory Input$UpdatePartnerDetailInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('availability')) {
      final l$availability = data['availability'];
      result$data['availability'] = (l$availability as List<dynamic>?)
          ?.map(
            (e) =>
                Input$AvailabilityInput.fromJson((e as Map<String, dynamic>)),
          )
          .toList();
    }
    if (data.containsKey('bloodGroup')) {
      final l$bloodGroup = data['bloodGroup'];
      result$data['bloodGroup'] = l$bloodGroup == null
          ? null
          : fromJson$Enum$BloodGroup((l$bloodGroup as String));
    }
    if (data.containsKey('emergencyNumber')) {
      final l$emergencyNumber = data['emergencyNumber'];
      result$data['emergencyNumber'] = (l$emergencyNumber as String?);
    }
    if (data.containsKey('operationAreaLGA')) {
      final l$operationAreaLGA = data['operationAreaLGA'];
      result$data['operationAreaLGA'] = (l$operationAreaLGA as String?);
    }
    if (data.containsKey('operationAreaRegion')) {
      final l$operationAreaRegion = data['operationAreaRegion'];
      result$data['operationAreaRegion'] = (l$operationAreaRegion as String?);
    }
    if (data.containsKey('operationAreaState')) {
      final l$operationAreaState = data['operationAreaState'];
      result$data['operationAreaState'] = (l$operationAreaState as String?);
    }
    if (data.containsKey('transportation')) {
      final l$transportation = data['transportation'];
      result$data['transportation'] = l$transportation == null
          ? null
          : Input$TransportationInput.fromJson(
              (l$transportation as Map<String, dynamic>),
            );
    }
    return Input$UpdatePartnerDetailInput._(result$data);
  }

  Map<String, dynamic> _$data;

  List<Input$AvailabilityInput>? get availability =>
      (_$data['availability'] as List<Input$AvailabilityInput>?);

  Enum$BloodGroup? get bloodGroup => (_$data['bloodGroup'] as Enum$BloodGroup?);

  String? get emergencyNumber => (_$data['emergencyNumber'] as String?);

  String? get operationAreaLGA => (_$data['operationAreaLGA'] as String?);

  String? get operationAreaRegion => (_$data['operationAreaRegion'] as String?);

  String? get operationAreaState => (_$data['operationAreaState'] as String?);

  Input$TransportationInput? get transportation =>
      (_$data['transportation'] as Input$TransportationInput?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('availability')) {
      final l$availability = availability;
      result$data['availability'] = l$availability
          ?.map((e) => e.toJson())
          .toList();
    }
    if (_$data.containsKey('bloodGroup')) {
      final l$bloodGroup = bloodGroup;
      result$data['bloodGroup'] = l$bloodGroup == null
          ? null
          : toJson$Enum$BloodGroup(l$bloodGroup);
    }
    if (_$data.containsKey('emergencyNumber')) {
      final l$emergencyNumber = emergencyNumber;
      result$data['emergencyNumber'] = l$emergencyNumber;
    }
    if (_$data.containsKey('operationAreaLGA')) {
      final l$operationAreaLGA = operationAreaLGA;
      result$data['operationAreaLGA'] = l$operationAreaLGA;
    }
    if (_$data.containsKey('operationAreaRegion')) {
      final l$operationAreaRegion = operationAreaRegion;
      result$data['operationAreaRegion'] = l$operationAreaRegion;
    }
    if (_$data.containsKey('operationAreaState')) {
      final l$operationAreaState = operationAreaState;
      result$data['operationAreaState'] = l$operationAreaState;
    }
    if (_$data.containsKey('transportation')) {
      final l$transportation = transportation;
      result$data['transportation'] = l$transportation?.toJson();
    }
    return result$data;
  }

  CopyWith$Input$UpdatePartnerDetailInput<Input$UpdatePartnerDetailInput>
  get copyWith => CopyWith$Input$UpdatePartnerDetailInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$UpdatePartnerDetailInput ||
        runtimeType != other.runtimeType) {
      return false;
    }
    final l$availability = availability;
    final lOther$availability = other.availability;
    if (_$data.containsKey('availability') !=
        other._$data.containsKey('availability')) {
      return false;
    }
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
    if (_$data.containsKey('bloodGroup') !=
        other._$data.containsKey('bloodGroup')) {
      return false;
    }
    if (l$bloodGroup != lOther$bloodGroup) {
      return false;
    }
    final l$emergencyNumber = emergencyNumber;
    final lOther$emergencyNumber = other.emergencyNumber;
    if (_$data.containsKey('emergencyNumber') !=
        other._$data.containsKey('emergencyNumber')) {
      return false;
    }
    if (l$emergencyNumber != lOther$emergencyNumber) {
      return false;
    }
    final l$operationAreaLGA = operationAreaLGA;
    final lOther$operationAreaLGA = other.operationAreaLGA;
    if (_$data.containsKey('operationAreaLGA') !=
        other._$data.containsKey('operationAreaLGA')) {
      return false;
    }
    if (l$operationAreaLGA != lOther$operationAreaLGA) {
      return false;
    }
    final l$operationAreaRegion = operationAreaRegion;
    final lOther$operationAreaRegion = other.operationAreaRegion;
    if (_$data.containsKey('operationAreaRegion') !=
        other._$data.containsKey('operationAreaRegion')) {
      return false;
    }
    if (l$operationAreaRegion != lOther$operationAreaRegion) {
      return false;
    }
    final l$operationAreaState = operationAreaState;
    final lOther$operationAreaState = other.operationAreaState;
    if (_$data.containsKey('operationAreaState') !=
        other._$data.containsKey('operationAreaState')) {
      return false;
    }
    if (l$operationAreaState != lOther$operationAreaState) {
      return false;
    }
    final l$transportation = transportation;
    final lOther$transportation = other.transportation;
    if (_$data.containsKey('transportation') !=
        other._$data.containsKey('transportation')) {
      return false;
    }
    if (l$transportation != lOther$transportation) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$availability = availability;
    final l$bloodGroup = bloodGroup;
    final l$emergencyNumber = emergencyNumber;
    final l$operationAreaLGA = operationAreaLGA;
    final l$operationAreaRegion = operationAreaRegion;
    final l$operationAreaState = operationAreaState;
    final l$transportation = transportation;
    return Object.hashAll([
      _$data.containsKey('availability')
          ? l$availability == null
                ? null
                : Object.hashAll(l$availability.map((v) => v))
          : const {},
      _$data.containsKey('bloodGroup') ? l$bloodGroup : const {},
      _$data.containsKey('emergencyNumber') ? l$emergencyNumber : const {},
      _$data.containsKey('operationAreaLGA') ? l$operationAreaLGA : const {},
      _$data.containsKey('operationAreaRegion')
          ? l$operationAreaRegion
          : const {},
      _$data.containsKey('operationAreaState')
          ? l$operationAreaState
          : const {},
      _$data.containsKey('transportation') ? l$transportation : const {},
    ]);
  }
}

abstract class CopyWith$Input$UpdatePartnerDetailInput<TRes> {
  factory CopyWith$Input$UpdatePartnerDetailInput(
    Input$UpdatePartnerDetailInput instance,
    TRes Function(Input$UpdatePartnerDetailInput) then,
  ) = _CopyWithImpl$Input$UpdatePartnerDetailInput;

  factory CopyWith$Input$UpdatePartnerDetailInput.stub(TRes res) =
      _CopyWithStubImpl$Input$UpdatePartnerDetailInput;

  TRes call({
    List<Input$AvailabilityInput>? availability,
    Enum$BloodGroup? bloodGroup,
    String? emergencyNumber,
    String? operationAreaLGA,
    String? operationAreaRegion,
    String? operationAreaState,
    Input$TransportationInput? transportation,
  });
  TRes availability(
    Iterable<Input$AvailabilityInput>? Function(
      Iterable<CopyWith$Input$AvailabilityInput<Input$AvailabilityInput>>?,
    )
    _fn,
  );
  CopyWith$Input$TransportationInput<TRes> get transportation;
}

class _CopyWithImpl$Input$UpdatePartnerDetailInput<TRes>
    implements CopyWith$Input$UpdatePartnerDetailInput<TRes> {
  _CopyWithImpl$Input$UpdatePartnerDetailInput(this._instance, this._then);

  final Input$UpdatePartnerDetailInput _instance;

  final TRes Function(Input$UpdatePartnerDetailInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? availability = _undefined,
    Object? bloodGroup = _undefined,
    Object? emergencyNumber = _undefined,
    Object? operationAreaLGA = _undefined,
    Object? operationAreaRegion = _undefined,
    Object? operationAreaState = _undefined,
    Object? transportation = _undefined,
  }) => _then(
    Input$UpdatePartnerDetailInput._({
      ..._instance._$data,
      if (availability != _undefined)
        'availability': (availability as List<Input$AvailabilityInput>?),
      if (bloodGroup != _undefined)
        'bloodGroup': (bloodGroup as Enum$BloodGroup?),
      if (emergencyNumber != _undefined)
        'emergencyNumber': (emergencyNumber as String?),
      if (operationAreaLGA != _undefined)
        'operationAreaLGA': (operationAreaLGA as String?),
      if (operationAreaRegion != _undefined)
        'operationAreaRegion': (operationAreaRegion as String?),
      if (operationAreaState != _undefined)
        'operationAreaState': (operationAreaState as String?),
      if (transportation != _undefined)
        'transportation': (transportation as Input$TransportationInput?),
    }),
  );

  TRes availability(
    Iterable<Input$AvailabilityInput>? Function(
      Iterable<CopyWith$Input$AvailabilityInput<Input$AvailabilityInput>>?,
    )
    _fn,
  ) => call(
    availability: _fn(
      _instance.availability?.map(
        (e) => CopyWith$Input$AvailabilityInput(e, (i) => i),
      ),
    )?.toList(),
  );

  CopyWith$Input$TransportationInput<TRes> get transportation {
    final local$transportation = _instance.transportation;
    return local$transportation == null
        ? CopyWith$Input$TransportationInput.stub(_then(_instance))
        : CopyWith$Input$TransportationInput(
            local$transportation,
            (e) => call(transportation: e),
          );
  }
}

class _CopyWithStubImpl$Input$UpdatePartnerDetailInput<TRes>
    implements CopyWith$Input$UpdatePartnerDetailInput<TRes> {
  _CopyWithStubImpl$Input$UpdatePartnerDetailInput(this._res);

  TRes _res;

  call({
    List<Input$AvailabilityInput>? availability,
    Enum$BloodGroup? bloodGroup,
    String? emergencyNumber,
    String? operationAreaLGA,
    String? operationAreaRegion,
    String? operationAreaState,
    Input$TransportationInput? transportation,
  }) => _res;

  availability(_fn) => _res;

  CopyWith$Input$TransportationInput<TRes> get transportation =>
      CopyWith$Input$TransportationInput.stub(_res);
}

class Input$UpdateUserInput {
  factory Input$UpdateUserInput({
    String? dateOfBirth,
    String? email,
    String? firstName,
    String? gender,
    String? lastName,
    String? phoneNumber,
  }) => Input$UpdateUserInput._({
    if (dateOfBirth != null) r'dateOfBirth': dateOfBirth,
    if (email != null) r'email': email,
    if (firstName != null) r'firstName': firstName,
    if (gender != null) r'gender': gender,
    if (lastName != null) r'lastName': lastName,
    if (phoneNumber != null) r'phoneNumber': phoneNumber,
  });

  Input$UpdateUserInput._(this._$data);

  factory Input$UpdateUserInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    if (data.containsKey('dateOfBirth')) {
      final l$dateOfBirth = data['dateOfBirth'];
      result$data['dateOfBirth'] = (l$dateOfBirth as String?);
    }
    if (data.containsKey('email')) {
      final l$email = data['email'];
      result$data['email'] = (l$email as String?);
    }
    if (data.containsKey('firstName')) {
      final l$firstName = data['firstName'];
      result$data['firstName'] = (l$firstName as String?);
    }
    if (data.containsKey('gender')) {
      final l$gender = data['gender'];
      result$data['gender'] = (l$gender as String?);
    }
    if (data.containsKey('lastName')) {
      final l$lastName = data['lastName'];
      result$data['lastName'] = (l$lastName as String?);
    }
    if (data.containsKey('phoneNumber')) {
      final l$phoneNumber = data['phoneNumber'];
      result$data['phoneNumber'] = (l$phoneNumber as String?);
    }
    return Input$UpdateUserInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String? get dateOfBirth => (_$data['dateOfBirth'] as String?);

  String? get email => (_$data['email'] as String?);

  String? get firstName => (_$data['firstName'] as String?);

  String? get gender => (_$data['gender'] as String?);

  String? get lastName => (_$data['lastName'] as String?);

  String? get phoneNumber => (_$data['phoneNumber'] as String?);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    if (_$data.containsKey('dateOfBirth')) {
      final l$dateOfBirth = dateOfBirth;
      result$data['dateOfBirth'] = l$dateOfBirth;
    }
    if (_$data.containsKey('email')) {
      final l$email = email;
      result$data['email'] = l$email;
    }
    if (_$data.containsKey('firstName')) {
      final l$firstName = firstName;
      result$data['firstName'] = l$firstName;
    }
    if (_$data.containsKey('gender')) {
      final l$gender = gender;
      result$data['gender'] = l$gender;
    }
    if (_$data.containsKey('lastName')) {
      final l$lastName = lastName;
      result$data['lastName'] = l$lastName;
    }
    if (_$data.containsKey('phoneNumber')) {
      final l$phoneNumber = phoneNumber;
      result$data['phoneNumber'] = l$phoneNumber;
    }
    return result$data;
  }

  CopyWith$Input$UpdateUserInput<Input$UpdateUserInput> get copyWith =>
      CopyWith$Input$UpdateUserInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$UpdateUserInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$dateOfBirth = dateOfBirth;
    final lOther$dateOfBirth = other.dateOfBirth;
    if (_$data.containsKey('dateOfBirth') !=
        other._$data.containsKey('dateOfBirth')) {
      return false;
    }
    if (l$dateOfBirth != lOther$dateOfBirth) {
      return false;
    }
    final l$email = email;
    final lOther$email = other.email;
    if (_$data.containsKey('email') != other._$data.containsKey('email')) {
      return false;
    }
    if (l$email != lOther$email) {
      return false;
    }
    final l$firstName = firstName;
    final lOther$firstName = other.firstName;
    if (_$data.containsKey('firstName') !=
        other._$data.containsKey('firstName')) {
      return false;
    }
    if (l$firstName != lOther$firstName) {
      return false;
    }
    final l$gender = gender;
    final lOther$gender = other.gender;
    if (_$data.containsKey('gender') != other._$data.containsKey('gender')) {
      return false;
    }
    if (l$gender != lOther$gender) {
      return false;
    }
    final l$lastName = lastName;
    final lOther$lastName = other.lastName;
    if (_$data.containsKey('lastName') !=
        other._$data.containsKey('lastName')) {
      return false;
    }
    if (l$lastName != lOther$lastName) {
      return false;
    }
    final l$phoneNumber = phoneNumber;
    final lOther$phoneNumber = other.phoneNumber;
    if (_$data.containsKey('phoneNumber') !=
        other._$data.containsKey('phoneNumber')) {
      return false;
    }
    if (l$phoneNumber != lOther$phoneNumber) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$dateOfBirth = dateOfBirth;
    final l$email = email;
    final l$firstName = firstName;
    final l$gender = gender;
    final l$lastName = lastName;
    final l$phoneNumber = phoneNumber;
    return Object.hashAll([
      _$data.containsKey('dateOfBirth') ? l$dateOfBirth : const {},
      _$data.containsKey('email') ? l$email : const {},
      _$data.containsKey('firstName') ? l$firstName : const {},
      _$data.containsKey('gender') ? l$gender : const {},
      _$data.containsKey('lastName') ? l$lastName : const {},
      _$data.containsKey('phoneNumber') ? l$phoneNumber : const {},
    ]);
  }
}

abstract class CopyWith$Input$UpdateUserInput<TRes> {
  factory CopyWith$Input$UpdateUserInput(
    Input$UpdateUserInput instance,
    TRes Function(Input$UpdateUserInput) then,
  ) = _CopyWithImpl$Input$UpdateUserInput;

  factory CopyWith$Input$UpdateUserInput.stub(TRes res) =
      _CopyWithStubImpl$Input$UpdateUserInput;

  TRes call({
    String? dateOfBirth,
    String? email,
    String? firstName,
    String? gender,
    String? lastName,
    String? phoneNumber,
  });
}

class _CopyWithImpl$Input$UpdateUserInput<TRes>
    implements CopyWith$Input$UpdateUserInput<TRes> {
  _CopyWithImpl$Input$UpdateUserInput(this._instance, this._then);

  final Input$UpdateUserInput _instance;

  final TRes Function(Input$UpdateUserInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? dateOfBirth = _undefined,
    Object? email = _undefined,
    Object? firstName = _undefined,
    Object? gender = _undefined,
    Object? lastName = _undefined,
    Object? phoneNumber = _undefined,
  }) => _then(
    Input$UpdateUserInput._({
      ..._instance._$data,
      if (dateOfBirth != _undefined) 'dateOfBirth': (dateOfBirth as String?),
      if (email != _undefined) 'email': (email as String?),
      if (firstName != _undefined) 'firstName': (firstName as String?),
      if (gender != _undefined) 'gender': (gender as String?),
      if (lastName != _undefined) 'lastName': (lastName as String?),
      if (phoneNumber != _undefined) 'phoneNumber': (phoneNumber as String?),
    }),
  );
}

class _CopyWithStubImpl$Input$UpdateUserInput<TRes>
    implements CopyWith$Input$UpdateUserInput<TRes> {
  _CopyWithStubImpl$Input$UpdateUserInput(this._res);

  TRes _res;

  call({
    String? dateOfBirth,
    String? email,
    String? firstName,
    String? gender,
    String? lastName,
    String? phoneNumber,
  }) => _res;
}

class Input$VerifyOtpInput {
  factory Input$VerifyOtpInput({
    required String input,
    required String otp,
    required Enum$VerificationType type,
  }) => Input$VerifyOtpInput._({r'input': input, r'otp': otp, r'type': type});

  Input$VerifyOtpInput._(this._$data);

  factory Input$VerifyOtpInput.fromJson(Map<String, dynamic> data) {
    final result$data = <String, dynamic>{};
    final l$input = data['input'];
    result$data['input'] = (l$input as String);
    final l$otp = data['otp'];
    result$data['otp'] = (l$otp as String);
    final l$type = data['type'];
    result$data['type'] = fromJson$Enum$VerificationType((l$type as String));
    return Input$VerifyOtpInput._(result$data);
  }

  Map<String, dynamic> _$data;

  String get input => (_$data['input'] as String);

  String get otp => (_$data['otp'] as String);

  Enum$VerificationType get type => (_$data['type'] as Enum$VerificationType);

  Map<String, dynamic> toJson() {
    final result$data = <String, dynamic>{};
    final l$input = input;
    result$data['input'] = l$input;
    final l$otp = otp;
    result$data['otp'] = l$otp;
    final l$type = type;
    result$data['type'] = toJson$Enum$VerificationType(l$type);
    return result$data;
  }

  CopyWith$Input$VerifyOtpInput<Input$VerifyOtpInput> get copyWith =>
      CopyWith$Input$VerifyOtpInput(this, (i) => i);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! Input$VerifyOtpInput || runtimeType != other.runtimeType) {
      return false;
    }
    final l$input = input;
    final lOther$input = other.input;
    if (l$input != lOther$input) {
      return false;
    }
    final l$otp = otp;
    final lOther$otp = other.otp;
    if (l$otp != lOther$otp) {
      return false;
    }
    final l$type = type;
    final lOther$type = other.type;
    if (l$type != lOther$type) {
      return false;
    }
    return true;
  }

  @override
  int get hashCode {
    final l$input = input;
    final l$otp = otp;
    final l$type = type;
    return Object.hashAll([l$input, l$otp, l$type]);
  }
}

abstract class CopyWith$Input$VerifyOtpInput<TRes> {
  factory CopyWith$Input$VerifyOtpInput(
    Input$VerifyOtpInput instance,
    TRes Function(Input$VerifyOtpInput) then,
  ) = _CopyWithImpl$Input$VerifyOtpInput;

  factory CopyWith$Input$VerifyOtpInput.stub(TRes res) =
      _CopyWithStubImpl$Input$VerifyOtpInput;

  TRes call({String? input, String? otp, Enum$VerificationType? type});
}

class _CopyWithImpl$Input$VerifyOtpInput<TRes>
    implements CopyWith$Input$VerifyOtpInput<TRes> {
  _CopyWithImpl$Input$VerifyOtpInput(this._instance, this._then);

  final Input$VerifyOtpInput _instance;

  final TRes Function(Input$VerifyOtpInput) _then;

  static const _undefined = <dynamic, dynamic>{};

  TRes call({
    Object? input = _undefined,
    Object? otp = _undefined,
    Object? type = _undefined,
  }) => _then(
    Input$VerifyOtpInput._({
      ..._instance._$data,
      if (input != _undefined && input != null) 'input': (input as String),
      if (otp != _undefined && otp != null) 'otp': (otp as String),
      if (type != _undefined && type != null)
        'type': (type as Enum$VerificationType),
    }),
  );
}

class _CopyWithStubImpl$Input$VerifyOtpInput<TRes>
    implements CopyWith$Input$VerifyOtpInput<TRes> {
  _CopyWithStubImpl$Input$VerifyOtpInput(this._res);

  TRes _res;

  call({String? input, String? otp, Enum$VerificationType? type}) => _res;
}

enum Enum$AccountStatus {
  Active,
  Expired,
  $unknown;

  factory Enum$AccountStatus.fromJson(String value) =>
      fromJson$Enum$AccountStatus(value);

  String toJson() => toJson$Enum$AccountStatus(this);
}

String toJson$Enum$AccountStatus(Enum$AccountStatus e) {
  switch (e) {
    case Enum$AccountStatus.Active:
      return r'Active';
    case Enum$AccountStatus.Expired:
      return r'Expired';
    case Enum$AccountStatus.$unknown:
      return r'$unknown';
  }
}

Enum$AccountStatus fromJson$Enum$AccountStatus(String value) {
  switch (value) {
    case r'Active':
      return Enum$AccountStatus.Active;
    case r'Expired':
      return Enum$AccountStatus.Expired;
    default:
      return Enum$AccountStatus.$unknown;
  }
}

enum Enum$AccountType {
  EMAIL,
  GOOGLE,
  $unknown;

  factory Enum$AccountType.fromJson(String value) =>
      fromJson$Enum$AccountType(value);

  String toJson() => toJson$Enum$AccountType(this);
}

String toJson$Enum$AccountType(Enum$AccountType e) {
  switch (e) {
    case Enum$AccountType.EMAIL:
      return r'EMAIL';
    case Enum$AccountType.GOOGLE:
      return r'GOOGLE';
    case Enum$AccountType.$unknown:
      return r'$unknown';
  }
}

Enum$AccountType fromJson$Enum$AccountType(String value) {
  switch (value) {
    case r'EMAIL':
      return Enum$AccountType.EMAIL;
    case r'GOOGLE':
      return Enum$AccountType.GOOGLE;
    default:
      return Enum$AccountType.$unknown;
  }
}

enum Enum$availabilityStatus {
  away,
  offline,
  onDelivery,
  online,
  $unknown;

  factory Enum$availabilityStatus.fromJson(String value) =>
      fromJson$Enum$availabilityStatus(value);

  String toJson() => toJson$Enum$availabilityStatus(this);
}

String toJson$Enum$availabilityStatus(Enum$availabilityStatus e) {
  switch (e) {
    case Enum$availabilityStatus.away:
      return r'away';
    case Enum$availabilityStatus.offline:
      return r'offline';
    case Enum$availabilityStatus.onDelivery:
      return r'onDelivery';
    case Enum$availabilityStatus.online:
      return r'online';
    case Enum$availabilityStatus.$unknown:
      return r'$unknown';
  }
}

Enum$availabilityStatus fromJson$Enum$availabilityStatus(String value) {
  switch (value) {
    case r'away':
      return Enum$availabilityStatus.away;
    case r'offline':
      return Enum$availabilityStatus.offline;
    case r'onDelivery':
      return Enum$availabilityStatus.onDelivery;
    case r'online':
      return Enum$availabilityStatus.online;
    default:
      return Enum$availabilityStatus.$unknown;
  }
}

enum Enum$BloodGroup {
  ABnegative,
  ABpositive,
  Anegative,
  Apositive,
  Bnegative,
  Bpositive,
  Onegative,
  Opositive,
  $unknown;

  factory Enum$BloodGroup.fromJson(String value) =>
      fromJson$Enum$BloodGroup(value);

  String toJson() => toJson$Enum$BloodGroup(this);
}

String toJson$Enum$BloodGroup(Enum$BloodGroup e) {
  switch (e) {
    case Enum$BloodGroup.ABnegative:
      return r'ABnegative';
    case Enum$BloodGroup.ABpositive:
      return r'ABpositive';
    case Enum$BloodGroup.Anegative:
      return r'Anegative';
    case Enum$BloodGroup.Apositive:
      return r'Apositive';
    case Enum$BloodGroup.Bnegative:
      return r'Bnegative';
    case Enum$BloodGroup.Bpositive:
      return r'Bpositive';
    case Enum$BloodGroup.Onegative:
      return r'Onegative';
    case Enum$BloodGroup.Opositive:
      return r'Opositive';
    case Enum$BloodGroup.$unknown:
      return r'$unknown';
  }
}

Enum$BloodGroup fromJson$Enum$BloodGroup(String value) {
  switch (value) {
    case r'ABnegative':
      return Enum$BloodGroup.ABnegative;
    case r'ABpositive':
      return Enum$BloodGroup.ABpositive;
    case r'Anegative':
      return Enum$BloodGroup.Anegative;
    case r'Apositive':
      return Enum$BloodGroup.Apositive;
    case r'Bnegative':
      return Enum$BloodGroup.Bnegative;
    case r'Bpositive':
      return Enum$BloodGroup.Bpositive;
    case r'Onegative':
      return Enum$BloodGroup.Onegative;
    case r'Opositive':
      return Enum$BloodGroup.Opositive;
    default:
      return Enum$BloodGroup.$unknown;
  }
}

enum Enum$ChatActions {
  NewMessage,
  ReadMessage,
  $unknown;

  factory Enum$ChatActions.fromJson(String value) =>
      fromJson$Enum$ChatActions(value);

  String toJson() => toJson$Enum$ChatActions(this);
}

String toJson$Enum$ChatActions(Enum$ChatActions e) {
  switch (e) {
    case Enum$ChatActions.NewMessage:
      return r'NewMessage';
    case Enum$ChatActions.ReadMessage:
      return r'ReadMessage';
    case Enum$ChatActions.$unknown:
      return r'$unknown';
  }
}

Enum$ChatActions fromJson$Enum$ChatActions(String value) {
  switch (value) {
    case r'NewMessage':
      return Enum$ChatActions.NewMessage;
    case r'ReadMessage':
      return Enum$ChatActions.ReadMessage;
    default:
      return Enum$ChatActions.$unknown;
  }
}

enum Enum$ChatAttachmentType {
  DOCS,
  IMAGE,
  VIDEO,
  $unknown;

  factory Enum$ChatAttachmentType.fromJson(String value) =>
      fromJson$Enum$ChatAttachmentType(value);

  String toJson() => toJson$Enum$ChatAttachmentType(this);
}

String toJson$Enum$ChatAttachmentType(Enum$ChatAttachmentType e) {
  switch (e) {
    case Enum$ChatAttachmentType.DOCS:
      return r'DOCS';
    case Enum$ChatAttachmentType.IMAGE:
      return r'IMAGE';
    case Enum$ChatAttachmentType.VIDEO:
      return r'VIDEO';
    case Enum$ChatAttachmentType.$unknown:
      return r'$unknown';
  }
}

Enum$ChatAttachmentType fromJson$Enum$ChatAttachmentType(String value) {
  switch (value) {
    case r'DOCS':
      return Enum$ChatAttachmentType.DOCS;
    case r'IMAGE':
      return Enum$ChatAttachmentType.IMAGE;
    case r'VIDEO':
      return Enum$ChatAttachmentType.VIDEO;
    default:
      return Enum$ChatAttachmentType.$unknown;
  }
}

enum Enum$ChatType {
  Delivery,
  Support,
  $unknown;

  factory Enum$ChatType.fromJson(String value) => fromJson$Enum$ChatType(value);

  String toJson() => toJson$Enum$ChatType(this);
}

String toJson$Enum$ChatType(Enum$ChatType e) {
  switch (e) {
    case Enum$ChatType.Delivery:
      return r'Delivery';
    case Enum$ChatType.Support:
      return r'Support';
    case Enum$ChatType.$unknown:
      return r'$unknown';
  }
}

Enum$ChatType fromJson$Enum$ChatType(String value) {
  switch (value) {
    case r'Delivery':
      return Enum$ChatType.Delivery;
    case r'Support':
      return Enum$ChatType.Support;
    default:
      return Enum$ChatType.$unknown;
  }
}

enum Enum$DeliveryActions {
  CREATE,
  DELETE,
  UPDATE,
  $unknown;

  factory Enum$DeliveryActions.fromJson(String value) =>
      fromJson$Enum$DeliveryActions(value);

  String toJson() => toJson$Enum$DeliveryActions(this);
}

String toJson$Enum$DeliveryActions(Enum$DeliveryActions e) {
  switch (e) {
    case Enum$DeliveryActions.CREATE:
      return r'CREATE';
    case Enum$DeliveryActions.DELETE:
      return r'DELETE';
    case Enum$DeliveryActions.UPDATE:
      return r'UPDATE';
    case Enum$DeliveryActions.$unknown:
      return r'$unknown';
  }
}

Enum$DeliveryActions fromJson$Enum$DeliveryActions(String value) {
  switch (value) {
    case r'CREATE':
      return Enum$DeliveryActions.CREATE;
    case r'DELETE':
      return Enum$DeliveryActions.DELETE;
    case r'UPDATE':
      return Enum$DeliveryActions.UPDATE;
    default:
      return Enum$DeliveryActions.$unknown;
  }
}

enum Enum$DeliveryStatus {
  Assigned,
  Cancelled,
  Created,
  Delivered,
  Enroute,
  InTransit,
  PackageConfirmed,
  PackageNotConfirmed,
  PickUp,
  PickedUp,
  ToBeDelivered,
  $unknown;

  factory Enum$DeliveryStatus.fromJson(String value) =>
      fromJson$Enum$DeliveryStatus(value);

  String toJson() => toJson$Enum$DeliveryStatus(this);
}

String toJson$Enum$DeliveryStatus(Enum$DeliveryStatus e) {
  switch (e) {
    case Enum$DeliveryStatus.Assigned:
      return r'Assigned';
    case Enum$DeliveryStatus.Cancelled:
      return r'Cancelled';
    case Enum$DeliveryStatus.Created:
      return r'Created';
    case Enum$DeliveryStatus.Delivered:
      return r'Delivered';
    case Enum$DeliveryStatus.Enroute:
      return r'Enroute';
    case Enum$DeliveryStatus.InTransit:
      return r'InTransit';
    case Enum$DeliveryStatus.PackageConfirmed:
      return r'PackageConfirmed';
    case Enum$DeliveryStatus.PackageNotConfirmed:
      return r'PackageNotConfirmed';
    case Enum$DeliveryStatus.PickUp:
      return r'PickUp';
    case Enum$DeliveryStatus.PickedUp:
      return r'PickedUp';
    case Enum$DeliveryStatus.ToBeDelivered:
      return r'ToBeDelivered';
    case Enum$DeliveryStatus.$unknown:
      return r'$unknown';
  }
}

Enum$DeliveryStatus fromJson$Enum$DeliveryStatus(String value) {
  switch (value) {
    case r'Assigned':
      return Enum$DeliveryStatus.Assigned;
    case r'Cancelled':
      return Enum$DeliveryStatus.Cancelled;
    case r'Created':
      return Enum$DeliveryStatus.Created;
    case r'Delivered':
      return Enum$DeliveryStatus.Delivered;
    case r'Enroute':
      return Enum$DeliveryStatus.Enroute;
    case r'InTransit':
      return Enum$DeliveryStatus.InTransit;
    case r'PackageConfirmed':
      return Enum$DeliveryStatus.PackageConfirmed;
    case r'PackageNotConfirmed':
      return Enum$DeliveryStatus.PackageNotConfirmed;
    case r'PickUp':
      return Enum$DeliveryStatus.PickUp;
    case r'PickedUp':
      return Enum$DeliveryStatus.PickedUp;
    case r'ToBeDelivered':
      return Enum$DeliveryStatus.ToBeDelivered;
    default:
      return Enum$DeliveryStatus.$unknown;
  }
}

enum Enum$DeliveryType {
  PackageDelivery,
  ShopAndDeliver,
  $unknown;

  factory Enum$DeliveryType.fromJson(String value) =>
      fromJson$Enum$DeliveryType(value);

  String toJson() => toJson$Enum$DeliveryType(this);
}

String toJson$Enum$DeliveryType(Enum$DeliveryType e) {
  switch (e) {
    case Enum$DeliveryType.PackageDelivery:
      return r'PackageDelivery';
    case Enum$DeliveryType.ShopAndDeliver:
      return r'ShopAndDeliver';
    case Enum$DeliveryType.$unknown:
      return r'$unknown';
  }
}

Enum$DeliveryType fromJson$Enum$DeliveryType(String value) {
  switch (value) {
    case r'PackageDelivery':
      return Enum$DeliveryType.PackageDelivery;
    case r'ShopAndDeliver':
      return Enum$DeliveryType.ShopAndDeliver;
    default:
      return Enum$DeliveryType.$unknown;
  }
}

enum Enum$DevicePlatform {
  ANDROID,
  IOS,
  WEB,
  $unknown;

  factory Enum$DevicePlatform.fromJson(String value) =>
      fromJson$Enum$DevicePlatform(value);

  String toJson() => toJson$Enum$DevicePlatform(this);
}

String toJson$Enum$DevicePlatform(Enum$DevicePlatform e) {
  switch (e) {
    case Enum$DevicePlatform.ANDROID:
      return r'ANDROID';
    case Enum$DevicePlatform.IOS:
      return r'IOS';
    case Enum$DevicePlatform.WEB:
      return r'WEB';
    case Enum$DevicePlatform.$unknown:
      return r'$unknown';
  }
}

Enum$DevicePlatform fromJson$Enum$DevicePlatform(String value) {
  switch (value) {
    case r'ANDROID':
      return Enum$DevicePlatform.ANDROID;
    case r'IOS':
      return Enum$DevicePlatform.IOS;
    case r'WEB':
      return Enum$DevicePlatform.WEB;
    default:
      return Enum$DevicePlatform.$unknown;
  }
}

enum Enum$Gender {
  female,
  male,
  $unknown;

  factory Enum$Gender.fromJson(String value) => fromJson$Enum$Gender(value);

  String toJson() => toJson$Enum$Gender(this);
}

String toJson$Enum$Gender(Enum$Gender e) {
  switch (e) {
    case Enum$Gender.female:
      return r'female';
    case Enum$Gender.male:
      return r'male';
    case Enum$Gender.$unknown:
      return r'$unknown';
  }
}

Enum$Gender fromJson$Enum$Gender(String value) {
  switch (value) {
    case r'female':
      return Enum$Gender.female;
    case r'male':
      return Enum$Gender.male;
    default:
      return Enum$Gender.$unknown;
  }
}

enum Enum$GoogleAuthType {
  android,
  ios,
  web,
  $unknown;

  factory Enum$GoogleAuthType.fromJson(String value) =>
      fromJson$Enum$GoogleAuthType(value);

  String toJson() => toJson$Enum$GoogleAuthType(this);
}

String toJson$Enum$GoogleAuthType(Enum$GoogleAuthType e) {
  switch (e) {
    case Enum$GoogleAuthType.android:
      return r'android';
    case Enum$GoogleAuthType.ios:
      return r'ios';
    case Enum$GoogleAuthType.web:
      return r'web';
    case Enum$GoogleAuthType.$unknown:
      return r'$unknown';
  }
}

Enum$GoogleAuthType fromJson$Enum$GoogleAuthType(String value) {
  switch (value) {
    case r'android':
      return Enum$GoogleAuthType.android;
    case r'ios':
      return Enum$GoogleAuthType.ios;
    case r'web':
      return Enum$GoogleAuthType.web;
    default:
      return Enum$GoogleAuthType.$unknown;
  }
}

enum Enum$IDType {
  InternationalPassport,
  NIN,
  $unknown;

  factory Enum$IDType.fromJson(String value) => fromJson$Enum$IDType(value);

  String toJson() => toJson$Enum$IDType(this);
}

String toJson$Enum$IDType(Enum$IDType e) {
  switch (e) {
    case Enum$IDType.InternationalPassport:
      return r'InternationalPassport';
    case Enum$IDType.NIN:
      return r'NIN';
    case Enum$IDType.$unknown:
      return r'$unknown';
  }
}

Enum$IDType fromJson$Enum$IDType(String value) {
  switch (value) {
    case r'InternationalPassport':
      return Enum$IDType.InternationalPassport;
    case r'NIN':
      return Enum$IDType.NIN;
    default:
      return Enum$IDType.$unknown;
  }
}

enum Enum$OfferActions {
  CREATE,
  DELETE,
  UPDATE,
  $unknown;

  factory Enum$OfferActions.fromJson(String value) =>
      fromJson$Enum$OfferActions(value);

  String toJson() => toJson$Enum$OfferActions(this);
}

String toJson$Enum$OfferActions(Enum$OfferActions e) {
  switch (e) {
    case Enum$OfferActions.CREATE:
      return r'CREATE';
    case Enum$OfferActions.DELETE:
      return r'DELETE';
    case Enum$OfferActions.UPDATE:
      return r'UPDATE';
    case Enum$OfferActions.$unknown:
      return r'$unknown';
  }
}

Enum$OfferActions fromJson$Enum$OfferActions(String value) {
  switch (value) {
    case r'CREATE':
      return Enum$OfferActions.CREATE;
    case r'DELETE':
      return Enum$OfferActions.DELETE;
    case r'UPDATE':
      return Enum$OfferActions.UPDATE;
    default:
      return Enum$OfferActions.$unknown;
  }
}

enum Enum$OfferStatus {
  Accepted,
  Pending,
  Rejected,
  $unknown;

  factory Enum$OfferStatus.fromJson(String value) =>
      fromJson$Enum$OfferStatus(value);

  String toJson() => toJson$Enum$OfferStatus(this);
}

String toJson$Enum$OfferStatus(Enum$OfferStatus e) {
  switch (e) {
    case Enum$OfferStatus.Accepted:
      return r'Accepted';
    case Enum$OfferStatus.Pending:
      return r'Pending';
    case Enum$OfferStatus.Rejected:
      return r'Rejected';
    case Enum$OfferStatus.$unknown:
      return r'$unknown';
  }
}

Enum$OfferStatus fromJson$Enum$OfferStatus(String value) {
  switch (value) {
    case r'Accepted':
      return Enum$OfferStatus.Accepted;
    case r'Pending':
      return Enum$OfferStatus.Pending;
    case r'Rejected':
      return Enum$OfferStatus.Rejected;
    default:
      return Enum$OfferStatus.$unknown;
  }
}

enum Enum$PackageCondition {
  Fragile,
  Perishable,
  $unknown;

  factory Enum$PackageCondition.fromJson(String value) =>
      fromJson$Enum$PackageCondition(value);

  String toJson() => toJson$Enum$PackageCondition(this);
}

String toJson$Enum$PackageCondition(Enum$PackageCondition e) {
  switch (e) {
    case Enum$PackageCondition.Fragile:
      return r'Fragile';
    case Enum$PackageCondition.Perishable:
      return r'Perishable';
    case Enum$PackageCondition.$unknown:
      return r'$unknown';
  }
}

Enum$PackageCondition fromJson$Enum$PackageCondition(String value) {
  switch (value) {
    case r'Fragile':
      return Enum$PackageCondition.Fragile;
    case r'Perishable':
      return Enum$PackageCondition.Perishable;
    default:
      return Enum$PackageCondition.$unknown;
  }
}

enum Enum$PackageDimension {
  ExtraLarge,
  Huge,
  Large,
  Medium,
  Small,
  $unknown;

  factory Enum$PackageDimension.fromJson(String value) =>
      fromJson$Enum$PackageDimension(value);

  String toJson() => toJson$Enum$PackageDimension(this);
}

String toJson$Enum$PackageDimension(Enum$PackageDimension e) {
  switch (e) {
    case Enum$PackageDimension.ExtraLarge:
      return r'ExtraLarge';
    case Enum$PackageDimension.Huge:
      return r'Huge';
    case Enum$PackageDimension.Large:
      return r'Large';
    case Enum$PackageDimension.Medium:
      return r'Medium';
    case Enum$PackageDimension.Small:
      return r'Small';
    case Enum$PackageDimension.$unknown:
      return r'$unknown';
  }
}

Enum$PackageDimension fromJson$Enum$PackageDimension(String value) {
  switch (value) {
    case r'ExtraLarge':
      return Enum$PackageDimension.ExtraLarge;
    case r'Huge':
      return Enum$PackageDimension.Huge;
    case r'Large':
      return Enum$PackageDimension.Large;
    case r'Medium':
      return Enum$PackageDimension.Medium;
    case r'Small':
      return Enum$PackageDimension.Small;
    default:
      return Enum$PackageDimension.$unknown;
  }
}

enum Enum$PackageStatus {
  Confirmed,
  Pending,
  notMyPackage,
  $unknown;

  factory Enum$PackageStatus.fromJson(String value) =>
      fromJson$Enum$PackageStatus(value);

  String toJson() => toJson$Enum$PackageStatus(this);
}

String toJson$Enum$PackageStatus(Enum$PackageStatus e) {
  switch (e) {
    case Enum$PackageStatus.Confirmed:
      return r'Confirmed';
    case Enum$PackageStatus.Pending:
      return r'Pending';
    case Enum$PackageStatus.notMyPackage:
      return r'notMyPackage';
    case Enum$PackageStatus.$unknown:
      return r'$unknown';
  }
}

Enum$PackageStatus fromJson$Enum$PackageStatus(String value) {
  switch (value) {
    case r'Confirmed':
      return Enum$PackageStatus.Confirmed;
    case r'Pending':
      return Enum$PackageStatus.Pending;
    case r'notMyPackage':
      return Enum$PackageStatus.notMyPackage;
    default:
      return Enum$PackageStatus.$unknown;
  }
}

enum Enum$StopDeliveryStatus {
  Arrived,
  Completed,
  Enroute,
  Pending,
  $unknown;

  factory Enum$StopDeliveryStatus.fromJson(String value) =>
      fromJson$Enum$StopDeliveryStatus(value);

  String toJson() => toJson$Enum$StopDeliveryStatus(this);
}

String toJson$Enum$StopDeliveryStatus(Enum$StopDeliveryStatus e) {
  switch (e) {
    case Enum$StopDeliveryStatus.Arrived:
      return r'Arrived';
    case Enum$StopDeliveryStatus.Completed:
      return r'Completed';
    case Enum$StopDeliveryStatus.Enroute:
      return r'Enroute';
    case Enum$StopDeliveryStatus.Pending:
      return r'Pending';
    case Enum$StopDeliveryStatus.$unknown:
      return r'$unknown';
  }
}

Enum$StopDeliveryStatus fromJson$Enum$StopDeliveryStatus(String value) {
  switch (value) {
    case r'Arrived':
      return Enum$StopDeliveryStatus.Arrived;
    case r'Completed':
      return Enum$StopDeliveryStatus.Completed;
    case r'Enroute':
      return Enum$StopDeliveryStatus.Enroute;
    case r'Pending':
      return Enum$StopDeliveryStatus.Pending;
    default:
      return Enum$StopDeliveryStatus.$unknown;
  }
}

enum Enum$StopItemStatus {
  Pending,
  Purchased,
  Unavailable,
  $unknown;

  factory Enum$StopItemStatus.fromJson(String value) =>
      fromJson$Enum$StopItemStatus(value);

  String toJson() => toJson$Enum$StopItemStatus(this);
}

String toJson$Enum$StopItemStatus(Enum$StopItemStatus e) {
  switch (e) {
    case Enum$StopItemStatus.Pending:
      return r'Pending';
    case Enum$StopItemStatus.Purchased:
      return r'Purchased';
    case Enum$StopItemStatus.Unavailable:
      return r'Unavailable';
    case Enum$StopItemStatus.$unknown:
      return r'$unknown';
  }
}

Enum$StopItemStatus fromJson$Enum$StopItemStatus(String value) {
  switch (value) {
    case r'Pending':
      return Enum$StopItemStatus.Pending;
    case r'Purchased':
      return Enum$StopItemStatus.Purchased;
    case r'Unavailable':
      return Enum$StopItemStatus.Unavailable;
    default:
      return Enum$StopItemStatus.$unknown;
  }
}

enum Enum$UserRoles {
  Admin,
  FinanceAdmin,
  KYCAdmin,
  Partner,
  SupportAdmin,
  User,
  $unknown;

  factory Enum$UserRoles.fromJson(String value) =>
      fromJson$Enum$UserRoles(value);

  String toJson() => toJson$Enum$UserRoles(this);
}

String toJson$Enum$UserRoles(Enum$UserRoles e) {
  switch (e) {
    case Enum$UserRoles.Admin:
      return r'Admin';
    case Enum$UserRoles.FinanceAdmin:
      return r'FinanceAdmin';
    case Enum$UserRoles.KYCAdmin:
      return r'KYCAdmin';
    case Enum$UserRoles.Partner:
      return r'Partner';
    case Enum$UserRoles.SupportAdmin:
      return r'SupportAdmin';
    case Enum$UserRoles.User:
      return r'User';
    case Enum$UserRoles.$unknown:
      return r'$unknown';
  }
}

Enum$UserRoles fromJson$Enum$UserRoles(String value) {
  switch (value) {
    case r'Admin':
      return Enum$UserRoles.Admin;
    case r'FinanceAdmin':
      return Enum$UserRoles.FinanceAdmin;
    case r'KYCAdmin':
      return Enum$UserRoles.KYCAdmin;
    case r'Partner':
      return Enum$UserRoles.Partner;
    case r'SupportAdmin':
      return Enum$UserRoles.SupportAdmin;
    case r'User':
      return Enum$UserRoles.User;
    default:
      return Enum$UserRoles.$unknown;
  }
}

enum Enum$VehicleType {
  car,
  $unknown;

  factory Enum$VehicleType.fromJson(String value) =>
      fromJson$Enum$VehicleType(value);

  String toJson() => toJson$Enum$VehicleType(this);
}

String toJson$Enum$VehicleType(Enum$VehicleType e) {
  switch (e) {
    case Enum$VehicleType.car:
      return r'car';
    case Enum$VehicleType.$unknown:
      return r'$unknown';
  }
}

Enum$VehicleType fromJson$Enum$VehicleType(String value) {
  switch (value) {
    case r'car':
      return Enum$VehicleType.car;
    default:
      return Enum$VehicleType.$unknown;
  }
}

enum Enum$VerificationType {
  email,
  phone,
  $unknown;

  factory Enum$VerificationType.fromJson(String value) =>
      fromJson$Enum$VerificationType(value);

  String toJson() => toJson$Enum$VerificationType(this);
}

String toJson$Enum$VerificationType(Enum$VerificationType e) {
  switch (e) {
    case Enum$VerificationType.email:
      return r'email';
    case Enum$VerificationType.phone:
      return r'phone';
    case Enum$VerificationType.$unknown:
      return r'$unknown';
  }
}

Enum$VerificationType fromJson$Enum$VerificationType(String value) {
  switch (value) {
    case r'email':
      return Enum$VerificationType.email;
    case r'phone':
      return Enum$VerificationType.phone;
    default:
      return Enum$VerificationType.$unknown;
  }
}

enum Enum$WeightType {
  Heavyweight,
  Lightweight,
  Moderateweight,
  $unknown;

  factory Enum$WeightType.fromJson(String value) =>
      fromJson$Enum$WeightType(value);

  String toJson() => toJson$Enum$WeightType(this);
}

String toJson$Enum$WeightType(Enum$WeightType e) {
  switch (e) {
    case Enum$WeightType.Heavyweight:
      return r'Heavyweight';
    case Enum$WeightType.Lightweight:
      return r'Lightweight';
    case Enum$WeightType.Moderateweight:
      return r'Moderateweight';
    case Enum$WeightType.$unknown:
      return r'$unknown';
  }
}

Enum$WeightType fromJson$Enum$WeightType(String value) {
  switch (value) {
    case r'Heavyweight':
      return Enum$WeightType.Heavyweight;
    case r'Lightweight':
      return Enum$WeightType.Lightweight;
    case r'Moderateweight':
      return Enum$WeightType.Moderateweight;
    default:
      return Enum$WeightType.$unknown;
  }
}

enum Enum$__TypeKind {
  SCALAR,
  OBJECT,
  INTERFACE,
  UNION,
  ENUM,
  INPUT_OBJECT,
  LIST,
  NON_NULL,
  $unknown;

  factory Enum$__TypeKind.fromJson(String value) =>
      fromJson$Enum$__TypeKind(value);

  String toJson() => toJson$Enum$__TypeKind(this);
}

String toJson$Enum$__TypeKind(Enum$__TypeKind e) {
  switch (e) {
    case Enum$__TypeKind.SCALAR:
      return r'SCALAR';
    case Enum$__TypeKind.OBJECT:
      return r'OBJECT';
    case Enum$__TypeKind.INTERFACE:
      return r'INTERFACE';
    case Enum$__TypeKind.UNION:
      return r'UNION';
    case Enum$__TypeKind.ENUM:
      return r'ENUM';
    case Enum$__TypeKind.INPUT_OBJECT:
      return r'INPUT_OBJECT';
    case Enum$__TypeKind.LIST:
      return r'LIST';
    case Enum$__TypeKind.NON_NULL:
      return r'NON_NULL';
    case Enum$__TypeKind.$unknown:
      return r'$unknown';
  }
}

Enum$__TypeKind fromJson$Enum$__TypeKind(String value) {
  switch (value) {
    case r'SCALAR':
      return Enum$__TypeKind.SCALAR;
    case r'OBJECT':
      return Enum$__TypeKind.OBJECT;
    case r'INTERFACE':
      return Enum$__TypeKind.INTERFACE;
    case r'UNION':
      return Enum$__TypeKind.UNION;
    case r'ENUM':
      return Enum$__TypeKind.ENUM;
    case r'INPUT_OBJECT':
      return Enum$__TypeKind.INPUT_OBJECT;
    case r'LIST':
      return Enum$__TypeKind.LIST;
    case r'NON_NULL':
      return Enum$__TypeKind.NON_NULL;
    default:
      return Enum$__TypeKind.$unknown;
  }
}

enum Enum$__DirectiveLocation {
  QUERY,
  MUTATION,
  SUBSCRIPTION,
  FIELD,
  FRAGMENT_DEFINITION,
  FRAGMENT_SPREAD,
  INLINE_FRAGMENT,
  VARIABLE_DEFINITION,
  SCHEMA,
  SCALAR,
  OBJECT,
  FIELD_DEFINITION,
  ARGUMENT_DEFINITION,
  INTERFACE,
  UNION,
  ENUM,
  ENUM_VALUE,
  INPUT_OBJECT,
  INPUT_FIELD_DEFINITION,
  $unknown;

  factory Enum$__DirectiveLocation.fromJson(String value) =>
      fromJson$Enum$__DirectiveLocation(value);

  String toJson() => toJson$Enum$__DirectiveLocation(this);
}

String toJson$Enum$__DirectiveLocation(Enum$__DirectiveLocation e) {
  switch (e) {
    case Enum$__DirectiveLocation.QUERY:
      return r'QUERY';
    case Enum$__DirectiveLocation.MUTATION:
      return r'MUTATION';
    case Enum$__DirectiveLocation.SUBSCRIPTION:
      return r'SUBSCRIPTION';
    case Enum$__DirectiveLocation.FIELD:
      return r'FIELD';
    case Enum$__DirectiveLocation.FRAGMENT_DEFINITION:
      return r'FRAGMENT_DEFINITION';
    case Enum$__DirectiveLocation.FRAGMENT_SPREAD:
      return r'FRAGMENT_SPREAD';
    case Enum$__DirectiveLocation.INLINE_FRAGMENT:
      return r'INLINE_FRAGMENT';
    case Enum$__DirectiveLocation.VARIABLE_DEFINITION:
      return r'VARIABLE_DEFINITION';
    case Enum$__DirectiveLocation.SCHEMA:
      return r'SCHEMA';
    case Enum$__DirectiveLocation.SCALAR:
      return r'SCALAR';
    case Enum$__DirectiveLocation.OBJECT:
      return r'OBJECT';
    case Enum$__DirectiveLocation.FIELD_DEFINITION:
      return r'FIELD_DEFINITION';
    case Enum$__DirectiveLocation.ARGUMENT_DEFINITION:
      return r'ARGUMENT_DEFINITION';
    case Enum$__DirectiveLocation.INTERFACE:
      return r'INTERFACE';
    case Enum$__DirectiveLocation.UNION:
      return r'UNION';
    case Enum$__DirectiveLocation.ENUM:
      return r'ENUM';
    case Enum$__DirectiveLocation.ENUM_VALUE:
      return r'ENUM_VALUE';
    case Enum$__DirectiveLocation.INPUT_OBJECT:
      return r'INPUT_OBJECT';
    case Enum$__DirectiveLocation.INPUT_FIELD_DEFINITION:
      return r'INPUT_FIELD_DEFINITION';
    case Enum$__DirectiveLocation.$unknown:
      return r'$unknown';
  }
}

Enum$__DirectiveLocation fromJson$Enum$__DirectiveLocation(String value) {
  switch (value) {
    case r'QUERY':
      return Enum$__DirectiveLocation.QUERY;
    case r'MUTATION':
      return Enum$__DirectiveLocation.MUTATION;
    case r'SUBSCRIPTION':
      return Enum$__DirectiveLocation.SUBSCRIPTION;
    case r'FIELD':
      return Enum$__DirectiveLocation.FIELD;
    case r'FRAGMENT_DEFINITION':
      return Enum$__DirectiveLocation.FRAGMENT_DEFINITION;
    case r'FRAGMENT_SPREAD':
      return Enum$__DirectiveLocation.FRAGMENT_SPREAD;
    case r'INLINE_FRAGMENT':
      return Enum$__DirectiveLocation.INLINE_FRAGMENT;
    case r'VARIABLE_DEFINITION':
      return Enum$__DirectiveLocation.VARIABLE_DEFINITION;
    case r'SCHEMA':
      return Enum$__DirectiveLocation.SCHEMA;
    case r'SCALAR':
      return Enum$__DirectiveLocation.SCALAR;
    case r'OBJECT':
      return Enum$__DirectiveLocation.OBJECT;
    case r'FIELD_DEFINITION':
      return Enum$__DirectiveLocation.FIELD_DEFINITION;
    case r'ARGUMENT_DEFINITION':
      return Enum$__DirectiveLocation.ARGUMENT_DEFINITION;
    case r'INTERFACE':
      return Enum$__DirectiveLocation.INTERFACE;
    case r'UNION':
      return Enum$__DirectiveLocation.UNION;
    case r'ENUM':
      return Enum$__DirectiveLocation.ENUM;
    case r'ENUM_VALUE':
      return Enum$__DirectiveLocation.ENUM_VALUE;
    case r'INPUT_OBJECT':
      return Enum$__DirectiveLocation.INPUT_OBJECT;
    case r'INPUT_FIELD_DEFINITION':
      return Enum$__DirectiveLocation.INPUT_FIELD_DEFINITION;
    default:
      return Enum$__DirectiveLocation.$unknown;
  }
}

const possibleTypesMap = <String, Set<String>>{};
