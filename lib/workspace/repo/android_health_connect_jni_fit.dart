part of 'android_health_connect_jni.dart';

extension _AndroidHealthConnectJniFit on _AndroidHealthConnectJniRepository {
  Future<List<ObservationSummary>> _loadFitnessObservationsInRange({
    required gen.HealthConnectClient client,
    required ObservationKind? kind,
    required DateTime startAt,
    required DateTime endAt,
  }) async {
    final startInstant = _instantFromDateTime(startAt.toUtc());
    final endInstant = _instantFromDateTime(endAt.toUtc());
    final timeRange = gen.TimeRangeFilter.between(startInstant, endInstant);
    final resources = <JObject?>[startInstant, endInstant, timeRange];

    return _releaseAllAfterAsync(resources, () async {
      final observations = <ObservationSummary>[];

      for (final recordType in _recordTypesForObservationKind(kind)) {
        observations.addAll(
          await _loadRecordObservations(
            client: client,
            recordType: recordType,
            timeRange: timeRange,
          ),
        );
      }
      return observations;
    });
  }

  Future<List<ObservationSummary>> _loadFitnessObservations(
    gen.HealthConnectClient client,
  ) async {
    final now = DateTime.now().toUtc();
    final start = now.subtract(Duration(days: _fitnessLookbackDays));
    return _loadFitnessObservationsInRange(
      client: client,
      kind: null,
      startAt: start,
      endAt: now,
    );
  }

  Future<List<ObservationSummary>> _loadRecordObservations({
    required gen.HealthConnectClient client,
    required _RecordType recordType,
    required gen.TimeRangeFilter timeRange,
  }) async {
    final request = _buildFirstRecordReadRequest(recordType, timeRange);

    return _loadAllPagesForRecordType(
      client: client,
      recordType: recordType,
      timeRange: timeRange,
      firstRequest: request,
    );
  }

  Future<List<ObservationSummary>> _loadAllPagesForRecordType({
    required gen.HealthConnectClient client,
    required _RecordType recordType,
    required gen.TimeRangeFilter timeRange,
    required gen.ReadRecordsRequest<gen.Record> firstRequest,
  }) async {
    final summaries = <ObservationSummary>[];
    var currentRequest = firstRequest;

    while (true) {
      final nextPageToken = await _loadRecordPage(
        client: client,
        request: currentRequest,
        recordType: recordType,
        collectedSummaries: summaries,
      );

      final pageToken = nextPageToken;

      if (pageToken == null || pageToken.isEmpty) {
        return summaries;
      }

      currentRequest = _buildNextRecordReadRequest(
        recordType,
        timeRange,
        pageToken,
      );
    }
  }

  Future<String?> _loadRecordPage({
    required gen.HealthConnectClient client,
    required gen.ReadRecordsRequest<gen.Record> request,
    required _RecordType recordType,
    required List<ObservationSummary> collectedSummaries,
  }) => _releaseAfterAsync(request, (request) async {
    final response = await client.readRecords(request);

    return _releaseAfterAsync(response, (response) async {
      final pageRecords = response.records;

      _releaseAfter(pageRecords, (pageRecords) {
        for (final item in pageRecords.asDart()) {
          collectedSummaries.addAll(recordType.toObservationSummaries(item));
        }
      });
      return response.pageToken?.toDartString(releaseOriginal: true);
    });
  });

  gen.ReadRecordsRequest<gen.Record> _buildFirstRecordReadRequest(
    _RecordType recordType,
    gen.TimeRangeFilter timeRange,
  ) {
    final emptyOrigins = _toJavaDataOriginSet(const <gen.DataOrigin>[]);
    final recordClass = recordType.kClass;
    final resources = <JObject?>[emptyOrigins, recordClass];
    return _releaseAllAfter(
      resources,
      () => gen.ReadRecordsRequest<gen.Record>(
        recordClass,
        timeRange,
        emptyOrigins,
        false,
        _healthConnectPageSize,
        null,
        0,
      ),
    );
  }

  gen.ReadRecordsRequest<gen.Record> _buildNextRecordReadRequest(
    _RecordType recordType,
    gen.TimeRangeFilter timeRange,
    String nextPageToken,
  ) {
    final nextOrigins = _toJavaDataOriginSet(const <gen.DataOrigin>[]);
    final nextToken = nextPageToken.toJString();
    final recordClass = recordType.kClass;
    final resources = <JObject?>[nextOrigins, nextToken, recordClass];
    return _releaseAllAfter(
      resources,
      () => gen.ReadRecordsRequest.new$2(
        recordClass,
        timeRange,
        nextOrigins,
        false,
        _healthConnectPageSize,
        nextToken,
      ),
    );
  }

