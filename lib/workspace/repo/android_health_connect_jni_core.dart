part of 'android_health_connect_jni.dart';

extension _AndroidHealthConnectJniCore on _AndroidHealthConnectJniRepository {
  Future<HealthAvailability> getAvailability() async {
    if (!_supported) {
      return HealthAvailability.unsupported(_unsupportedMessage);
    }

    final action = _withHealthConnectSession((context, client) async {
      logger.d('Checking Health Connect availability');

      final statusCode = gen.HealthConnectClient.getSdkStatus$1(context);
      final status = _toRuntimeStatus(statusCode);

      if (status != HealthRuntimeStatus.ready) {
        return _buildAvailability(
          status: status,
          access: HealthAccessLevel.none,
        );
      }

      final accessSnapshot = await _loadAccessSnapshot(client);
      return _buildAvailability(
        status: HealthRuntimeStatus.ready,
        access: accessSnapshot.access,
      );
    });

    try {
      return await action;
    } catch (error) {
      logger.e('Health Connect availability check failed', error: '$error');
      return _buildAvailability(
        status: HealthRuntimeStatus.bridgeDetached,
        access: HealthAccessLevel.none,
        platformMessage: 'Unable to reach the native Health Connect bridge.',
      );
    }
  }

  Future<HealthWorkspace> readWorkspace() async {
    final availability = await getAvailability();

    if (!availability.sdkAvailable || !availability.canSyncAnyData) {
      return HealthWorkspace(availability: availability);
    }

    final action = _loadWorkspaceSnapshot(availability);

    try {
      return await action;
    } catch (error) {
      logger.e('Health Connect workspace load failed', error: '$error');
      rethrow;
    }
  }

  Future<HealthWorkspace> readPatientWorkspace() async {
    final availability = await getAvailability();

    if (!availability.sdkAvailable || !availability.canSyncAnyData) {
      return HealthWorkspace(availability: availability);
    }

    final action = _loadPatientWorkspaceSnapshot(availability);

    try {
      return await action;
    } catch (error) {
      logger.e('Health Connect patient workspace load failed', error: '$error');
      rethrow;
    }
  }

  Future<HealthObservationPage> readObservationRange({
    required ObservationKind? kind,
    required HealthObservationRange range,
  }) async {
    final availability = await getAvailability();
    final now = DateTime.now();
    final startAt = range.startAt(now);

    if (!availability.sdkAvailable || !availability.canSyncAnyData) {
      return HealthObservationPage(
        availability: availability,
        fhirVersion: _appFhirVersion,
        lastSyncedAt: now,
      );
    }

    final canReadMedical =
        availability.access == HealthAccessLevel.medical ||
        availability.access == HealthAccessLevel.full;
    final canReadFitness =
        availability.access == HealthAccessLevel.fitness ||
        availability.access == HealthAccessLevel.full;

    return _withHealthConnectSession((context, client) async {
      final observations = <ObservationSummary>[];

      if (canReadMedical && _shouldLoadMedicalKind(kind)) {
        final medicalResources = await _loadMedicalWorkspaceResources(
          client,
          true,
        );
        observations.addAll(
          _filterObservationsByRange(
            _toMedicalObservationSummaries(medicalResources),
            startAt: startAt,
            endAt: now,
          ),
        );
      }

      if (canReadFitness) {
        observations.addAll(
          await _loadFitnessObservationsInRange(
            client: client,
            kind: kind,
            startAt: startAt,
            endAt: now,
          ),
        );
      }

      return HealthObservationPage(
        availability: availability,
        fhirVersion: _appFhirVersion,
        lastSyncedAt: now,
        observations: observations..sort(_sortObservationsNewestFirst),
      );
    });
  }

