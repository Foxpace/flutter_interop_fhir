part of 'android_health_connect_jni.dart';

extension _AndroidHealthConnectJniObservations
    on _AndroidHealthConnectJniRepository {
  Future<void> createObservation(HealthObservationInput input) async {
    await _upsertObservation(input, create: true);
  }

  Future<void> updateObservation(HealthObservationInput input) async {
    await _upsertObservation(input, create: false);
  }

  Future<void> deleteObservation(ObservationSummary observation) async {
    _requireAndroidSupport();

    final action = _withHealthConnectSession((context, client) async {
      if (observation.recordType != null && observation.recordId != null) {
        await _deleteFitnessRecord(client, observation);
        logger.i(
          'Deleted fitness observation type=${observation.recordType} id=${observation.recordId}',
        );
        return;
      }

      if (observation.medicalDataSourceId == null || observation.id.isEmpty) {
        throw ArgumentError(
          'Observation cannot be deleted without a record id.',
        );
      }

      await _deleteMedicalObservation(client, observation);

      logger.i('Deleted medical observation ${observation.id}');
    });

    try {
      await action;
    } catch (error) {
      logger.e('Deleting observation failed', error: '$error');
      rethrow;
    }
  }

  Future<void> _upsertObservation(
    HealthObservationInput input, {
    required bool create,
  }) async {
    _requireAndroidSupport();

    final action = _withHealthConnectSession((context, client) async {
      final record = _buildRecordFromInput(input, create: create);
      final recordList = _toJavaRecordList(<JObject>[
        record,
      ], releaseInputs: true);

      await _saveObservationRecord(
        client: client,
        recordList: recordList,
        create: create,
      );

      logger.i(
        '${create ? 'Created' : 'Updated'} ${input.type.name} record ${input.recordId ?? ''}'
            .trim(),
      );
    });

    try {
      await action;
    } catch (error) {
      logger.e(
        create ? 'Creating observation failed' : 'Updating observation failed',
        error: '$error',
      );
      rethrow;
    }
  }

  Future<void> _deleteFitnessRecord(
    gen.HealthConnectClient client,
    ObservationSummary observation,
  ) async {
    final recordIds = _toJavaStringList(<String>[observation.recordId!]);
    final clientIds = _toJavaStringList(const <String>[]);
    final recordClass = _toRecordKClass(observation.recordType!);
    final resources = <JObject?>[recordIds, clientIds, recordClass];

    await _releaseAllAfterAsync(resources, () async {
      await client.deleteRecords(recordClass, recordIds, clientIds);
    });
  }

  Future<void> _deleteMedicalObservation(
    gen.HealthConnectClient client,
    ObservationSummary observation,
  ) async {
    final medicalObservationId = _medicalResourceId(
      dataSourceId: observation.medicalDataSourceId!,
      resourceType: gen.FhirResource.FHIR_RESOURCE_TYPE_OBSERVATION,
      resourceId: observation.id,
    );
    final medicalObservationIds = _toJavaMedicalResourceIdList(
      <gen.MedicalResourceId>[medicalObservationId],
      releaseInputs: true,
    );
    await _releaseAfterAsync(medicalObservationIds, (
      medicalObservationIds,
    ) async {
      await _deleteMedicalResourcesWithSafeBridge(
        client,
        medicalObservationIds,
      );
    });
  }

  Future<void> _saveObservationRecord({
    required gen.HealthConnectClient client,
    required JList<gen.Record?> recordList,
    required bool create,
  }) => _releaseAfterAsync(recordList, (recordList) async {
    if (create) {
      final result = await client.insertRecords(recordList);
      _releaseIfPresent(result);
      return;
    }
    await client.updateRecords(recordList);
  });
}

typedef _HealthRecordBuilder =
    JObject Function(
      _AndroidHealthConnectJniRepository repository,
      HealthObservationInput input,
      _HealthRecordTimes times,
      gen.Metadata metadata,
    );

final class _HealthRecordTimes {
  _HealthRecordTimes({
    required this.effectiveAt,
    required this.startAt,
    required this.endAt,
  });

  _HealthRecordTimes.fromInput(
    _AndroidHealthConnectJniRepository repository,
    HealthObservationInput input,
  ) : effectiveAt = repository._instantFromDateTime(input.effectiveAt.toUtc()),
      startAt = repository._instantFromDateTime(
        (input.startAt ?? input.effectiveAt).toUtc(),
      ),
      endAt = repository._instantFromDateTime(
        (input.endAt ?? input.effectiveAt).toUtc(),
      );

  final gen.Instant effectiveAt;
  final gen.Instant startAt;
  final gen.Instant endAt;

  List<JObject?> get resources => <JObject?>[effectiveAt, startAt, endAt];
}