  List<_RecordType> _recordTypesForObservationKind(ObservationKind? kind) =>
      switch (kind) {
        null => _RecordType.values,
        ObservationKind.activity => const <_RecordType>[_RecordType.steps],
        ObservationKind.bodyMeasurement => const <_RecordType>[
          _RecordType.weight,
          _RecordType.height,
        ],
        ObservationKind.vitalSigns => const <_RecordType>[
          _RecordType.bloodGlucose,
          _RecordType.bloodPressure,
          _RecordType.heartRate,
        ],
        ObservationKind.laboratory => const <_RecordType>[],
      };
}

typedef _HealthRecordSummaryMapper =
    List<ObservationSummary> Function(JObject rawRecord, _RecordType spec);

extension _RecordTypeSummaryFactory on _RecordType {
  List<ObservationSummary> toObservationSummaries(JObject rawRecord) =>
      mapSummaries(rawRecord, this);

  List<ObservationSummary> _mapStepsSummaries(JObject rawRecord) {
    final record = rawRecord.as(gen.StepsRecord.type);
    final metadata = record.metadata;
    final startTime = record.startTime;
    final endTime = record.endTime;
    final resources = <JObject?>[metadata, startTime, endTime];

    return _releaseAllAfter(resources, () {
      final recordId = metadata.recordIdText;
      final startAt = DateTime.parse(startTime.toString()).toLocal();
      final endAt = DateTime.parse(endTime.toString()).toLocal();
      final count = record.count;
      return <ObservationSummary>[
        ObservationSummary(
          id:
              recordId ??
              'steps-${startAt.millisecondsSinceEpoch}-${endAt.millisecondsSinceEpoch}',
          title: 'Steps',
          value: count.toString(),
          kind: ObservationKind.activity,
          effectiveAt: endAt,
          sourceId: metadata.sourcePackageName,
          recordType: recordTypeLabel,
          recordId: recordId,
          startAt: startAt,
          endAt: endAt,
          primaryNumericValue: count.toDouble(),
        ),
      ];
    });
  }

  List<ObservationSummary> _mapWeightSummaries(JObject rawRecord) {
    final record = rawRecord.as(gen.WeightRecord.type);
    final metadata = record.metadata;
    final time = record.time;
    final weight = record.weight;
    final resources = <JObject?>[metadata, time, weight];

    return _releaseAllAfter(resources, () {
      final effectiveAt = DateTime.parse(time.toString()).toLocal();
      final value = weight.kilograms;
      final recordId = metadata.recordIdText;
      return <ObservationSummary>[
        ObservationSummary(
          id: recordId ?? 'weight-${effectiveAt.millisecondsSinceEpoch}',
          title: 'Body weight',
          value: _numberString(value),
          kind: ObservationKind.bodyMeasurement,
          unit: 'kg',
          effectiveAt: effectiveAt,
          sourceId: metadata.sourcePackageName,
          recordType: recordTypeLabel,
          recordId: recordId,
          startAt: effectiveAt,
          endAt: effectiveAt,
          primaryNumericValue: value,
        ),
      ];
    });
  }

  List<ObservationSummary> _mapHeightSummaries(JObject rawRecord) {
    final record = rawRecord.as(gen.HeightRecord.type);
    final metadata = record.metadata;
    final time = record.time;
    final height = record.height;
    final resources = <JObject?>[metadata, time, height];

    return _releaseAllAfter(resources, () {
      final effectiveAt = DateTime.parse(time.toString()).toLocal();
      final value = height.meters;
      final recordId = metadata.recordIdText;
      return <ObservationSummary>[
        ObservationSummary(
          id: recordId ?? 'height-${effectiveAt.millisecondsSinceEpoch}',
          title: 'Body height',
          value: _numberString(value),
          kind: ObservationKind.bodyMeasurement,
          unit: 'm',
          effectiveAt: effectiveAt,
          sourceId: metadata.sourcePackageName,
          recordType: recordTypeLabel,
          recordId: recordId,
          startAt: effectiveAt,
          endAt: effectiveAt,
          primaryNumericValue: value,
        ),
      ];
    });
  }