  Future<HealthWorkspace> _loadWorkspaceSnapshot(
    HealthAvailability availability,
  ) => _withHealthConnectSession((context, client) async {
    final packageName = context.packageNameText;
    final canReadMedical =
        availability.access == HealthAccessLevel.medical ||
        availability.access == HealthAccessLevel.full;
    final canReadFitness =
        availability.access == HealthAccessLevel.fitness ||
        availability.access == HealthAccessLevel.full;

    final appDataSource = canReadMedical && packageName != null
        ? await _loadAppMedicalDataSource(client, packageName)
        : null;

    final medicalResources = await _loadMedicalWorkspaceResources(
      client,
      canReadMedical,
    );
    final fitObservations = canReadFitness
        ? await _loadFitnessObservations(client)
        : const <ObservationSummary>[];

    final patients = _toPatientSummaries(medicalResources.patients);
    final medicalObservations = _toMedicalObservationSummaries(
      medicalResources,
    );
    final profiles = _toLocalPatientProfiles(appDataSource, medicalResources);

    final snapshot = _buildWorkspaceSnapshot(
      patients: patients,
      medicalObservations: medicalObservations,
      fitnessObservations: fitObservations,
    );

    logger.i(
      'Loaded patients=${patients.length}, observations=${snapshot.observations.length}',
    );

    return HealthWorkspace(
      availability: availability,
      profiles: profiles,
      snapshot: snapshot,
    );
  });

  Future<HealthWorkspace> _loadPatientWorkspaceSnapshot(
    HealthAvailability availability,
  ) => _withHealthConnectSession((context, client) async {
    final packageName = context.packageNameText;
    final canReadMedical =
        availability.access == HealthAccessLevel.medical ||
        availability.access == HealthAccessLevel.full;

    final appDataSource = canReadMedical && packageName != null
        ? await _loadAppMedicalDataSource(client, packageName)
        : null;
    final medicalResources = await _loadMedicalWorkspaceResources(
      client,
      canReadMedical,
    );
    final patients = _toPatientSummaries(medicalResources.patients);
    final medicalObservations = _toMedicalObservationSummaries(
      medicalResources,
    );
    final profiles = _toLocalPatientProfiles(appDataSource, medicalResources);
    final snapshot = _buildWorkspaceSnapshot(
      patients: patients,
      medicalObservations: medicalObservations,
      fitnessObservations: const <ObservationSummary>[],
    );

    logger.i(
      'Loaded patient workspace patients=${patients.length}, observations=${snapshot.observations.length}',
    );

    return HealthWorkspace(
      availability: availability,
      profiles: profiles,
      snapshot: snapshot,
    );
  });

  HealthAvailability _buildAvailability({
    required HealthRuntimeStatus status,
    required HealthAccessLevel access,
    String platformMessage = '',
  }) => HealthAvailability(
    status: status,
    access: access,
    platformMessage: platformMessage,
  );

  void _requireAndroidSupport() {
    if (!_supported) {
      throw UnsupportedError(_unsupportedMessage);
    }
  }

  HealthRuntimeStatus _toRuntimeStatus(int code) {
    if (code == gen.HealthConnectClient.SDK_AVAILABLE) {
      return HealthRuntimeStatus.ready;
    }
    if (code ==
        gen.HealthConnectClient.SDK_UNAVAILABLE_PROVIDER_UPDATE_REQUIRED) {
      return HealthRuntimeStatus.providerUpdateRequired;
    }
    return HealthRuntimeStatus.sdkUnavailable;
  }

  gen.HealthConnectClient _getClient(gen.Context context) =>
      gen.HealthConnectClient.getOrCreate$1(context);

  gen.Instant _instantFromDateTime(DateTime value) =>
      gen.Instant.ofEpochMilli(value.millisecondsSinceEpoch)!;

  gen.ZoneOffset get _zoneOffsetUtc => gen.ZoneOffset.UTC!;
}

bool _shouldLoadMedicalKind(ObservationKind? kind) =>
    kind == null ||
    kind == ObservationKind.vitalSigns ||
    kind == ObservationKind.laboratory;

List<ObservationSummary> _filterObservationsByRange(
  List<ObservationSummary> observations, {
  required DateTime startAt,
  required DateTime endAt,
}) => observations
    .where((observation) {
      final effectiveAt = observation.effectiveAt;
      if (effectiveAt == null) {
        return false;
      }
      return !effectiveAt.isBefore(startAt) && !effectiveAt.isAfter(endAt);
    })
    .toList(growable: false);

