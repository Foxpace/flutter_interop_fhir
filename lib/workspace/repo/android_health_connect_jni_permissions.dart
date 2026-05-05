part of 'android_health_connect_jni.dart';

extension _AndroidHealthConnectJniPermissions
    on _AndroidHealthConnectJniRepository {
  Future<bool> requestPermissions() async {
    if (!_supported) {
      return false;
    }

    final action = _withAndroidContext((context) async {
      final statusCode = gen.HealthConnectClient.getSdkStatus$1(context);

      if (statusCode != gen.HealthConnectClient.SDK_AVAILABLE) {
        logger.e(
          'Health Connect permission request failed',
          error: 'Health Connect SDK unavailable',
        );
        return false;
      }

      return _withHealthConnectClient(context, (client) async {
        final permissionRequest = await _loadPermissionRequest(client);

        if (permissionRequest.isEmpty) {
          logger.i('No missing Health Connect permissions to request');
          return true;
        }

        if (HealthConnectPlatformJni.sdkInt >=
            HealthConnectPlatformJni.upsideDownCake) {
          return _launchRuntimePermissionDialog(permissionRequest);
        }

        return _launchHealthConnectPermissionIntent(permissionRequest);
      });
    });

    try {
      return await action;
    } catch (error) {
      logger.e('Health Connect permission request failed', error: '$error');
      return false;
    }
  }

  Future<bool> openProviderSettings() async {
    if (!_supported) {
      return false;
    }

    final action = _withAndroidContext((context) async {
      final statusCode = gen.HealthConnectClient.getSdkStatus$1(context);
      final intent =
          statusCode ==
              gen.HealthConnectClient.SDK_UNAVAILABLE_PROVIDER_UPDATE_REQUIRED
          ? _buildProviderUpdateIntent(context)
          : gen.HealthConnectClient.getHealthConnectManageDataIntent$1(context);

      _releaseAfter(intent, (intent) {
        HealthConnectPlatformJni.addNewTaskFlag(intent);
        context.startActivity(intent);
      });

      logger.i('Opened Health Connect settings');
      return true;
    });

    try {
      return await action;
    } catch (error) {
      logger.e('Opening Health Connect settings failed', error: '$error');
      return false;
    }
  }

  Future<bool> _launchHealthConnectPermissionIntent(
    Set<String> permissionRequest,
  ) async {
    final engineId = PlatformDispatcher.instance.engineId;

    if (engineId == null) {
      logger.e(
        'Health Connect permission request failed',
        error: 'No Flutter engine id is available for permission request.',
      );
      return false;
    }

    final activity = androidActivity(engineId);

    return _releaseAfterAsync(activity, (activity) async {
      if (activity == null) {
        logger.e(
          'Health Connect permission request failed',
          error: 'No attached Android activity is available.',
        );
        return false;
      }

      final permissions = _toJavaStringSet(permissionRequest);
      final contract =
          gen.PermissionController.createRequestPermissionResultContract$1();
      final resources = <JObject?>[permissions, contract];

      return _releaseAllAfterAsync(resources, () async {
        final intent = HealthConnectPlatformJni.createActivityResultIntent(
          contract,
          activity,
          permissions,
        );
        _releaseAfter(intent, (intent) {
          gen.ActivityCompat.startActivityForResult(
            activity,
            intent,
            HealthConnectPlatformJni.permissionRequestCode,
            null,
          );
        });

        logger.i(
          'Launched Health Connect permission request for ${permissionRequest.length} permissions',
        );
        return true;
      });
    });
  }

  Future<bool> _launchRuntimePermissionDialog(
    Set<String> permissionRequest,
  ) async {
    final engineId = PlatformDispatcher.instance.engineId;

    if (engineId == null) {
      logger.e(
        'Android Health permission request failed',
        error: 'No Flutter engine id is available for permission request.',
      );
      return false;
    }

    final activity = androidActivity(engineId);

    return _releaseAfterAsync(activity, (activity) async {
      if (activity == null) {
        logger.e(
          'Android Health permission request failed',
          error: 'No attached Android activity is available.',
        );
        return false;
      }

      final permissionArray = JArray.of<JString>(
        JString.type,
        permissionRequest.map((item) => item.toJString()),
      );
      _releaseAfter(permissionArray, (permissionArray) {
        HealthConnectPlatformJni.requestHealthPermissions(
          activity,
          permissionArray,
          HealthConnectPlatformJni.permissionRequestCode,
        );
      });

      logger.i(
        'Launched Android Health permission request for ${permissionRequest.length} permissions',
      );
      return true;
    });
  }

  Future<Set<String>> _loadPermissionRequest(
    gen.HealthConnectClient client,
  ) async {
    final features = client.getFeatures();

    return _releaseAfterAsync(features, (features) async {
      final permissionController = client.getPermissionController();

      return _releaseAfterAsync(permissionController, (
        permissionController,
      ) async {
        final grantedPermissions = await _loadGrantedPermissions(
          permissionController,
        );
        final featureStatus = features.getFeatureStatus(
          gen.HealthConnectFeatures.FEATURE_PERSONAL_HEALTH_RECORD,
        );
        final requestablePermissions = <String>{..._fitnessPermissions};
        if (featureStatus ==
            gen.HealthConnectFeatures.FEATURE_STATUS_AVAILABLE) {
          requestablePermissions.addAll(_medicalPermissions);
        }

        final missingPermissions = requestablePermissions.difference(
          grantedPermissions,
        );

        logger.i(
          'Health Connect permission snapshot: granted=${grantedPermissions.length}, requestable=${requestablePermissions.length}, missing=${missingPermissions.length}, phrFeature=$featureStatus',
        );
        return missingPermissions;
      });
    });
  }

  Future<
    ({
      HealthAccessLevel access,
      int featureStatus,
      Set<String> grantedPermissions,
    })
  >
  _loadAccessSnapshot(gen.HealthConnectClient client) async {
    final features = client.getFeatures();

    return _releaseAfterAsync(features, (features) async {
      final permissionController = client.getPermissionController();

      return _releaseAfterAsync(permissionController, (
        permissionController,
      ) async {
        final featureStatus = features.getFeatureStatus(
          gen.HealthConnectFeatures.FEATURE_PERSONAL_HEALTH_RECORD,
        );
        final grantedPermissions = await _loadGrantedPermissions(
          permissionController,
        );
        final featureAvailable =
            featureStatus == gen.HealthConnectFeatures.FEATURE_STATUS_AVAILABLE;
        final medicalGranted =
            featureAvailable &&
            _medicalPermissions.every(grantedPermissions.contains);
        final fitnessGranted = _fitnessPermissions.every(
          grantedPermissions.contains,
        );

        final access = switch ((medicalGranted, fitnessGranted)) {
          (true, true) => HealthAccessLevel.full,
          (true, false) => HealthAccessLevel.medical,
          (false, true) => HealthAccessLevel.fitness,
          _ => HealthAccessLevel.none,
        };

        logger.i(
          'Health Connect access snapshot: access=${access.name}, granted=${grantedPermissions.length}, phrFeature=$featureStatus',
        );

        return (
          access: access,
          featureStatus: featureStatus,
          grantedPermissions: grantedPermissions,
        );
      });
    });
  }

  Future<void> _requirePersonalHealthRecordFeature(
    gen.HealthConnectClient client,
  ) async {
    await _releaseAfterAsync(client.getFeatures(), (features) async {
      final featureStatus = features.getFeatureStatus(
        gen.HealthConnectFeatures.FEATURE_PERSONAL_HEALTH_RECORD,
      );
      if (featureStatus != gen.HealthConnectFeatures.FEATURE_STATUS_AVAILABLE) {
        throw StateError(
          'Personal Health Record support is not available on this device/provider.',
        );
      }
    });
  }

  Future<Set<String>> _loadGrantedPermissions(
    gen.PermissionController permissionController,
  ) async {
    final grantedSet = await permissionController.getGrantedPermissions();

    return _releaseAfter(
      grantedSet,
      (grantedSet) => grantedSet
          .asDart()
          .map((item) => item.toDartString(releaseOriginal: true))
          .toSet(),
    );
  }

  JObject _buildProviderUpdateIntent(gen.Context context) {
    final packageName = context.packageNameText!;
    final intent = HealthConnectPlatformJni.newActionViewIntent();
    final marketUri = HealthConnectPlatformJni.parseUri(
      'market://details?id=${HealthConnectPlatformJni.providerPackageName}&url=healthconnect%3A%2F%2Fonboarding',
    );
    return _releaseAfter(marketUri, (marketUri) {
      HealthConnectPlatformJni.setPackage(
        intent,
        HealthConnectPlatformJni.providerPackageName,
      );
      HealthConnectPlatformJni.setData(intent, marketUri);
      HealthConnectPlatformJni.putBooleanExtra(intent, 'overlay', value: true);
      HealthConnectPlatformJni.putStringExtra(intent, 'callerId', packageName);
      return intent;
    });
  }

  Set<String> get _medicalPermissions => <String>{
    gen.HealthPermission.PERMISSION_READ_MEDICAL_DATA_PERSONAL_DETAILS
        .toDartString(releaseOriginal: true),
    gen.HealthPermission.PERMISSION_READ_MEDICAL_DATA_ALLERGIES_INTOLERANCES
        .toDartString(releaseOriginal: true),
    gen.HealthPermission.PERMISSION_READ_MEDICAL_DATA_MEDICATIONS.toDartString(
      releaseOriginal: true,
    ),
    gen.HealthPermission.PERMISSION_READ_MEDICAL_DATA_LABORATORY_RESULTS
        .toDartString(releaseOriginal: true),
    gen.HealthPermission.PERMISSION_READ_MEDICAL_DATA_VITAL_SIGNS.toDartString(
      releaseOriginal: true,
    ),
    _medicalWritePermission,
  };

  String get _medicalWritePermission => gen
      .HealthPermission
      .PERMISSION_WRITE_MEDICAL_DATA
      .toDartString(releaseOriginal: true);

  Set<String> get _fitnessPermissions => <String>{
    _toRecordPermission(_RecordType.steps, write: false),
    _toRecordPermission(_RecordType.steps, write: true),
    _toRecordPermission(_RecordType.weight, write: false),
    _toRecordPermission(_RecordType.weight, write: true),
    _toRecordPermission(_RecordType.height, write: false),
    _toRecordPermission(_RecordType.height, write: true),
    _toRecordPermission(_RecordType.bloodGlucose, write: false),
    _toRecordPermission(_RecordType.bloodGlucose, write: true),
    _toRecordPermission(_RecordType.bloodPressure, write: false),
    _toRecordPermission(_RecordType.bloodPressure, write: true),
    _toRecordPermission(_RecordType.heartRate, write: false),
    _toRecordPermission(_RecordType.heartRate, write: true),
  };

  String _toRecordPermission(_RecordType recordType, {required bool write}) =>
      _releaseAfter(
        recordType.kClass,
        (kClass) =>
            (write
                    ? gen.HealthPermission.getWritePermission(kClass)
                    : gen.HealthPermission.getReadPermission(kClass))
                .toDartString(releaseOriginal: true),
      );

  JObject _toRecordKClass(String recordType) => switch (recordType) {
    'steps' => _RecordType.steps.kClass,
    'weight' => _RecordType.weight.kClass,
    'height' => _RecordType.height.kClass,
    'blood-glucose' => _RecordType.bloodGlucose.kClass,
    'blood-pressure' => _RecordType.bloodPressure.kClass,
    'heart-rate' => _RecordType.heartRate.kClass,
    _ => throw ArgumentError('Unsupported observation type=$recordType'),
  };
}