extension _AndroidHealthConnectJniObservationFactory
    on _AndroidHealthConnectJniRepository {
  JObject _buildRecordFromInput(
    HealthObservationInput input, {
    required bool create,
  }) {
    final metadata = create || input.recordId == null
        ? gen.Metadata.manualEntry$2()
        : gen.Metadata.manualEntryWithId$1(input.recordId!.toJString());
    final times = _HealthRecordTimes.fromInput(this, input);
    final resources = <JObject?>[metadata, ...times.resources];

    return _releaseAllAfter(
      resources,
      () => _recordTypeForInput(
        input.type,
      ).buildRecord(this, input, times, metadata),
    );
  }

  JObject _buildStepsRecord(
    HealthObservationInput input,
    _HealthRecordTimes times,
    gen.Metadata metadata,
  ) => gen.StepsRecord(
    times.startAt,
    _zoneOffsetUtc,
    times.endAt,
    _zoneOffsetUtc,
    input.primaryValue.round(),
    metadata.as(gen.Metadata.type),
  );

  JObject _buildWeightRecord(
    HealthObservationInput input,
    _HealthRecordTimes times,
    gen.Metadata metadata,
  ) {
    final weight = gen.Mass.kilograms$1(input.primaryValue);
    return _releaseAfter(
      weight,
      (weight) => gen.WeightRecord(
        times.effectiveAt,
        _zoneOffsetUtc,
        weight,
        metadata,
      ).as(gen.Record.type),
    );
  }

  JObject _buildHeightRecord(
    HealthObservationInput input,
    _HealthRecordTimes times,
    gen.Metadata metadata,
  ) {
    final height = gen.Length.meters$1(input.primaryValue);
    return _releaseAfter(
      height,
      (height) => gen.HeightRecord(
        times.effectiveAt,
        _zoneOffsetUtc,
        height,
        metadata,
      ).as(gen.Record.type),
    );
  }

  JObject _buildBloodGlucoseRecord(
    HealthObservationInput input,
    _HealthRecordTimes times,
    gen.Metadata metadata,
  ) {
    final level = gen.BloodGlucose.millimolesPerLiter$1(input.primaryValue);
    return _releaseAfter(
      level,
      (level) => gen.BloodGlucoseRecord(
        times.effectiveAt,
        _zoneOffsetUtc,
        metadata,
        level,
        gen.BloodGlucoseRecord.SPECIMEN_SOURCE_UNKNOWN,
        0,
        gen.BloodGlucoseRecord.RELATION_TO_MEAL_UNKNOWN,
      ).as(gen.Record.type),
    );
  }

  JObject _buildBloodPressureRecord(
    HealthObservationInput input,
    _HealthRecordTimes times,
    gen.Metadata metadata,
  ) {
    final diastolicValue = input.secondaryValue;

    if (diastolicValue == null) {
      throw ArgumentError('bloodPressure requires secondaryValue.');
    }

    final systolic = gen.Pressure.millimetersOfMercury$1(input.primaryValue);
    final diastolic = gen.Pressure.millimetersOfMercury$1(diastolicValue);
    final resources = <JObject?>[systolic, diastolic];

    return _releaseAllAfter(
      resources,
      () => gen.BloodPressureRecord(
        times.effectiveAt,
        _zoneOffsetUtc,
        metadata,
        systolic,
        diastolic,
        gen.BloodPressureRecord.BODY_POSITION_UNKNOWN,
        gen.BloodPressureRecord.MEASUREMENT_LOCATION_UNKNOWN,
      ).as(gen.Record.type),
    );
  }

  JObject _buildHeartRateRecord(
    HealthObservationInput input,
    _HealthRecordTimes times,
    gen.Metadata metadata,
  ) {
    final sample = gen.HeartRateRecord$Sample(
      times.effectiveAt,
      input.primaryValue.round(),
    );
    final samples = _toJavaHeartRateSampleList(<gen.HeartRateRecord$Sample>[
      sample,
    ], releaseInputs: true);
    return _releaseAfter(
      samples,
      (samples) => gen.HeartRateRecord(
        times.startAt,
        _zoneOffsetUtc,
        times.endAt,
        _zoneOffsetUtc,
        samples,
        metadata,
      ).as(gen.Record.type),
    );
  }

  _RecordType _recordTypeForInput(HealthObservationRecordType inputType) =>
      switch (inputType) {
        HealthObservationRecordType.steps => _RecordType.steps,
        HealthObservationRecordType.weight => _RecordType.weight,
        HealthObservationRecordType.height => _RecordType.height,
        HealthObservationRecordType.bloodGlucose => _RecordType.bloodGlucose,
        HealthObservationRecordType.bloodPressure => _RecordType.bloodPressure,
        HealthObservationRecordType.heartRate => _RecordType.heartRate,
      };
}

extension _RecordTypeBuilder on _RecordType {
  JObject buildRecord(
    _AndroidHealthConnectJniRepository repository,
    HealthObservationInput input,
    _HealthRecordTimes times,
    gen.Metadata metadata,
  ) => builder(repository, input, times, metadata);

  _HealthRecordBuilder get builder => switch (this) {
    _RecordType.steps =>
      (repository, input, times, metadata) =>
          repository._buildStepsRecord(input, times, metadata),
    _RecordType.weight =>
      (repository, input, times, metadata) =>
          repository._buildWeightRecord(input, times, metadata),
    _RecordType.height =>
      (repository, input, times, metadata) =>
          repository._buildHeightRecord(input, times, metadata),
    _RecordType.bloodGlucose =>
      (repository, input, times, metadata) =>
          repository._buildBloodGlucoseRecord(input, times, metadata),
    _RecordType.bloodPressure =>
      (repository, input, times, metadata) =>
          repository._buildBloodPressureRecord(input, times, metadata),
    _RecordType.heartRate =>
      (repository, input, times, metadata) =>
          repository._buildHeartRateRecord(input, times, metadata),
  };
}
