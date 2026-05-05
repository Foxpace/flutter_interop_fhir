// ignore_for_file: invalid_use_of_internal_member

part of 'android_health_connect_jni.dart';

final _healthConnectClientClass = JClass.forName(
  'androidx/health/connect/client/HealthConnectClient',
);

final _deleteMedicalResourcesSafelyMethodId = _healthConnectClientClass
    .instanceMethodId(
      'deleteMedicalResources',
      '(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;',
    );

final _deleteMedicalResourcesSafely =
    jni_internal.ProtectedJniExtensions.lookup<
          NativeFunction<
            jni_internal.JniResult Function(
              Pointer<Void>,
              jni_internal.JMethodIDPtr,
              jni_internal.VarArgs<(Pointer<Void>, Pointer<Void>)>,
            )
          >
        >('globalEnv_CallObjectMethod')
        .asFunction<
          jni_internal.JniResult Function(
            Pointer<Void>,
            jni_internal.JMethodIDPtr,
            Pointer<Void>,
            Pointer<Void>,
          )
        >();

extension _AndroidHealthConnectJniPatient
    on _AndroidHealthConnectJniRepository {
  Future<void> upsertProfile(LocalPatientProfile profile) async {
    _requireAndroidSupport();

    logger.i(
      'Upsert requested for patient=${profile.id} name="${profile.displayNameText}" allergies=${profile.allergies.length} medications=${profile.medications.length}',
    );

    final action = _withHealthConnectSession((context, client) async {
      await _requirePersonalHealthRecordFeature(client);

      final packageName = context.packageNameText!;

      await _withAppWritableMedicalDataSource(
        client: client,
        packageName: packageName,
        run: (dataSource) async {
          await _replaceProfileResources(
            client: client,
            dataSourceId: dataSource.id,
            profile: profile,
          );
        },
      );
    });

    try {
      await action;
    } catch (error, stackTrace) {
      logger.e(
        'Upserting patient profile failed',
        error: '$error',
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<void> deleteProfile(LocalPatientProfile profile) async {
    _requireAndroidSupport();

    final action = _withHealthConnectSession((context, client) async {
      await _requirePersonalHealthRecordFeature(client);

      final packageName = context.packageNameText!;

      await _withAppWritableMedicalDataSource(
        client: client,
        packageName: packageName,
        run: (dataSource) async {
          await _deleteProfileResources(client, dataSource.id, profile);
          logger.i('Deleted app-owned profile resources for ${profile.id}');
        },
      );
    });

    try {
      await action;
    } catch (error, stackTrace) {
      logger.e(
        'Deleting patient profile failed',
        error: '$error',
        stackTrace: stackTrace,
      );
      rethrow;
    }
  }

  Future<MedicalDataSource?> _loadAppMedicalDataSource(
    gen.HealthConnectClient client,
    String packageName,
  ) async {
    final packageNames = _toJavaStringList(<String>[packageName]);
    final request = gen.GetMedicalDataSourcesRequest(packageNames);
    final resources = <JObject?>[packageNames, request];
    return _releaseAllAfterAsync(resources, () async {
      final sources = await client.getMedicalDataSources(request);
      return _releaseAfter(sources, (sources) {
        for (final item in sources.asDart()) {
          final displayName = item.displayName.toDartString(
            releaseOriginal: true,
          );
          if (displayName == _appMedicalDataSourceName) {
            return MedicalDataSource(item);
          }
        }
        return null;
      });
    });
  }

  Future<MedicalDataSource> _loadOrCreateWritableMedicalDataSource({
    required gen.HealthConnectClient client,
    required String packageName,
  }) async {
    final permissionController = client.getPermissionController();

    return _releaseAfterAsync(permissionController, (
      permissionController,
    ) async {
      final grantedPermissions = await _loadGrantedPermissions(
        permissionController,
      );
      if (!grantedPermissions.contains(_medicalWritePermission)) {
        throw StateError(
          'Health Connect medical write permission is not granted.',
        );
      }

      final existing = await _loadAppMedicalDataSource(client, packageName);
      if (existing != null) {
        return existing;
      }

      final baseUri = HealthConnectPlatformJni.parseUri(_appFhirBaseUri);
      final displayName = _appMedicalDataSourceName.toJString();
      final versionText = _appFhirVersion.toJString();
      final version = gen.FhirVersion.parseFhirVersion(versionText);
      final resources = <JObject?>[baseUri, displayName, versionText, version];

      return _releaseAllAfterAsync(resources, () async {
        final request = gen.CreateMedicalDataSourceRequest(
          baseUri,
          displayName,
          version,
        );
        return _releaseAfterAsync(request, (request) async {
          final created = await client.createMedicalDataSource(request);
          return MedicalDataSource(created);
        });
      });
    });
  }

  Future<List<BridgeRecordItem>> _loadMedicalResourceItems({
    required gen.HealthConnectClient client,
    required int resourceType,
  }) async {
    final medicalResources = <BridgeRecordItem>[];
    String? nextPageToken;

    while (true) {
      final request = _buildMedicalReadRequest(
        resourceType: resourceType,
        nextPageToken: nextPageToken,
      );

      nextPageToken = await _loadMedicalResourcePage(
        client: client,
        request: request,
        collectedItems: medicalResources,
      );

      final pageToken = nextPageToken;
      if (pageToken == null || pageToken.isEmpty) {
        break;
      }
    }

    return medicalResources;
  }

  Future<void> _deleteProfileResources(
    gen.HealthConnectClient client,
    String dataSourceId,
    LocalPatientProfile profile,
  ) async {
    final resourceIds = <gen.MedicalResourceId>[
      if (profile.patientResourceId case final patientResourceId?)
        _medicalResourceId(
          dataSourceId: dataSourceId,
          resourceType: gen.FhirResource.FHIR_RESOURCE_TYPE_PATIENT,
          resourceId: _normalizeResourceId(patientResourceId),
        ),
      ...profile.allergyResourceIds.map(
        (resourceId) => _medicalResourceId(
          dataSourceId: dataSourceId,
          resourceType: gen.FhirResource.FHIR_RESOURCE_TYPE_ALLERGY_INTOLERANCE,
          resourceId: _normalizeResourceId(resourceId),
        ),
      ),
      ...profile.medicationResourceIds.map(
        (resourceId) => _medicalResourceId(
          dataSourceId: dataSourceId,
          resourceType:
              gen.FhirResource.FHIR_RESOURCE_TYPE_MEDICATION_STATEMENT,
          resourceId: _normalizeResourceId(resourceId),
        ),
      ),
    ];
    if (resourceIds.isEmpty) {
      return;
    }

    logger.i(
      'Deleting ${resourceIds.length} profile resources for patient=${profile.id} patientResourceId=${profile.patientResourceId}',
    );

    final medicalResourceIds = _toJavaMedicalResourceIdList(
      resourceIds,
      releaseInputs: true,
    );

    await _releaseAfterAsync(
      medicalResourceIds,
      (medicalResourceIds) async =>
          _deleteMedicalResourcesWithSafeBridge(client, medicalResourceIds),
    );
  }

  Future<void> _replaceProfileResources({
    required gen.HealthConnectClient client,
    required String dataSourceId,
    required LocalPatientProfile profile,
  }) async {
    logger.d(
      'Replacing patient resources for ${profile.id} via dataSource=$dataSourceId',
    );

    await _deleteProfileResources(client, dataSourceId, profile);

    final upsertRequests = _buildProfileUpsertRequests(
      dataSourceId: dataSourceId,
      profile: profile,
    );

    logger.d(
      'Prepared ${upsertRequests.length} upsert requests for patient=${profile.id}',
    );

    final javaRequestList = _toJavaUpsertMedicalResourceRequestList(
      upsertRequests,
      releaseInputs: true,
    );

    await _saveMedicalResources(client, javaRequestList);

    logger.i(
      'Upserted patient=${profile.id} with ${profile.fhirResourceCount} profile resources',
    );
  }

  List<gen.UpsertMedicalResourceRequest> _buildProfileUpsertRequests({
    required String dataSourceId,
    required LocalPatientProfile profile,
  }) => <gen.UpsertMedicalResourceRequest>[
    _buildMedicalUpsertRequest(
      dataSourceId: dataSourceId,
      resourceJson: profile.patientResourceJson,
    ),
    ...profile.allergyResourceJsons.map(
      (resourceJson) => _buildMedicalUpsertRequest(
        dataSourceId: dataSourceId,
        resourceJson: resourceJson,
      ),
    ),
    ...profile.medicationResourceJsons.map(
      (resourceJson) => _buildMedicalUpsertRequest(
        dataSourceId: dataSourceId,
        resourceJson: resourceJson,
      ),
    ),
  ];

  Future<void> _saveMedicalResources(
    gen.HealthConnectClient client,
    JList<gen.UpsertMedicalResourceRequest> javaRequestList,
  ) => _releaseAfterAsync(javaRequestList, (javaRequestList) async {
    final result = await client.upsertMedicalResources(javaRequestList);
    _releaseIfPresent(result);
  });

  Future<String?> _loadMedicalResourcePage({
    required gen.HealthConnectClient client,
    required gen.ReadMedicalResourcesRequest request,
    required List<BridgeRecordItem> collectedItems,
  }) => _releaseAfterAsync(request, (request) async {
    final response = await client.readMedicalResources(request);

    return _loadMedicalResourcePageItems(response, collectedItems);
  });

  Future<String?> _loadMedicalResourcePageItems(
    gen.ReadMedicalResourcesResponse response,
    List<BridgeRecordItem> collectedItems,
  ) => _releaseAfterAsync(response, (response) async {
    final pageItems = response.medicalResources;

    _releaseAfter(pageItems, (pageItems) {
      for (final item in pageItems.asDart()) {
        collectedItems.add(_toBridgeMedicalResource(item));
      }
    });

    return response.nextPageToken?.toDartString(releaseOriginal: true);
  });

  BridgeRecordItem _toBridgeMedicalResource(gen.MedicalResource resource) {
    final medicalResourceType = resource.type$1;
    final medicalResourceId = resource.id;
    final medicalResourcePayload = resource.fhirResource;
    final resources = <JObject?>[medicalResourceId, medicalResourcePayload];
    return _releaseAllAfter(resources, () {
      final fhirResourceId = medicalResourceId.fhirResourceId.toDartString(
        releaseOriginal: true,
      );
      final dataSourceId = resource.dataSourceId.toDartString(
        releaseOriginal: true,
      );
      final resourceJson = medicalResourcePayload.data.toDartString(
        releaseOriginal: true,
      );

      return BridgeRecordItem(
        data: resourceJson,
        fhirResourceId: fhirResourceId,
        kind: _toMedicalKind(medicalResourceType),
        medicalResourceType: medicalResourceType,
        dataSourceId: dataSourceId,
      );
    });
  }

  gen.UpsertMedicalResourceRequest _buildMedicalUpsertRequest({
    required String dataSourceId,
    required String resourceJson,
  }) {
    final dataSourceIdValue = dataSourceId.toJString();
    final versionText = _appFhirVersion.toJString();
    final version = gen.FhirVersion.parseFhirVersion(versionText);
    final resourceJsonValue = resourceJson.toJString();
    final resources = <JObject?>[
      dataSourceIdValue,
      versionText,
      version,
      resourceJsonValue,
    ];
    return _releaseAllAfter(
      resources,
      () => gen.UpsertMedicalResourceRequest(
        dataSourceIdValue,
        version,
        resourceJsonValue,
      ),
    );
  }

  gen.MedicalResourceId _medicalResourceId({
    required String dataSourceId,
    required int resourceType,
    required String resourceId,
  }) {
    logger.d(
      'Building MedicalResourceId type=$resourceType id=$resourceId dataSource=$dataSourceId',
    );

    final dataSourceIdValue = dataSourceId.toJString();
    final resourceIdValue = resourceId.toJString();
    final resources = <JObject?>[dataSourceIdValue, resourceIdValue];

    return _releaseAllAfter(
      resources,
      () => gen.MedicalResourceId(
        dataSourceIdValue,
        resourceType,
        resourceIdValue,
      ),
    );
  }

  String _normalizeResourceId(String resourceIdOrReference) =>
      resourceIdOrReference.trim().split('/').last;

  Future<void> _deleteMedicalResourcesWithSafeBridge(
    gen.HealthConnectClient client,
    JList<gen.MedicalResourceId> medicalResourceIds,
  ) async {
    final port = jni_internal.ReceivePort();
    final continuation =
        jni_internal.ProtectedJniExtensions.newPortContinuation(port);
    final result = _deleteMedicalResourcesSafely(
      client.reference.pointer,
      _deleteMedicalResourcesSafelyMethodId.pointer,
      medicalResourceIds.reference.pointer,
      continuation.pointer,
    ).object<JObject?>();
    continuation.release();

    if (result == null) {
      return;
    }

    if (!result.isInstanceOf(jni_internal.coroutineSingletonsClass)) {
      result.release();
      return;
    }

    result.release();

    final address = await port.first;

    if (address == 0) {
      return;
    }

    final completion = JObject.fromReference(
      jni_internal.JGlobalReference(
        jni_internal.JObjectPtr.fromAddress(address),
      ),
    );
    if (completion.isInstanceOf(jni_internal.result$Class)) {
      final value = jni_internal.resultValueField.getNullable(
        completion,
        const jni_internal.$JObject$Type$(),
      );

      completion.release();

      if (value != null) {
        value.release();
      }

      return;
    }

    if (completion.isInstanceOf(jni_internal.result$FailureClass)) {
      final exception = jni_internal.failureExceptionField.get(
        completion,
        const jni_internal.$JObject$Type$(),
      );

      completion.release();

      Jni.throwException(exception.reference.toPointer());
    }

    completion.release();
  }

  gen.ReadMedicalResourcesRequest _buildMedicalReadRequest({
    required int resourceType,
    required String? nextPageToken,
  }) {
    if (nextPageToken == null) {
      final sourceIds = _toJavaStringSet(const <String>{});

      return _releaseAfter(
        sourceIds,
        (sourceIds) => gen.ReadMedicalResourcesInitialRequest(
          resourceType,
          sourceIds,
          _healthConnectPageSize,
        ),
      );
    }

    final pageToken = nextPageToken.toJString();

    return _releaseAfter(
      pageToken,
      (pageToken) => gen.ReadMedicalResourcesPageRequest(
        pageToken,
        _healthConnectPageSize,
      ),
    );
  }

  List<BridgeRecordItem> _filterOwnedMedicalItems(
    List<BridgeRecordItem> items, {
    required String? appDataSourceId,
  }) {
    if (appDataSourceId == null || appDataSourceId.isEmpty) {
      return const <BridgeRecordItem>[];
    }
    return items
        .where((item) => item.dataSourceId == appDataSourceId)
        .toList(growable: false);
  }

  String _toMedicalKind(int type) {
    if (type == gen.MedicalResource.MEDICAL_RESOURCE_TYPE_PERSONAL_DETAILS) {
      return 'patient';
    }
    if (type ==
        gen.MedicalResource.MEDICAL_RESOURCE_TYPE_ALLERGIES_INTOLERANCES) {
      return 'allergy';
    }
    if (type == gen.MedicalResource.MEDICAL_RESOURCE_TYPE_MEDICATIONS) {
      return 'medication';
    }
    if (type == gen.MedicalResource.MEDICAL_RESOURCE_TYPE_VITAL_SIGNS) {
      return 'vital-signs';
    }
    return 'laboratory';
  }
}
