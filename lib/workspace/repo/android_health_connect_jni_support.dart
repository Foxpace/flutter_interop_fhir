part of 'android_health_connect_jni.dart';

void _releaseIfPresent(JObject? value) => value?.release();

void _releasedByIfPresent(Arena arena, JObject? value) =>
    value?.releasedBy(arena);

void _releasedAllBy(Arena arena, Iterable<JObject?> values) {
  for (final value in values) {
    _releasedByIfPresent(arena, value);
  }
}

R _releaseAfter<T extends JObject?, R>(T value, R Function(T value) run) =>
    using((arena) {
      _releasedByIfPresent(arena, value);
      return run(value);
    });

Future<R> _releaseAfterAsync<T extends JObject?, R>(
  T value,
  Future<R> Function(T value) run,
) => using((arena) {
  _releasedByIfPresent(arena, value);
  return run(value);
});

R _releaseAllAfter<R>(Iterable<JObject?> values, R Function() run) =>
    using((arena) {
      _releasedAllBy(arena, values);
      return run();
    });

Future<R> _releaseAllAfterAsync<R>(
  Iterable<JObject?> values,
  Future<R> Function() run,
) => using((arena) {
  _releasedAllBy(arena, values);
  return run();
});

extension _AndroidHealthConnectJniSupport
    on _AndroidHealthConnectJniRepository {
  String get _unsupportedMessage =>
      _AndroidHealthConnectJniRepository._healthConnectUnsupportedMessage;

  String get _appMedicalDataSourceName =>
      _AndroidHealthConnectJniRepository._appDataSourceDisplayName;

  String get _appFhirBaseUri =>
      _AndroidHealthConnectJniRepository._appFhirBaseUri;

  String get _appFhirVersion =>
      _AndroidHealthConnectJniRepository._appFhirVersion;

  int get _healthConnectPageSize =>
      _AndroidHealthConnectJniRepository._pageSize;

  int get _fitnessLookbackDays =>
      _AndroidHealthConnectJniRepository._syncWindowDays;

  gen.Context get _androidContext =>
      _AndroidHealthConnectJniRepository._asContext(androidApplicationContext);

  Future<R> _withAndroidContext<R>(
    Future<R> Function(gen.Context context) run,
  ) => _releaseAfterAsync(_androidContext, run);

  Future<R> _withHealthConnectClient<R>(
    gen.Context context,
    Future<R> Function(gen.HealthConnectClient client) run,
  ) => _releaseAfterAsync(_getClient(context), run);

  Future<R> _withHealthConnectSession<R>(
    Future<R> Function(gen.Context context, gen.HealthConnectClient client) run,
  ) => _withAndroidContext(
    (context) =>
        _withHealthConnectClient(context, (client) => run(context, client)),
  );

  Future<R> _releaseMedicalDataSourceAfterAsync<R>(
    MedicalDataSource? dataSource,
    Future<R> Function(MedicalDataSource? dataSource) run,
  ) async {
    try {
      return await run(dataSource);
    } finally {
      dataSource?.release();
    }
  }

  Future<R> _withAppWritableMedicalDataSource<R>({
    required gen.HealthConnectClient client,
    required String packageName,
    required Future<R> Function(MedicalDataSource dataSource) run,
  }) async {
    final dataSource = await _loadOrCreateWritableMedicalDataSource(
      client: client,
      packageName: packageName,
    );
    return _releaseMedicalDataSourceAfterAsync(
      dataSource,
      (dataSource) => run(dataSource!),
    );
  }

  JList<gen.Record?> _toJavaRecordList(
    Iterable<JObject> values, {
    bool releaseInputs = false,
  }) {
    final items = values.toList(growable: false);
    if (!releaseInputs) {
      return items.cast<gen.Record?>().toJList();
    }

    return _releaseAllAfter(items, () => items.cast<gen.Record?>().toJList());
  }

  JList<gen.UpsertMedicalResourceRequest>
  _toJavaUpsertMedicalResourceRequestList(
    Iterable<gen.UpsertMedicalResourceRequest> values, {
    bool releaseInputs = false,
  }) {
    final items = values.toList(growable: false);
    if (!releaseInputs) {
      return items.toJList();
    }

    return _releaseAllAfter(items, items.toJList);
  }

  JList<gen.HeartRateRecord$Sample> _toJavaHeartRateSampleList(
    Iterable<gen.HeartRateRecord$Sample> values, {
    bool releaseInputs = false,
  }) {
    final items = values.toList(growable: false);
    if (!releaseInputs) {
      return items.toJList();
    }

    return _releaseAllAfter(items, items.toJList);
  }

  JList<gen.MedicalResourceId> _toJavaMedicalResourceIdList(
    Iterable<gen.MedicalResourceId> values, {
    bool releaseInputs = false,
  }) {
    final items = values.toList(growable: false);
    if (!releaseInputs) {
      return items.toJList();
    }

    return _releaseAllAfter(items, items.toJList);
  }

  JSet<gen.DataOrigin> _toJavaDataOriginSet(
    Iterable<gen.DataOrigin> values, {
    bool releaseInputs = false,
  }) {
    final items = values.toList(growable: false);
    if (!releaseInputs) {
      return items.toSet().toJSet();
    }

    return _releaseAllAfter(items, () => items.toSet().toJSet());
  }

  JList<JString> _toJavaStringList(Iterable<String> values) => using((arena) {
    final strings = values
        .map((item) => item.toJString()..releasedBy(arena))
        .toList(growable: false);
    return strings.toJList();
  });

  JSet<JString> _toJavaStringSet(Iterable<String> values) => using((arena) {
    final strings = values
        .map((item) => item.toJString()..releasedBy(arena))
        .toList(growable: false);
    return strings.toSet().toJSet();
  });
}

extension on gen.Context {
  String? get packageNameText =>
      packageName?.toDartString(releaseOriginal: true);
}

extension on gen.Metadata {
  String? get recordIdText {
    final value = id.toDartString(releaseOriginal: true);
    return value.isEmpty ? null : value;
  }

  String? get sourcePackageName {
    final origin = dataOrigin;
    return _releaseAfter(origin, (origin) {
      final value = origin.packageName.toDartString(releaseOriginal: true);
      return value.isEmpty ? null : value;
    });
  }
}