int _sortObservationsNewestFirst(
  ObservationSummary left,
  ObservationSummary right,
) {
  final leftValue = left.effectiveAt?.millisecondsSinceEpoch ?? 0;
  final rightValue = right.effectiveAt?.millisecondsSinceEpoch ?? 0;
  return rightValue.compareTo(leftValue);
}

final class _MedicalResourceGroupSpec {
  const _MedicalResourceGroupSpec({
    required this.resourceType,
    required this.loadItems,
  });

  final int resourceType;
  final bool loadItems;
}

final class _MedicalWorkspaceResources {
  const _MedicalWorkspaceResources({
    required this.patients,
    required this.allergies,
    required this.medications,
    required this.laboratoryResults,
    required this.vitalSigns,
  });

  final List<BridgeRecordItem> patients;
  final List<BridgeRecordItem> allergies;
  final List<BridgeRecordItem> medications;
  final List<BridgeRecordItem> laboratoryResults;
  final List<BridgeRecordItem> vitalSigns;
}

extension _AndroidHealthConnectJniWorkspaceFactory
    on _AndroidHealthConnectJniRepository {
  Future<_MedicalWorkspaceResources> _loadMedicalWorkspaceResources(
    gen.HealthConnectClient client,
    bool canReadMedical,
  ) async {
    final groupedItems = <int, List<BridgeRecordItem>>{};

    for (final spec in _medicalWorkspaceResourceSpecs) {
      groupedItems[spec.resourceType] = spec.loadItems && canReadMedical
          ? await _loadMedicalResourceItems(
              client: client,
              resourceType: spec.resourceType,
            )
          : const <BridgeRecordItem>[];
    }

    return _MedicalWorkspaceResources(
      patients: groupedItems[_medicalPersonalDetailsType]!,
      allergies: groupedItems[_medicalAllergiesType]!,
      medications: groupedItems[_medicalMedicationsType]!,
      laboratoryResults: groupedItems[_medicalLaboratoryType]!,
      vitalSigns: groupedItems[_medicalVitalSignsType]!,
    );
  }

  List<PatientSummary> _toPatientSummaries(List<BridgeRecordItem> items) =>
      items
          .map(PatientSummary.fromBridgeItem)
          .whereType<PatientSummary>()
          .toList(growable: false);

  List<ObservationSummary> _toMedicalObservationSummaries(
    _MedicalWorkspaceResources resources,
  ) {
    final items = <BridgeRecordItem>[
      ...resources.laboratoryResults,
      ...resources.vitalSigns,
    ];

    return items
        .map(ObservationSummary.fromBridgeItem)
        .whereType<ObservationSummary>()
        .toList(growable: false);
  }

  List<BridgeRecordItem> _loadOwnedMedicalItems(
    List<BridgeRecordItem> items,
    MedicalDataSource? appDataSource,
  ) => _filterOwnedMedicalItems(items, appDataSourceId: appDataSource?.id);

  List<LocalPatientProfile> _toLocalPatientProfiles(
    MedicalDataSource? appDataSource,
    _MedicalWorkspaceResources resources,
  ) {
    if (appDataSource == null) {
      return const <LocalPatientProfile>[];
    }

    final ownedPatientItems = _loadOwnedMedicalItems(
      resources.patients,
      appDataSource,
    );
    final ownedAllergyItems = _loadOwnedMedicalItems(
      resources.allergies,
      appDataSource,
    );
    final ownedMedicationItems = _loadOwnedMedicalItems(
      resources.medications,
      appDataSource,
    );

    final patientItemsById = <String, BridgeRecordItem>{
      for (final item in ownedPatientItems)
        if (PatientSummary.fromBridgeItem(item) case final patient?)
          patient.id: item,
    };
    final allergyItemsByPatientId = _groupItemsByPatientId(
      ownedAllergyItems,
      patientIdFromItem: _patientIdFromAllergyItem,
    );
    final medicationItemsByPatientId = _groupItemsByPatientId(
      ownedMedicationItems,
      patientIdFromItem: _patientIdFromMedicationItem,
    );
    final patientIds = <String>{
      ...patientItemsById.keys,
      ...allergyItemsByPatientId.keys,
      ...medicationItemsByPatientId.keys,
    };

    return patientIds
        .map(
          (patientId) => LocalPatientProfile.fromHealthConnect(
            patient: patientItemsById[patientId],
            allergies:
                allergyItemsByPatientId[patientId] ??
                const <BridgeRecordItem>[],
            medications:
                medicationItemsByPatientId[patientId] ??
                const <BridgeRecordItem>[],
          ),
        )
        .toList(growable: false)
      ..sort(
        (left, right) => left.displayNameText.compareTo(right.displayNameText),
      );
  }

  HealthSnapshot _buildWorkspaceSnapshot({
    required List<PatientSummary> patients,
    required List<ObservationSummary> medicalObservations,
    required List<ObservationSummary> fitnessObservations,
  }) => HealthSnapshot(
    fhirVersion: _appFhirVersion,
    lastSyncedAt: DateTime.now(),
    patients: patients,
    observations: <ObservationSummary>[
      ...medicalObservations,
      ...fitnessObservations,
    ]..sort(_sortObservationsNewestFirst),
  ).ensureFhirObservations();

  Map<String, List<BridgeRecordItem>> _groupItemsByPatientId(
    List<BridgeRecordItem> items, {
    required String? Function(BridgeRecordItem item) patientIdFromItem,
  }) {
    final groupedItems = <String, List<BridgeRecordItem>>{};

    for (final item in items) {
      final patientId = patientIdFromItem(item);

      if (patientId == null || patientId.isEmpty) {
        continue;
      }

      groupedItems.putIfAbsent(patientId, () => <BridgeRecordItem>[]).add(item);
    }

    return groupedItems;
  }

  String? _patientIdFromAllergyItem(BridgeRecordItem item) {
    final data = item.data;
    if (data == null || data.isEmpty) {
      return null;
    }

    final resource = FhirAllergyIntoleranceResource.fromJson(
      jsonDecode(data) as Map<String, dynamic>,
    );
    return resource.patient.reference.split('/').last;
  }

  String? _patientIdFromMedicationItem(BridgeRecordItem item) {
    final data = item.data;
    if (data == null || data.isEmpty) {
      return null;
    }

    final resource = FhirMedicationStatementResource.fromJson(
      jsonDecode(data) as Map<String, dynamic>,
    );
    return resource.subject.reference.split('/').last;
  }

  List<_MedicalResourceGroupSpec> get _medicalWorkspaceResourceSpecs =>
      const <_MedicalResourceGroupSpec>[
        _MedicalResourceGroupSpec(
          resourceType: _medicalPersonalDetailsType,
          loadItems: true,
        ),
        _MedicalResourceGroupSpec(
          resourceType: _medicalAllergiesType,
          loadItems: true,
        ),
        _MedicalResourceGroupSpec(
          resourceType: _medicalMedicationsType,
          loadItems: true,
        ),
        _MedicalResourceGroupSpec(
          resourceType: _medicalLaboratoryType,
          loadItems: true,
        ),
        _MedicalResourceGroupSpec(
          resourceType: _medicalVitalSignsType,
          loadItems: true,
        ),
      ];

  static const _medicalPersonalDetailsType =
      gen.MedicalResource.MEDICAL_RESOURCE_TYPE_PERSONAL_DETAILS;
  static const _medicalAllergiesType =
      gen.MedicalResource.MEDICAL_RESOURCE_TYPE_ALLERGIES_INTOLERANCES;
  static const _medicalMedicationsType =
      gen.MedicalResource.MEDICAL_RESOURCE_TYPE_MEDICATIONS;
  static const _medicalLaboratoryType =
      gen.MedicalResource.MEDICAL_RESOURCE_TYPE_LABORATORY_RESULTS;
  static const _medicalVitalSignsType =
      gen.MedicalResource.MEDICAL_RESOURCE_TYPE_VITAL_SIGNS;
}