  List<ObservationSummary> _mapBloodGlucoseSummaries(JObject rawRecord) {
    final record = rawRecord.as(gen.BloodGlucoseRecord.type);
    final metadata = record.metadata;
    final time = record.time;
    final level = record.level;
    final resources = <JObject?>[metadata, time, level];

    return _releaseAllAfter(resources, () {
      final effectiveAt = DateTime.parse(time.toString()).toLocal();
      final value = level.millimolesPerLiter;
      final recordId = metadata.recordIdText;
      return <ObservationSummary>[
        ObservationSummary(
          id: recordId ?? 'blood-glucose-${effectiveAt.millisecondsSinceEpoch}',
          title: 'Blood glucose',
          value: _numberString(value),
          kind: ObservationKind.vitalSigns,
          unit: 'mmol/L',
          effectiveAt: effectiveAt,
          sourceId: metadata.sourcePackageName,
          recordType: recordTypeLabel,
          recordId: recordId,
          startAt: effectiveAt,
          endAt: effectiveAt,
          primaryNumericValue: value,
        ),
      ];
    });
  }

  List<ObservationSummary> _mapBloodPressureSummaries(JObject rawRecord) {
    final record = rawRecord.as(gen.BloodPressureRecord.type);
    final metadata = record.metadata;
    final time = record.time;
    final systolic = record.systolic;
    final diastolic = record.diastolic;
    final resources = <JObject?>[metadata, time, systolic, diastolic];

    return _releaseAllAfter(resources, () {
      final effectiveAt = DateTime.parse(time.toString()).toLocal();
      final systolicValue = systolic.millimetersOfMercury;
      final diastolicValue = diastolic.millimetersOfMercury;
      final recordId = metadata.recordIdText;
      return <ObservationSummary>[
        ObservationSummary(
          id:
              recordId ??
              'blood-pressure-${effectiveAt.millisecondsSinceEpoch}',
          title: 'Blood pressure',
          value:
              '${_numberString(systolicValue)}/${_numberString(diastolicValue)}',
          kind: ObservationKind.vitalSigns,
          unit: 'mmHg',
          effectiveAt: effectiveAt,
          sourceId: metadata.sourcePackageName,
          recordType: recordTypeLabel,
          recordId: recordId,
          startAt: effectiveAt,
          endAt: effectiveAt,
          primaryNumericValue: systolicValue,
          secondaryNumericValue: diastolicValue,
        ),
      ];
    });
  }

  List<ObservationSummary> _mapHeartRateSummaries(JObject rawRecord) {
    final record = rawRecord.as(gen.HeartRateRecord.type);
    final metadata = record.metadata;
    final startTime = record.startTime;
    final endTime = record.endTime;
    final samples = record.samples;
    final resources = <JObject?>[metadata, startTime, endTime, samples];

    return _releaseAllAfter(resources, () {
      final rangeStart = DateTime.parse(startTime.toString()).toLocal();
      final rangeEnd = DateTime.parse(endTime.toString()).toLocal();
      final sourceId = metadata.sourcePackageName;
      final recordId = metadata.recordIdText;
      return samples
          .asDart()
          .indexed
          .map((entry) {
            final sample = entry.$2;
            final time = sample.time;
            return _releaseAfter(time, (time) {
              final effectiveAt = DateTime.parse(time.toString()).toLocal();
              final bpm = sample.beatsPerMinute;
              return ObservationSummary(
                id:
                    recordId ??
                    'heart-rate-${effectiveAt.millisecondsSinceEpoch}-${entry.$1}',
                title: 'Heart rate',
                value: bpm.toString(),
                kind: ObservationKind.vitalSigns,
                unit: 'beats/minute',
                effectiveAt: effectiveAt,
                sourceId: sourceId,
                recordType: recordTypeLabel,
                recordId: recordId,
                startAt: rangeStart,
                endAt: rangeEnd,
                primaryNumericValue: bpm.toDouble(),
              );
            });
          })
          .toList(growable: false);
    });
  }
}

extension _RecordTypeSummaryMapper on _RecordType {
  _HealthRecordSummaryMapper get mapSummaries => switch (this) {
    _RecordType.steps => (rawRecord, spec) => spec._mapStepsSummaries(
      rawRecord,
    ),
    _RecordType.weight => (rawRecord, spec) => spec._mapWeightSummaries(
      rawRecord,
    ),
    _RecordType.height => (rawRecord, spec) => spec._mapHeightSummaries(
      rawRecord,
    ),
    _RecordType.bloodGlucose =>
      (rawRecord, spec) => spec._mapBloodGlucoseSummaries(rawRecord),
    _RecordType.bloodPressure =>
      (rawRecord, spec) => spec._mapBloodPressureSummaries(rawRecord),
    _RecordType.heartRate => (rawRecord, spec) => spec._mapHeartRateSummaries(
      rawRecord,
    ),
  };
}
